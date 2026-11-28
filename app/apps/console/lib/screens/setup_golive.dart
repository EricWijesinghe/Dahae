// Copyright (c) 2026 Eric Wijesinghe. All rights reserved.
// SPDX-License-Identifier: LicenseRef-Proprietary

import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:ui/ui.dart';

import '../state.dart';

/// The go-live review (D10): while the site is in preview, which hard gates still keep live payments off, each as
/// the step that fixes it, and the owner's statement of the PortOne channels' mode (their ids carry none, and a
/// test channel takes test payments in preview). `GET /admin/setup/gates`; shows nothing when the gates are not
/// enforced (every install from before them), when the site is live, or when the server has no gates or answers
/// with an error, so an existing install never sees a new box.
class GoLiveCard extends StatefulWidget {
  const GoLiveCard({super.key});

  @override
  State<GoLiveCard> createState() => _GoLiveCardState();
}

class _GoLiveCardState extends State<GoLiveCard> {
  Json? _data;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final data = await context.api.get('/admin/setup/gates') as Json;
      if (mounted) setState(() => _data = data);
    } on ApiException {
      // Nothing to show: an older server, a role without access, or a passing error.
    }
  }

  Future<void> _setPortoneTest(bool test) async {
    setState(() => _busy = true);
    try {
      final data =
          await context.api.put('/admin/setup/payment-mode', {
                'portone': test ? 'test' : 'live',
              })
              as Json;
      if (mounted) setState(() => _data = data);
    } on ApiException catch (e) {
      if (mounted) showToast(context, context.t.error(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = _data;
    if (data == null || data['enforced'] != true || data['preview'] != true) {
      return const SizedBox.shrink();
    }
    final t = context.t;
    final red = redGates(data);
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: Space.md),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            KeepAllText(t.cGoLiveTitle, style: context.text.titleMedium),
            const SizedBox(height: Space.xs),
            KeepAllText(t.cGoLiveBody, style: context.text.bodyMedium),
            const SizedBox(height: Space.sm),
            for (final id in red)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  Icons.error_outline_rounded,
                  color: context.colors.danger,
                ),
                title: KeepAllText(gateLabel(t, id)),
              ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: data['portone_mode'] == 'test',
              onChanged: _busy ? null : _setPortoneTest,
              title: KeepAllText(t.cGatePortoneTest),
            ),
          ],
        ),
      ),
    );
  }
}

/// The red hard gates of a gates report, in the server's (wizard) order.
List<String> redGates(Json data) => [
  for (final g in switch (data['gates']) {
    final List<Object?> list => list.whereType<Json>(),
    _ => const <Json>[],
  })
    if (g['hard'] == true && g['ok'] == false && g['id'] is String)
      g['id'] as String,
];

/// What the owner does to turn a gate green.
String gateLabel(T t, String id) => switch (id) {
  'country' => t.cGateCountry,
  'draft_pack_ack' => t.cGateDraft,
  'business_fields' => t.cGateBusiness,
  'marketplace_model' => t.cGateModel,
  'payment_live_keys' => t.cGateKeys,
  'legal_published' => t.cGateLegal,
  _ => id,
};
