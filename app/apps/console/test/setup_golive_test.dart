// Copyright (c) 2026 Eric Wijesinghe. All rights reserved.
// SPDX-License-Identifier: LicenseRef-Proprietary

import 'package:console/screens/setup_golive.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:test_support/test_support.dart';
import 'package:ui/ui.dart';

import 'support/console_host.dart';

final enT = lookupT(const Locale('en'));

const _gates = '/admin/setup/gates';
const _mode = '/admin/setup/payment-mode';

Json _gate(String id, {bool ok = false, bool hard = true}) => {
  'id': id,
  'hard': hard,
  'ok': ok,
  'step': id,
  'missing': <String>[],
};

/// A fresh install in preview: country unconfirmed, legal texts unpublished.
Json _preview({Object? portone}) => {
  'preview': true,
  'enforced': true,
  'portone_mode': portone,
  'blocking': ['country', 'legal_published'],
  'gates': [
    _gate('country'),
    _gate('business_fields', ok: true),
    _gate('legal_published'),
    _gate('checklist', hard: false),
  ],
};

Future<FakeApi> _open(
  WidgetTester tester,
  Object? gates, {
  int status = 200,
}) async {
  setViewport(tester, tallPhoneSize);
  final fake = FakeApi()
    ..reply('GET', _gates, gates, status: status)
    ..on('PUT', _mode, (_) => _preview(portone: 'test'));
  final env = await TestEnv.create(fake: fake, role: 'staff_admin');
  env.locale.locale = const Locale('en');
  await pumpConsoleScreen(
    tester,
    env,
    const SingleChildScrollView(child: GoLiveCard()),
    locales: T.supportedLocales,
  );
  await settle(tester);
  return fake;
}

void main() {
  testWidgets('a site in preview lists what keeps live payments off', (
    tester,
  ) async {
    final fake = await _open(tester, _preview());
    expect(find.text(enT.cGoLiveTitle), findsOneWidget);
    expect(find.text(enT.cGateCountry), findsOneWidget);
    expect(find.text(enT.cGateLegal), findsOneWidget);
    expect(find.text(enT.cGateBusiness), findsNothing, reason: 'green');

    await tester.tap(find.byType(Switch));
    await settle(tester);
    expect(fake.lastCall('PUT', _mode)?.body, {'portone': 'test'});
    expect(tester.widget<Switch>(find.byType(Switch)).value, isTrue);
  });

  testWidgets('an install the gates do not apply to sees nothing', (
    tester,
  ) async {
    await _open(tester, {..._preview(), 'enforced': false});
    expect(find.byType(AppCard), findsNothing);
  });

  testWidgets('a live site sees nothing', (tester) async {
    await _open(tester, {..._preview(), 'preview': false});
    expect(find.byType(AppCard), findsNothing);
  });

  testWidgets('a server error shows nothing', (tester) async {
    await _open(tester, {
      'error': {'code': 'internal'},
    }, status: 500);
    expect(find.byType(AppCard), findsNothing);
    expect(find.byType(ErrorRetry), findsNothing);
  });

  test('every hard gate has a label', () {
    for (final id in [
      'country',
      'draft_pack_ack',
      'business_fields',
      'marketplace_model',
      'payment_live_keys',
      'legal_published',
    ]) {
      expect(gateLabel(enT, id), isNot(id), reason: id);
    }
  });
}
