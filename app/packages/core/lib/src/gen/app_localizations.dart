import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_ko.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of T
/// returned by `T.of(context)`.
///
/// Applications need to include `T.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: T.localizationsDelegates,
///   supportedLocales: T.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the T.supportedLocales
/// property.
abstract class T {
  T(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static T of(BuildContext context) {
    return Localizations.of<T>(context, T)!;
  }

  static const LocalizationsDelegate<T> delegate = _TDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('ko'),
  ];

  /// No description provided for @cAdapterKeysLink.
  ///
  /// In ko, this message translates to:
  /// **'키는 어디서 받나요?'**
  String get cAdapterKeysLink;

  /// No description provided for @cAdapterSignupLink.
  ///
  /// In ko, this message translates to:
  /// **'계정 만들기'**
  String get cAdapterSignupLink;

  /// No description provided for @cAdapterRecommended.
  ///
  /// In ko, this message translates to:
  /// **'추천'**
  String get cAdapterRecommended;

  /// No description provided for @cAdapterNotSet.
  ///
  /// In ko, this message translates to:
  /// **'입력 안 됨'**
  String get cAdapterNotSet;

  /// No description provided for @cAdapterWebhook.
  ///
  /// In ko, this message translates to:
  /// **'웹훅 주소 (이 서비스의 관리 화면에 붙여넣기)'**
  String get cAdapterWebhook;

  /// No description provided for @cAdapterOtherServices.
  ///
  /// In ko, this message translates to:
  /// **'다른 서비스'**
  String get cAdapterOtherServices;

  /// No description provided for @addressSearchHint.
  ///
  /// In ko, this message translates to:
  /// **'도로명, 건물명, 지번으로 검색'**
  String get addressSearchHint;

  /// No description provided for @addressSearchButton.
  ///
  /// In ko, this message translates to:
  /// **'검색'**
  String get addressSearchButton;

  /// No description provided for @addressSearchOffHint.
  ///
  /// In ko, this message translates to:
  /// **'주소 검색은 아직 준비 중이에요. 주소를 직접 입력해 주세요.'**
  String get addressSearchOffHint;

  /// No description provided for @addressSearchFailedHint.
  ///
  /// In ko, this message translates to:
  /// **'주소 검색을 지금 쓸 수 없어요. 주소를 직접 입력해 주세요.'**
  String get addressSearchFailedHint;

  /// No description provided for @addressSearchMinChars.
  ///
  /// In ko, this message translates to:
  /// **'두 글자 이상 입력해 주세요'**
  String get addressSearchMinChars;

  /// No description provided for @addressNoResults.
  ///
  /// In ko, this message translates to:
  /// **'검색 결과가 없어요. 다른 단어로 검색해 보세요.'**
  String get addressNoResults;

  /// No description provided for @cardRegisterTitle.
  ///
  /// In ko, this message translates to:
  /// **'카드 등록'**
  String get cardRegisterTitle;

  /// No description provided for @cIntJuso.
  ///
  /// In ko, this message translates to:
  /// **'주소 검색 (도로명주소)'**
  String get cIntJuso;

  /// No description provided for @aiLabel.
  ///
  /// In ko, this message translates to:
  /// **'AI 상담원'**
  String get aiLabel;

  /// No description provided for @aiBadge.
  ///
  /// In ko, this message translates to:
  /// **'AI'**
  String get aiBadge;

  /// No description provided for @aiCardHint.
  ///
  /// In ko, this message translates to:
  /// **'고객 채팅에 자동으로 답변해요. 메시지마다 API 요금이 발생해요.'**
  String get aiCardHint;

  /// No description provided for @aiModeOffline.
  ///
  /// In ko, this message translates to:
  /// **'상담원이 없을 때만 답변'**
  String get aiModeOffline;

  /// No description provided for @aiModeAlways.
  ///
  /// In ko, this message translates to:
  /// **'항상 AI가 먼저 답변'**
  String get aiModeAlways;

  /// No description provided for @aiPause.
  ///
  /// In ko, this message translates to:
  /// **'AI 일시중지'**
  String get aiPause;

  /// No description provided for @aiResume.
  ///
  /// In ko, this message translates to:
  /// **'AI 재개'**
  String get aiResume;

  /// No description provided for @aiPausedNote.
  ///
  /// In ko, this message translates to:
  /// **'AI가 이 대화에 답변하지 않아요'**
  String get aiPausedNote;

  /// No description provided for @aiUsageMonth.
  ///
  /// In ko, this message translates to:
  /// **'이번 달 AI 호출 {count}회'**
  String aiUsageMonth(String count);

  /// No description provided for @aiNotConfigured.
  ///
  /// In ko, this message translates to:
  /// **'AI 상담원이 꺼져 있어요'**
  String get aiNotConfigured;

  /// No description provided for @aiCapThreadLabel.
  ///
  /// In ko, this message translates to:
  /// **'대화당 시간당 답변 한도'**
  String get aiCapThreadLabel;

  /// No description provided for @aiCapMemberLabel.
  ///
  /// In ko, this message translates to:
  /// **'고객 한 명당 하루 답변 한도'**
  String get aiCapMemberLabel;

  /// No description provided for @aiCapDailyLabel.
  ///
  /// In ko, this message translates to:
  /// **'하루 전체 답변 한도'**
  String get aiCapDailyLabel;

  /// No description provided for @aiCapHint.
  ///
  /// In ko, this message translates to:
  /// **'숫자만 입력해요. 비워두면 기본값을 써요.'**
  String get aiCapHint;

  /// No description provided for @aiOutageBanner.
  ///
  /// In ko, this message translates to:
  /// **'AI 답변 연결에 문제가 있어요. 상담원이 직접 응대해 주세요.'**
  String get aiOutageBanner;

  /// No description provided for @cAppLinkTitle.
  ///
  /// In ko, this message translates to:
  /// **'앱 링크'**
  String get cAppLinkTitle;

  /// No description provided for @cAppLinkHint.
  ///
  /// In ko, this message translates to:
  /// **'네이버 로그인 후 앱으로 돌아오게 하는 연결 정보예요. 저장하면 바로 적용돼요. 잘 모르면 개발자에게 맡기세요.'**
  String get cAppLinkHint;

  /// No description provided for @cAppLinkAndroidLabel.
  ///
  /// In ko, this message translates to:
  /// **'안드로이드 서명 지문 (SHA-256)'**
  String get cAppLinkAndroidLabel;

  /// No description provided for @cAppLinkAndroidHint.
  ///
  /// In ko, this message translates to:
  /// **'한 줄에 하나씩, 콜론(:)으로 나눈 32쌍의 값이에요. 최대 8개.'**
  String get cAppLinkAndroidHint;

  /// No description provided for @cAppLinkTeamLabel.
  ///
  /// In ko, this message translates to:
  /// **'애플 팀 ID (10자리)'**
  String get cAppLinkTeamLabel;

  /// No description provided for @cAppLinkSourceDb.
  ///
  /// In ko, this message translates to:
  /// **'콘솔에서 저장한 값을 쓰고 있어요'**
  String get cAppLinkSourceDb;

  /// No description provided for @cAppLinkSourceEnv.
  ///
  /// In ko, this message translates to:
  /// **'서버 설정 값을 쓰고 있어요'**
  String get cAppLinkSourceEnv;

  /// No description provided for @cAppLinkAndroidOn.
  ///
  /// In ko, this message translates to:
  /// **'안드로이드 앱 링크: 켜짐'**
  String get cAppLinkAndroidOn;

  /// No description provided for @cAppLinkAndroidOff.
  ///
  /// In ko, this message translates to:
  /// **'안드로이드 앱 링크: 꺼짐'**
  String get cAppLinkAndroidOff;

  /// No description provided for @cAppLinkIosOn.
  ///
  /// In ko, this message translates to:
  /// **'아이폰 앱 링크: 켜짐'**
  String get cAppLinkIosOn;

  /// No description provided for @cAppLinkIosOff.
  ///
  /// In ko, this message translates to:
  /// **'아이폰 앱 링크: 꺼짐'**
  String get cAppLinkIosOff;

  /// No description provided for @cAppLinkNone.
  ///
  /// In ko, this message translates to:
  /// **'값이 없으면 두 연결이 꺼져요. 네이버 로그인 후 앱으로 돌아오지 않을 수 있어요.'**
  String get cAppLinkNone;

  /// No description provided for @cAppLinkChecked.
  ///
  /// In ko, this message translates to:
  /// **'확인했어요. 아직 저장하지 않았어요.'**
  String get cAppLinkChecked;

  /// No description provided for @cAppLinkCheck.
  ///
  /// In ko, this message translates to:
  /// **'확인'**
  String get cAppLinkCheck;

  /// No description provided for @cAudit.
  ///
  /// In ko, this message translates to:
  /// **'활동 기록'**
  String get cAudit;

  /// No description provided for @audIntro.
  ///
  /// In ko, this message translates to:
  /// **'누가 언제 무엇을 했는지 최신순으로 보여요. 기록은 지울 수 없어요.'**
  String get audIntro;

  /// No description provided for @audPeriodToday.
  ///
  /// In ko, this message translates to:
  /// **'오늘'**
  String get audPeriodToday;

  /// No description provided for @audPeriod7.
  ///
  /// In ko, this message translates to:
  /// **'최근 7일'**
  String get audPeriod7;

  /// No description provided for @audPeriod30.
  ///
  /// In ko, this message translates to:
  /// **'최근 30일'**
  String get audPeriod30;

  /// No description provided for @audPeriodAll.
  ///
  /// In ko, this message translates to:
  /// **'전체 기간'**
  String get audPeriodAll;

  /// No description provided for @audFilterWho.
  ///
  /// In ko, this message translates to:
  /// **'누가'**
  String get audFilterWho;

  /// No description provided for @audFilterWhat.
  ///
  /// In ko, this message translates to:
  /// **'무엇을'**
  String get audFilterWhat;

  /// No description provided for @audWhoAll.
  ///
  /// In ko, this message translates to:
  /// **'모두'**
  String get audWhoAll;

  /// No description provided for @audWhatAll.
  ///
  /// In ko, this message translates to:
  /// **'모든 작업'**
  String get audWhatAll;

  /// No description provided for @audRoleStaff.
  ///
  /// In ko, this message translates to:
  /// **'직원'**
  String get audRoleStaff;

  /// No description provided for @audRoleCustomer.
  ///
  /// In ko, this message translates to:
  /// **'고객'**
  String get audRoleCustomer;

  /// No description provided for @audRolePro.
  ///
  /// In ko, this message translates to:
  /// **'파트너'**
  String get audRolePro;

  /// No description provided for @audRoleSystem.
  ///
  /// In ko, this message translates to:
  /// **'자동 처리'**
  String get audRoleSystem;

  /// No description provided for @audCatCase.
  ///
  /// In ko, this message translates to:
  /// **'사건·환불'**
  String get audCatCase;

  /// No description provided for @audCatBooking.
  ///
  /// In ko, this message translates to:
  /// **'예약'**
  String get audCatBooking;

  /// No description provided for @audCatCustomer.
  ///
  /// In ko, this message translates to:
  /// **'고객 정보'**
  String get audCatCustomer;

  /// No description provided for @audCatStaff.
  ///
  /// In ko, this message translates to:
  /// **'직원 관리'**
  String get audCatStaff;

  /// No description provided for @audCatSettlement.
  ///
  /// In ko, this message translates to:
  /// **'정산'**
  String get audCatSettlement;

  /// No description provided for @audCatPoints.
  ///
  /// In ko, this message translates to:
  /// **'포인트'**
  String get audCatPoints;

  /// No description provided for @audCatService.
  ///
  /// In ko, this message translates to:
  /// **'서비스·가격'**
  String get audCatService;

  /// No description provided for @audActCaseRefund.
  ///
  /// In ko, this message translates to:
  /// **'사건 환불'**
  String get audActCaseRefund;

  /// No description provided for @audActCaseUpdate.
  ///
  /// In ko, this message translates to:
  /// **'사건 처리 변경'**
  String get audActCaseUpdate;

  /// No description provided for @audActPointsAdjust.
  ///
  /// In ko, this message translates to:
  /// **'포인트 조정'**
  String get audActPointsAdjust;

  /// No description provided for @audActPiiView.
  ///
  /// In ko, this message translates to:
  /// **'고객 연락처 조회'**
  String get audActPiiView;

  /// No description provided for @audActPiiList.
  ///
  /// In ko, this message translates to:
  /// **'고객 검색'**
  String get audActPiiList;

  /// No description provided for @audActStaffCreate.
  ///
  /// In ko, this message translates to:
  /// **'직원 추가'**
  String get audActStaffCreate;

  /// No description provided for @audActStaffActive.
  ///
  /// In ko, this message translates to:
  /// **'직원 사용 여부 변경'**
  String get audActStaffActive;

  /// No description provided for @audActSettlementHold.
  ///
  /// In ko, this message translates to:
  /// **'정산 보류 변경'**
  String get audActSettlementHold;

  /// No description provided for @audActServiceUpdate.
  ///
  /// In ko, this message translates to:
  /// **'서비스 수정'**
  String get audActServiceUpdate;

  /// No description provided for @audUnknownActor.
  ///
  /// In ko, this message translates to:
  /// **'알 수 없음'**
  String get audUnknownActor;

  /// No description provided for @audOtherAction.
  ///
  /// In ko, this message translates to:
  /// **'기타 작업'**
  String get audOtherAction;

  /// No description provided for @audTarget.
  ///
  /// In ko, this message translates to:
  /// **'대상'**
  String get audTarget;

  /// No description provided for @audDetailTitle.
  ///
  /// In ko, this message translates to:
  /// **'상세 내용'**
  String get audDetailTitle;

  /// No description provided for @audActionCode.
  ///
  /// In ko, this message translates to:
  /// **'작업 코드'**
  String get audActionCode;

  /// No description provided for @audNoDetail.
  ///
  /// In ko, this message translates to:
  /// **'기록된 내용이 없어요'**
  String get audNoDetail;

  /// No description provided for @audEmpty.
  ///
  /// In ko, this message translates to:
  /// **'조건에 맞는 기록이 없어요'**
  String get audEmpty;

  /// No description provided for @audLoadMore.
  ///
  /// In ko, this message translates to:
  /// **'더 보기'**
  String get audLoadMore;

  /// No description provided for @audClose.
  ///
  /// In ko, this message translates to:
  /// **'닫기'**
  String get audClose;

  /// No description provided for @audRange.
  ///
  /// In ko, this message translates to:
  /// **'기간 선택'**
  String get audRange;

  /// No description provided for @apSocialOr.
  ///
  /// In ko, this message translates to:
  /// **'또는'**
  String get apSocialOr;

  /// No description provided for @apSocialSignIn.
  ///
  /// In ko, this message translates to:
  /// **'간편 로그인'**
  String get apSocialSignIn;

  /// No description provided for @apLoginKakao.
  ///
  /// In ko, this message translates to:
  /// **'카카오로 계속하기'**
  String get apLoginKakao;

  /// No description provided for @apLoginNaver.
  ///
  /// In ko, this message translates to:
  /// **'네이버로 계속하기'**
  String get apLoginNaver;

  /// No description provided for @apLoginGoogle.
  ///
  /// In ko, this message translates to:
  /// **'Google로 계속하기'**
  String get apLoginGoogle;

  /// No description provided for @apLoginApple.
  ///
  /// In ko, this message translates to:
  /// **'Apple로 계속하기'**
  String get apLoginApple;

  /// No description provided for @apDevSocialNote.
  ///
  /// In ko, this message translates to:
  /// **'개발 모드예요. 실제 소셜 계정이 아니라 테스트 계정으로 로그인해요.'**
  String get apDevSocialNote;

  /// No description provided for @apSocialFailed.
  ///
  /// In ko, this message translates to:
  /// **'간편 로그인에 실패했어요. 다시 시도해 주세요.'**
  String get apSocialFailed;

  /// No description provided for @apProviderNotConfigured.
  ///
  /// In ko, this message translates to:
  /// **'이 로그인 수단은 아직 준비 중이에요'**
  String get apProviderNotConfigured;

  /// No description provided for @apPhoneTaken.
  ///
  /// In ko, this message translates to:
  /// **'이미 다른 계정에 등록된 번호예요'**
  String get apPhoneTaken;

  /// No description provided for @apPhoneAttachTitle.
  ///
  /// In ko, this message translates to:
  /// **'휴대폰 번호를 인증해 주세요'**
  String get apPhoneAttachTitle;

  /// No description provided for @apPhoneAttachBody.
  ///
  /// In ko, this message translates to:
  /// **'예약과 기사 연락에 쓰는 번호예요. 한 번만 인증하면 돼요.'**
  String get apPhoneAttachBody;

  /// No description provided for @apPayAllTitle.
  ///
  /// In ko, this message translates to:
  /// **'결제수단 선택'**
  String get apPayAllTitle;

  /// No description provided for @apPaySavedTitle.
  ///
  /// In ko, this message translates to:
  /// **'저장한 결제수단'**
  String get apPaySavedTitle;

  /// No description provided for @apPayMoreTitle.
  ///
  /// In ko, this message translates to:
  /// **'모든 결제수단'**
  String get apPayMoreTitle;

  /// No description provided for @apPayBillingHint.
  ///
  /// In ko, this message translates to:
  /// **'한 번 등록하면 다음부터 한 번에 결제해요'**
  String get apPayBillingHint;

  /// No description provided for @apPayCheckoutHint.
  ///
  /// In ko, this message translates to:
  /// **'결제창에서 마무리해요'**
  String get apPayCheckoutHint;

  /// No description provided for @apPayRegistering.
  ///
  /// In ko, this message translates to:
  /// **'등록하는 중이에요'**
  String get apPayRegistering;

  /// No description provided for @apPayManageHint.
  ///
  /// In ko, this message translates to:
  /// **'등록한 결제수단으로 한 번에 결제해요. 간편결제는 여기서 추가할 수 있어요.'**
  String get apPayManageHint;

  /// No description provided for @apMethodCard.
  ///
  /// In ko, this message translates to:
  /// **'신용·체크카드'**
  String get apMethodCard;

  /// No description provided for @apMethodKakao.
  ///
  /// In ko, this message translates to:
  /// **'카카오페이'**
  String get apMethodKakao;

  /// No description provided for @apMethodNaver.
  ///
  /// In ko, this message translates to:
  /// **'네이버페이'**
  String get apMethodNaver;

  /// No description provided for @apMethodToss.
  ///
  /// In ko, this message translates to:
  /// **'토스페이'**
  String get apMethodToss;

  /// No description provided for @apMethodPayco.
  ///
  /// In ko, this message translates to:
  /// **'페이코'**
  String get apMethodPayco;

  /// No description provided for @apMethodSamsung.
  ///
  /// In ko, this message translates to:
  /// **'삼성페이'**
  String get apMethodSamsung;

  /// No description provided for @apMethodApple.
  ///
  /// In ko, this message translates to:
  /// **'애플페이'**
  String get apMethodApple;

  /// No description provided for @apMethodTransfer.
  ///
  /// In ko, this message translates to:
  /// **'계좌이체'**
  String get apMethodTransfer;

  /// No description provided for @apMethodVirtual.
  ///
  /// In ko, this message translates to:
  /// **'가상계좌'**
  String get apMethodVirtual;

  /// No description provided for @apMethodPhone.
  ///
  /// In ko, this message translates to:
  /// **'휴대폰 결제'**
  String get apMethodPhone;

  /// No description provided for @apMethodUnknown.
  ///
  /// In ko, this message translates to:
  /// **'기타 결제'**
  String get apMethodUnknown;

  /// No description provided for @apVaTitle.
  ///
  /// In ko, this message translates to:
  /// **'입금 계좌가 준비됐어요'**
  String get apVaTitle;

  /// No description provided for @apVaWaiting.
  ///
  /// In ko, this message translates to:
  /// **'입금 대기 중'**
  String get apVaWaiting;

  /// No description provided for @apVaBody.
  ///
  /// In ko, this message translates to:
  /// **'기한 안에 입금하면 예약이 확정돼요. 입금은 자동으로 확인돼요.'**
  String get apVaBody;

  /// No description provided for @apVaBank.
  ///
  /// In ko, this message translates to:
  /// **'은행'**
  String get apVaBank;

  /// No description provided for @apVaAccount.
  ///
  /// In ko, this message translates to:
  /// **'계좌번호'**
  String get apVaAccount;

  /// No description provided for @apVaHolder.
  ///
  /// In ko, this message translates to:
  /// **'예금주'**
  String get apVaHolder;

  /// No description provided for @apVaAmount.
  ///
  /// In ko, this message translates to:
  /// **'입금 금액'**
  String get apVaAmount;

  /// No description provided for @apVaDue.
  ///
  /// In ko, this message translates to:
  /// **'{due}까지 입금해 주세요'**
  String apVaDue(String due);

  /// No description provided for @apVaCopy.
  ///
  /// In ko, this message translates to:
  /// **'복사'**
  String get apVaCopy;

  /// No description provided for @apVaCopied.
  ///
  /// In ko, this message translates to:
  /// **'계좌번호를 복사했어요'**
  String get apVaCopied;

  /// No description provided for @apVaBannerTitle.
  ///
  /// In ko, this message translates to:
  /// **'입금 대기 중인 예약이 있어요'**
  String get apVaBannerTitle;

  /// No description provided for @apVaBannerBody.
  ///
  /// In ko, this message translates to:
  /// **'{amount} · {due}까지'**
  String apVaBannerBody(String amount, String due);

  /// No description provided for @apVaBannerAction.
  ///
  /// In ko, this message translates to:
  /// **'계좌 보기'**
  String get apVaBannerAction;

  /// No description provided for @apPgTitle.
  ///
  /// In ko, this message translates to:
  /// **'결제창'**
  String get apPgTitle;

  /// No description provided for @apPgDevNote.
  ///
  /// In ko, this message translates to:
  /// **'개발 환경 전용 결제 시뮬레이션이에요. 실제 결제는 일어나지 않아요.'**
  String get apPgDevNote;

  /// No description provided for @apPgPay.
  ///
  /// In ko, this message translates to:
  /// **'{amount} 결제하기'**
  String apPgPay(String amount);

  /// No description provided for @apPgIssue.
  ///
  /// In ko, this message translates to:
  /// **'계좌 발급받기'**
  String get apPgIssue;

  /// No description provided for @apPgCancel.
  ///
  /// In ko, this message translates to:
  /// **'결제 취소'**
  String get apPgCancel;

  /// No description provided for @apErrSlotFullRefunded.
  ///
  /// In ko, this message translates to:
  /// **'방금 그 시간이 마감돼서 결제가 자동 취소됐어요'**
  String get apErrSlotFullRefunded;

  /// No description provided for @apErrCheckoutExpired.
  ///
  /// In ko, this message translates to:
  /// **'결제 시간이 지났어요. 다시 시도해 주세요.'**
  String get apErrCheckoutExpired;

  /// No description provided for @apIdentityTitle.
  ///
  /// In ko, this message translates to:
  /// **'본인인증 (PASS)'**
  String get apIdentityTitle;

  /// No description provided for @apIdentityBody.
  ///
  /// In ko, this message translates to:
  /// **'휴대폰 명의로 본인을 확인해요. 안전한 거래와 정산에 쓰여요.'**
  String get apIdentityBody;

  /// No description provided for @apIdentityAction.
  ///
  /// In ko, this message translates to:
  /// **'본인인증하기'**
  String get apIdentityAction;

  /// No description provided for @apIdentityDone.
  ///
  /// In ko, this message translates to:
  /// **'본인인증이 완료됐어요'**
  String get apIdentityDone;

  /// No description provided for @apIdentityVerified.
  ///
  /// In ko, this message translates to:
  /// **'인증 완료'**
  String get apIdentityVerified;

  /// No description provided for @apIdentityUnverified.
  ///
  /// In ko, this message translates to:
  /// **'아직 인증하지 않았어요'**
  String get apIdentityUnverified;

  /// No description provided for @apIdentityDevTitle.
  ///
  /// In ko, this message translates to:
  /// **'테스트 본인인증'**
  String get apIdentityDevTitle;

  /// No description provided for @apIdentityDevBody.
  ///
  /// In ko, this message translates to:
  /// **'개발 환경에서는 실제 인증 없이 통과해요.'**
  String get apIdentityDevBody;

  /// No description provided for @apIdentityDevPass.
  ///
  /// In ko, this message translates to:
  /// **'통과 처리'**
  String get apIdentityDevPass;

  /// No description provided for @apPayManageTitle.
  ///
  /// In ko, this message translates to:
  /// **'간편결제 등록'**
  String get apPayManageTitle;

  /// No description provided for @bankKdb.
  ///
  /// In ko, this message translates to:
  /// **'산업은행'**
  String get bankKdb;

  /// No description provided for @bankIbk.
  ///
  /// In ko, this message translates to:
  /// **'기업은행'**
  String get bankIbk;

  /// No description provided for @bankKookmin.
  ///
  /// In ko, this message translates to:
  /// **'국민은행'**
  String get bankKookmin;

  /// No description provided for @bankSuhyup.
  ///
  /// In ko, this message translates to:
  /// **'수협은행'**
  String get bankSuhyup;

  /// No description provided for @bankSuhyupFederation.
  ///
  /// In ko, this message translates to:
  /// **'수협중앙회'**
  String get bankSuhyupFederation;

  /// No description provided for @bankNonghyup.
  ///
  /// In ko, this message translates to:
  /// **'농협은행'**
  String get bankNonghyup;

  /// No description provided for @bankLocalNonghyup.
  ///
  /// In ko, this message translates to:
  /// **'지역농축협'**
  String get bankLocalNonghyup;

  /// No description provided for @bankWoori.
  ///
  /// In ko, this message translates to:
  /// **'우리은행'**
  String get bankWoori;

  /// No description provided for @bankStandardChartered.
  ///
  /// In ko, this message translates to:
  /// **'SC제일은행'**
  String get bankStandardChartered;

  /// No description provided for @bankCiti.
  ///
  /// In ko, this message translates to:
  /// **'한국씨티은행'**
  String get bankCiti;

  /// No description provided for @bankDaegu.
  ///
  /// In ko, this message translates to:
  /// **'대구은행(iM뱅크)'**
  String get bankDaegu;

  /// No description provided for @bankBusan.
  ///
  /// In ko, this message translates to:
  /// **'부산은행'**
  String get bankBusan;

  /// No description provided for @bankKwangju.
  ///
  /// In ko, this message translates to:
  /// **'광주은행'**
  String get bankKwangju;

  /// No description provided for @bankJeju.
  ///
  /// In ko, this message translates to:
  /// **'제주은행'**
  String get bankJeju;

  /// No description provided for @bankJeonbuk.
  ///
  /// In ko, this message translates to:
  /// **'전북은행'**
  String get bankJeonbuk;

  /// No description provided for @bankKyongnam.
  ///
  /// In ko, this message translates to:
  /// **'경남은행'**
  String get bankKyongnam;

  /// No description provided for @bankKfcc.
  ///
  /// In ko, this message translates to:
  /// **'새마을금고'**
  String get bankKfcc;

  /// No description provided for @bankShinhyup.
  ///
  /// In ko, this message translates to:
  /// **'신협'**
  String get bankShinhyup;

  /// No description provided for @bankSavingsBank.
  ///
  /// In ko, this message translates to:
  /// **'저축은행'**
  String get bankSavingsBank;

  /// No description provided for @bankNfcf.
  ///
  /// In ko, this message translates to:
  /// **'산림조합'**
  String get bankNfcf;

  /// No description provided for @bankPost.
  ///
  /// In ko, this message translates to:
  /// **'우체국'**
  String get bankPost;

  /// No description provided for @bankHana.
  ///
  /// In ko, this message translates to:
  /// **'하나은행'**
  String get bankHana;

  /// No description provided for @bankShinhan.
  ///
  /// In ko, this message translates to:
  /// **'신한은행'**
  String get bankShinhan;

  /// No description provided for @bankKBank.
  ///
  /// In ko, this message translates to:
  /// **'케이뱅크'**
  String get bankKBank;

  /// No description provided for @bankKakao.
  ///
  /// In ko, this message translates to:
  /// **'카카오뱅크'**
  String get bankKakao;

  /// No description provided for @bankToss.
  ///
  /// In ko, this message translates to:
  /// **'토스뱅크'**
  String get bankToss;

  /// No description provided for @bizInfoTitle.
  ///
  /// In ko, this message translates to:
  /// **'사업자 정보'**
  String get bizInfoTitle;

  /// No description provided for @bizInfoVerify.
  ///
  /// In ko, this message translates to:
  /// **'사업자정보확인'**
  String get bizInfoVerify;

  /// No description provided for @cSetupHostingProvider.
  ///
  /// In ko, this message translates to:
  /// **'호스팅 서비스 제공자'**
  String get cSetupHostingProvider;

  /// No description provided for @cancelRefundCta.
  ///
  /// In ko, this message translates to:
  /// **'취소하고 {amount} 환불받기'**
  String cancelRefundCta(String amount);

  /// No description provided for @cancelNoRefund.
  ///
  /// In ko, this message translates to:
  /// **'환불되는 금액이 없어요'**
  String get cancelNoRefund;

  /// No description provided for @cancelTierLine.
  ///
  /// In ko, this message translates to:
  /// **'방문 {days}일 전 취소 · 취소 수수료 {percent}%'**
  String cancelTierLine(String days, String percent);

  /// No description provided for @cancelFeeLine.
  ///
  /// In ko, this message translates to:
  /// **'취소 수수료 {fee}'**
  String cancelFeeLine(String fee);

  /// No description provided for @cancelRefundLine.
  ///
  /// In ko, this message translates to:
  /// **'환불 금액 {refund}'**
  String cancelRefundLine(String refund);

  /// No description provided for @cancelMethodLine.
  ///
  /// In ko, this message translates to:
  /// **'결제하신 수단으로 돌려드려요'**
  String get cancelMethodLine;

  /// No description provided for @cancelPolicyLink.
  ///
  /// In ko, this message translates to:
  /// **'취소·환불 기준 보기'**
  String get cancelPolicyLink;

  /// No description provided for @cancelPolicyTitle.
  ///
  /// In ko, this message translates to:
  /// **'취소·환불 기준'**
  String get cancelPolicyTitle;

  /// No description provided for @cancelReasonTitle.
  ///
  /// In ko, this message translates to:
  /// **'취소 이유 (선택)'**
  String get cancelReasonTitle;

  /// No description provided for @cancelReasonSchedule.
  ///
  /// In ko, this message translates to:
  /// **'일정이 맞지 않아요'**
  String get cancelReasonSchedule;

  /// No description provided for @cancelReasonProvider.
  ///
  /// In ko, this message translates to:
  /// **'다른 곳으로 정했어요'**
  String get cancelReasonProvider;

  /// No description provided for @cancelReasonPrice.
  ///
  /// In ko, this message translates to:
  /// **'가격이 부담돼요'**
  String get cancelReasonPrice;

  /// No description provided for @cancelReasonOther.
  ///
  /// In ko, this message translates to:
  /// **'기타'**
  String get cancelReasonOther;

  /// No description provided for @bookingsEmptyDay.
  ///
  /// In ko, this message translates to:
  /// **'이 날은 예약이 없어요'**
  String get bookingsEmptyDay;

  /// No description provided for @cntTitle.
  ///
  /// In ko, this message translates to:
  /// **'수량 선택 가격'**
  String get cntTitle;

  /// No description provided for @cntHelp.
  ///
  /// In ko, this message translates to:
  /// **'고객이 항목마다 수량을 골라요. 두 개 이상 고르면 할인이 적용돼요. 가격은 예시이니 자유롭게 바꿀 수 있어요'**
  String get cntHelp;

  /// No description provided for @cntAddOption.
  ///
  /// In ko, this message translates to:
  /// **'항목 추가'**
  String get cntAddOption;

  /// No description provided for @cntOptionName.
  ///
  /// In ko, this message translates to:
  /// **'항목 이름'**
  String get cntOptionName;

  /// No description provided for @cntMaxEach.
  ///
  /// In ko, this message translates to:
  /// **'항목당 최대 수량 (비우면 제한 없음)'**
  String get cntMaxEach;

  /// No description provided for @cntDiscount.
  ///
  /// In ko, this message translates to:
  /// **'두 개 이상 할인 (%)'**
  String get cntDiscount;

  /// No description provided for @cntPreview.
  ///
  /// In ko, this message translates to:
  /// **'미리보기 (수량을 골라 보세요)'**
  String get cntPreview;

  /// No description provided for @cntPreviewTotal.
  ///
  /// In ko, this message translates to:
  /// **'합계 {price} · 약 {time}'**
  String cntPreviewTotal(String price, String time);

  /// No description provided for @cntPreviewDiscount.
  ///
  /// In ko, this message translates to:
  /// **'할인 −{amount}'**
  String cntPreviewDiscount(String amount);

  /// No description provided for @cntMoveUp.
  ///
  /// In ko, this message translates to:
  /// **'위로 옮기기'**
  String get cntMoveUp;

  /// No description provided for @cntMoveDown.
  ///
  /// In ko, this message translates to:
  /// **'아래로 옮기기'**
  String get cntMoveDown;

  /// No description provided for @cntRemove.
  ///
  /// In ko, this message translates to:
  /// **'항목 삭제'**
  String get cntRemove;

  /// No description provided for @cntLess.
  ///
  /// In ko, this message translates to:
  /// **'하나 줄이기'**
  String get cntLess;

  /// No description provided for @cntMore.
  ///
  /// In ko, this message translates to:
  /// **'하나 더하기'**
  String get cntMore;

  /// No description provided for @cntNeedOption.
  ///
  /// In ko, this message translates to:
  /// **'항목을 하나 이상 넣어 주세요'**
  String get cntNeedOption;

  /// No description provided for @cntNeedName.
  ///
  /// In ko, this message translates to:
  /// **'모든 항목에 이름을 적어 주세요'**
  String get cntNeedName;

  /// No description provided for @cntNeedPrice.
  ///
  /// In ko, this message translates to:
  /// **'모든 항목의 가격과 시간을 0보다 크게 적어 주세요'**
  String get cntNeedPrice;

  /// No description provided for @cntMaxEachInvalid.
  ///
  /// In ko, this message translates to:
  /// **'최대 수량은 1~20 사이로 적어 주세요'**
  String get cntMaxEachInvalid;

  /// No description provided for @cntDiscountInvalid.
  ///
  /// In ko, this message translates to:
  /// **'할인은 0~50% 사이로 적어 주세요'**
  String get cntDiscountInvalid;

  /// No description provided for @cgTabPeak.
  ///
  /// In ko, this message translates to:
  /// **'피크 요금'**
  String get cgTabPeak;

  /// No description provided for @cgTabQuality.
  ///
  /// In ko, this message translates to:
  /// **'품질 기준'**
  String get cgTabQuality;

  /// No description provided for @cgTabDemo.
  ///
  /// In ko, this message translates to:
  /// **'샘플 데이터'**
  String get cgTabDemo;

  /// No description provided for @cgNewService.
  ///
  /// In ko, this message translates to:
  /// **'새 상품'**
  String get cgNewService;

  /// No description provided for @cgNewServiceTitle.
  ///
  /// In ko, this message translates to:
  /// **'새 상품 만들기'**
  String get cgNewServiceTitle;

  /// No description provided for @cgServiceCode.
  ///
  /// In ko, this message translates to:
  /// **'상품 코드 (영문 소문자)'**
  String get cgServiceCode;

  /// No description provided for @cgServiceCodeHint.
  ///
  /// In ko, this message translates to:
  /// **'영문 소문자, 숫자, _ 만 쓸 수 있어요. 만든 뒤에는 바꿀 수 없어요'**
  String get cgServiceCodeHint;

  /// No description provided for @cgServiceName.
  ///
  /// In ko, this message translates to:
  /// **'화면에 보이는 이름'**
  String get cgServiceName;

  /// No description provided for @cgPriceFixed.
  ///
  /// In ko, this message translates to:
  /// **'정해진 가격'**
  String get cgPriceFixed;

  /// No description provided for @cgPriceQuote.
  ///
  /// In ko, this message translates to:
  /// **'방문 후 견적'**
  String get cgPriceQuote;

  /// No description provided for @cgServiceCreated.
  ///
  /// In ko, this message translates to:
  /// **'상품을 만들었어요'**
  String get cgServiceCreated;

  /// No description provided for @cgArchiveHint.
  ///
  /// In ko, this message translates to:
  /// **'끄면 보관돼요. 고객 화면에서 사라져요'**
  String get cgArchiveHint;

  /// No description provided for @cgArchived.
  ///
  /// In ko, this message translates to:
  /// **'보관됨'**
  String get cgArchived;

  /// No description provided for @cgCodeTaken.
  ///
  /// In ko, this message translates to:
  /// **'같은 코드의 상품이 이미 있어요'**
  String get cgCodeTaken;

  /// No description provided for @cgServiceInvalid.
  ///
  /// In ko, this message translates to:
  /// **'상품 코드나 가격을 다시 확인해 주세요'**
  String get cgServiceInvalid;

  /// No description provided for @cgCodeInvalid.
  ///
  /// In ko, this message translates to:
  /// **'숫자를 다시 확인해 주세요'**
  String get cgCodeInvalid;

  /// No description provided for @cgPeakWeekend.
  ///
  /// In ko, this message translates to:
  /// **'주말 할증 (%)'**
  String get cgPeakWeekend;

  /// No description provided for @cgPeakHoliday.
  ///
  /// In ko, this message translates to:
  /// **'공휴일 할증 (%)'**
  String get cgPeakHoliday;

  /// No description provided for @cgPeakLunar.
  ///
  /// In ko, this message translates to:
  /// **'명절 할증 (%)'**
  String get cgPeakLunar;

  /// No description provided for @cgPeakEvening.
  ///
  /// In ko, this message translates to:
  /// **'저녁 할증 (%)'**
  String get cgPeakEvening;

  /// No description provided for @cgPeakEveningFrom.
  ///
  /// In ko, this message translates to:
  /// **'저녁 시작 시각 (0~23시)'**
  String get cgPeakEveningFrom;

  /// No description provided for @cgPeakEveningTo.
  ///
  /// In ko, this message translates to:
  /// **'저녁 끝 시각 (1~24시)'**
  String get cgPeakEveningTo;

  /// No description provided for @cgPeakMax.
  ///
  /// In ko, this message translates to:
  /// **'할증 합계 상한 (%)'**
  String get cgPeakMax;

  /// No description provided for @cgPeakHint.
  ///
  /// In ko, this message translates to:
  /// **'새 견적과 새 예약부터 적용돼요'**
  String get cgPeakHint;

  /// No description provided for @cgQualityWarning.
  ///
  /// In ko, this message translates to:
  /// **'주의 기준 (이 점수보다 낮으면 경고)'**
  String get cgQualityWarning;

  /// No description provided for @cgQualityPause.
  ///
  /// In ko, this message translates to:
  /// **'자동 중지 기준 (이 점수보다 낮으면 파트너 일시 중지)'**
  String get cgQualityPause;

  /// No description provided for @cgQualityHint.
  ///
  /// In ko, this message translates to:
  /// **'바꾸면 다음 점수 계산부터 적용돼요'**
  String get cgQualityHint;

  /// No description provided for @cgSubEdit.
  ///
  /// In ko, this message translates to:
  /// **'일정 수정'**
  String get cgSubEdit;

  /// No description provided for @cgSubCadence.
  ///
  /// In ko, this message translates to:
  /// **'주기'**
  String get cgSubCadence;

  /// No description provided for @cgSubWeekday.
  ///
  /// In ko, this message translates to:
  /// **'요일'**
  String get cgSubWeekday;

  /// No description provided for @cgSubStartHour.
  ///
  /// In ko, this message translates to:
  /// **'시작 시각'**
  String get cgSubStartHour;

  /// No description provided for @cgSubEditHint.
  ///
  /// In ko, this message translates to:
  /// **'내일 방문은 그대로 두고, 그 뒤 예정된 방문을 새 일정으로 다시 잡아요'**
  String get cgSubEditHint;

  /// No description provided for @cgWeekdayMon.
  ///
  /// In ko, this message translates to:
  /// **'월'**
  String get cgWeekdayMon;

  /// No description provided for @cgWeekdayTue.
  ///
  /// In ko, this message translates to:
  /// **'화'**
  String get cgWeekdayTue;

  /// No description provided for @cgWeekdayWed.
  ///
  /// In ko, this message translates to:
  /// **'수'**
  String get cgWeekdayWed;

  /// No description provided for @cgWeekdayThu.
  ///
  /// In ko, this message translates to:
  /// **'목'**
  String get cgWeekdayThu;

  /// No description provided for @cgWeekdayFri.
  ///
  /// In ko, this message translates to:
  /// **'금'**
  String get cgWeekdayFri;

  /// No description provided for @cgWeekdaySat.
  ///
  /// In ko, this message translates to:
  /// **'토'**
  String get cgWeekdaySat;

  /// No description provided for @cgWeekdaySun.
  ///
  /// In ko, this message translates to:
  /// **'일'**
  String get cgWeekdaySun;

  /// No description provided for @cgDemoTitle.
  ///
  /// In ko, this message translates to:
  /// **'데모용 샘플 데이터'**
  String get cgDemoTitle;

  /// No description provided for @cgDemoBody.
  ///
  /// In ko, this message translates to:
  /// **'시연이나 교육용으로 가짜 고객, 파트너, 예약을 넣어요. 실제 예약이 있으면 넣을 수 없어요.'**
  String get cgDemoBody;

  /// No description provided for @cgDemoLoad.
  ///
  /// In ko, this message translates to:
  /// **'샘플 데이터 넣기'**
  String get cgDemoLoad;

  /// No description provided for @cgDemoClear.
  ///
  /// In ko, this message translates to:
  /// **'샘플 데이터 지우기'**
  String get cgDemoClear;

  /// No description provided for @cgDemoClearBody.
  ///
  /// In ko, this message translates to:
  /// **'샘플 데이터만 지워요. 실제 기록은 그대로 남아요. 인증 앱에 보이는 6자리 코드를 입력하세요.'**
  String get cgDemoClearBody;

  /// No description provided for @cgDemoOwnerCode.
  ///
  /// In ko, this message translates to:
  /// **'인증 앱 6자리 코드'**
  String get cgDemoOwnerCode;

  /// No description provided for @cgDemoLoaded.
  ///
  /// In ko, this message translates to:
  /// **'샘플 데이터를 넣었어요'**
  String get cgDemoLoaded;

  /// No description provided for @cgDemoCleared.
  ///
  /// In ko, this message translates to:
  /// **'샘플 데이터를 지웠어요'**
  String get cgDemoCleared;

  /// No description provided for @cgDemoRealData.
  ///
  /// In ko, this message translates to:
  /// **'실제 예약이 있어서 샘플 데이터를 넣을 수 없어요'**
  String get cgDemoRealData;

  /// No description provided for @cgDemoAlready.
  ///
  /// In ko, this message translates to:
  /// **'샘플 데이터가 이미 들어 있어요'**
  String get cgDemoAlready;

  /// No description provided for @cgCodeWrong.
  ///
  /// In ko, this message translates to:
  /// **'코드가 맞지 않아요. 새 코드를 입력하세요'**
  String get cgCodeWrong;

  /// No description provided for @cgTabGroups.
  ///
  /// In ko, this message translates to:
  /// **'상품 묶음'**
  String get cgTabGroups;

  /// No description provided for @cgGroupsHelp.
  ///
  /// In ko, this message translates to:
  /// **'앱 첫 화면의 큰 메뉴 4개예요. 제목, 순서, 들어가는 상품을 여기서 바꿀 수 있어요'**
  String get cgGroupsHelp;

  /// No description provided for @cgGroupTitleKo.
  ///
  /// In ko, this message translates to:
  /// **'제목 (한국어)'**
  String get cgGroupTitleKo;

  /// No description provided for @cgGroupTitleEn.
  ///
  /// In ko, this message translates to:
  /// **'제목 (영어)'**
  String get cgGroupTitleEn;

  /// No description provided for @cgGroupOrder.
  ///
  /// In ko, this message translates to:
  /// **'순서 (작은 숫자가 먼저)'**
  String get cgGroupOrder;

  /// No description provided for @cgGroupIcon.
  ///
  /// In ko, this message translates to:
  /// **'그림'**
  String get cgGroupIcon;

  /// No description provided for @cgGroupChooser.
  ///
  /// In ko, this message translates to:
  /// **'눌렀을 때'**
  String get cgGroupChooser;

  /// No description provided for @cgChooserMove.
  ///
  /// In ko, this message translates to:
  /// **'이사 질문 먼저'**
  String get cgChooserMove;

  /// No description provided for @cgChooserList.
  ///
  /// In ko, this message translates to:
  /// **'상품 고르기'**
  String get cgChooserList;

  /// No description provided for @cgChooserDirect.
  ///
  /// In ko, this message translates to:
  /// **'상품 바로 열기'**
  String get cgChooserDirect;

  /// No description provided for @cgChooserMoveHelp.
  ///
  /// In ko, this message translates to:
  /// **'새 집인지 오래된 집인지 묻고, 집 크기를 물어요'**
  String get cgChooserMoveHelp;

  /// No description provided for @cgChooserListHelp.
  ///
  /// In ko, this message translates to:
  /// **'들어가 있는 상품 목록을 보여줘요'**
  String get cgChooserListHelp;

  /// No description provided for @cgChooserDirectHelp.
  ///
  /// In ko, this message translates to:
  /// **'상품이 하나뿐일 때 바로 그 상품 화면으로 가요'**
  String get cgChooserDirectHelp;

  /// No description provided for @cgGroupMembers.
  ///
  /// In ko, this message translates to:
  /// **'들어가는 상품 (누른 순서대로 보여요)'**
  String get cgGroupMembers;

  /// No description provided for @cgGroupMembersHelp.
  ///
  /// In ko, this message translates to:
  /// **'다른 묶음에 있는 상품은 먼저 그 묶음에서 빼야 해요'**
  String get cgGroupMembersHelp;

  /// No description provided for @cgMemberOtherGroup.
  ///
  /// In ko, this message translates to:
  /// **'다른 묶음: {group}'**
  String cgMemberOtherGroup(String group);

  /// No description provided for @cgMoveNewService.
  ///
  /// In ko, this message translates to:
  /// **'새 집(신축)일 때 상품'**
  String get cgMoveNewService;

  /// No description provided for @cgMoveOldService.
  ///
  /// In ko, this message translates to:
  /// **'오래된 집(구축)일 때 상품'**
  String get cgMoveOldService;

  /// No description provided for @cgMoveHomeTypes.
  ///
  /// In ko, this message translates to:
  /// **'집 크기 선택지'**
  String get cgMoveHomeTypes;

  /// No description provided for @cgHomeOneTwo.
  ///
  /// In ko, this message translates to:
  /// **'원룸·투룸'**
  String get cgHomeOneTwo;

  /// No description provided for @cgHomeApartment.
  ///
  /// In ko, this message translates to:
  /// **'아파트'**
  String get cgHomeApartment;

  /// No description provided for @cgHomeVilla.
  ///
  /// In ko, this message translates to:
  /// **'빌라·주택'**
  String get cgHomeVilla;

  /// No description provided for @cgGroupRowInfo.
  ///
  /// In ko, this message translates to:
  /// **'{chooser} · 상품 {count}개'**
  String cgGroupRowInfo(String chooser, String count);

  /// No description provided for @cgGroupHidden.
  ///
  /// In ko, this message translates to:
  /// **'숨김'**
  String get cgGroupHidden;

  /// No description provided for @cgGroupShown.
  ///
  /// In ko, this message translates to:
  /// **'앱에 보임'**
  String get cgGroupShown;

  /// No description provided for @cgGroupSaved.
  ///
  /// In ko, this message translates to:
  /// **'묶음을 저장했어요'**
  String get cgGroupSaved;

  /// No description provided for @cgGroupErrTitle.
  ///
  /// In ko, this message translates to:
  /// **'제목은 1~40자로 적어 주세요'**
  String get cgGroupErrTitle;

  /// No description provided for @cgGroupErrOrder.
  ///
  /// In ko, this message translates to:
  /// **'순서는 0~99 사이로 적어 주세요'**
  String get cgGroupErrOrder;

  /// No description provided for @cgGroupErrMembers.
  ///
  /// In ko, this message translates to:
  /// **'상품을 하나 이상 골라 주세요'**
  String get cgGroupErrMembers;

  /// No description provided for @cgGroupErrDirect.
  ///
  /// In ko, this message translates to:
  /// **'바로 열기는 상품을 하나만 골라 주세요'**
  String get cgGroupErrDirect;

  /// No description provided for @cgGroupErrMove.
  ///
  /// In ko, this message translates to:
  /// **'새 집과 오래된 집 상품, 집 크기 선택지를 골라 주세요'**
  String get cgGroupErrMove;

  /// No description provided for @cgGroupErrOtherGroup.
  ///
  /// In ko, this message translates to:
  /// **'상품이 다른 묶음에 들어 있어요. 그 묶음에서 먼저 빼 주세요'**
  String get cgGroupErrOtherGroup;

  /// No description provided for @cgGroupErrIcon.
  ///
  /// In ko, this message translates to:
  /// **'그림을 다시 골라 주세요'**
  String get cgGroupErrIcon;

  /// No description provided for @cgGroupErrUnknown.
  ///
  /// In ko, this message translates to:
  /// **'저장하지 못했어요. 다시 확인해 주세요'**
  String get cgGroupErrUnknown;

  /// No description provided for @checkoutPriceChanged.
  ///
  /// In ko, this message translates to:
  /// **'결제 금액이 바뀌었어요. 바뀐 금액을 확인하고 다시 결제해 주세요.'**
  String get checkoutPriceChanged;

  /// No description provided for @cTitle.
  ///
  /// In ko, this message translates to:
  /// **'운영 콘솔'**
  String get cTitle;

  /// No description provided for @cEmail.
  ///
  /// In ko, this message translates to:
  /// **'이메일'**
  String get cEmail;

  /// No description provided for @cPassword.
  ///
  /// In ko, this message translates to:
  /// **'비밀번호'**
  String get cPassword;

  /// No description provided for @cLogin.
  ///
  /// In ko, this message translates to:
  /// **'로그인'**
  String get cLogin;

  /// No description provided for @cLoginFailed.
  ///
  /// In ko, this message translates to:
  /// **'이메일 또는 비밀번호가 맞지 않아요'**
  String get cLoginFailed;

  /// No description provided for @cDashboard.
  ///
  /// In ko, this message translates to:
  /// **'대시보드'**
  String get cDashboard;

  /// No description provided for @cBookings.
  ///
  /// In ko, this message translates to:
  /// **'예약'**
  String get cBookings;

  /// No description provided for @cQuoteDesk.
  ///
  /// In ko, this message translates to:
  /// **'견적 데스크'**
  String get cQuoteDesk;

  /// No description provided for @cInbox.
  ///
  /// In ko, this message translates to:
  /// **'상담함'**
  String get cInbox;

  /// No description provided for @cCatalog.
  ///
  /// In ko, this message translates to:
  /// **'카탈로그 · 가격'**
  String get cCatalog;

  /// No description provided for @cMarketing.
  ///
  /// In ko, this message translates to:
  /// **'쿠폰 · 콘텐츠'**
  String get cMarketing;

  /// No description provided for @cPartners.
  ///
  /// In ko, this message translates to:
  /// **'파트너'**
  String get cPartners;

  /// No description provided for @cSettlements.
  ///
  /// In ko, this message translates to:
  /// **'정산'**
  String get cSettlements;

  /// No description provided for @cCustomers.
  ///
  /// In ko, this message translates to:
  /// **'고객'**
  String get cCustomers;

  /// No description provided for @cStaff.
  ///
  /// In ko, this message translates to:
  /// **'직원'**
  String get cStaff;

  /// No description provided for @cSearchCommand.
  ///
  /// In ko, this message translates to:
  /// **'검색 · 명령'**
  String get cSearchCommand;

  /// No description provided for @cPaletteHint.
  ///
  /// In ko, this message translates to:
  /// **'메뉴 이름이나 예약번호를 입력하세요'**
  String get cPaletteHint;

  /// No description provided for @cTodayJobs.
  ///
  /// In ko, this message translates to:
  /// **'오늘 작업'**
  String get cTodayJobs;

  /// No description provided for @cOpenQuotes.
  ///
  /// In ko, this message translates to:
  /// **'견적 대기'**
  String get cOpenQuotes;

  /// No description provided for @cUnassigned.
  ///
  /// In ko, this message translates to:
  /// **'미배정'**
  String get cUnassigned;

  /// No description provided for @cUnreadThreads.
  ///
  /// In ko, this message translates to:
  /// **'안 읽은 상담'**
  String get cUnreadThreads;

  /// No description provided for @cRevenue30.
  ///
  /// In ko, this message translates to:
  /// **'30일 결제액'**
  String get cRevenue30;

  /// No description provided for @cBookings30.
  ///
  /// In ko, this message translates to:
  /// **'30일 예약'**
  String get cBookings30;

  /// No description provided for @cByService.
  ///
  /// In ko, this message translates to:
  /// **'서비스별 예약 (30일)'**
  String get cByService;

  /// No description provided for @cAllStatus.
  ///
  /// In ko, this message translates to:
  /// **'전체 상태'**
  String get cAllStatus;

  /// No description provided for @cAllServices.
  ///
  /// In ko, this message translates to:
  /// **'전체 서비스'**
  String get cAllServices;

  /// No description provided for @cSearch.
  ///
  /// In ko, this message translates to:
  /// **'검색 (예약번호, 전화, 이름, 주소)'**
  String get cSearch;

  /// No description provided for @cNoResults.
  ///
  /// In ko, this message translates to:
  /// **'결과가 없어요'**
  String get cNoResults;

  /// No description provided for @cNumber.
  ///
  /// In ko, this message translates to:
  /// **'예약번호'**
  String get cNumber;

  /// No description provided for @cVisit.
  ///
  /// In ko, this message translates to:
  /// **'방문'**
  String get cVisit;

  /// No description provided for @cService.
  ///
  /// In ko, this message translates to:
  /// **'서비스'**
  String get cService;

  /// No description provided for @cStatus.
  ///
  /// In ko, this message translates to:
  /// **'상태'**
  String get cStatus;

  /// No description provided for @cTeam.
  ///
  /// In ko, this message translates to:
  /// **'팀'**
  String get cTeam;

  /// No description provided for @cAmount.
  ///
  /// In ko, this message translates to:
  /// **'금액'**
  String get cAmount;

  /// No description provided for @cCustomer.
  ///
  /// In ko, this message translates to:
  /// **'고객'**
  String get cCustomer;

  /// No description provided for @cPayments.
  ///
  /// In ko, this message translates to:
  /// **'결제'**
  String get cPayments;

  /// No description provided for @cChangeStatus.
  ///
  /// In ko, this message translates to:
  /// **'상태 변경'**
  String get cChangeStatus;

  /// No description provided for @cTeamName.
  ///
  /// In ko, this message translates to:
  /// **'배정 팀 이름'**
  String get cTeamName;

  /// No description provided for @cAssign.
  ///
  /// In ko, this message translates to:
  /// **'팀 배정'**
  String get cAssign;

  /// No description provided for @cMarkDone.
  ///
  /// In ko, this message translates to:
  /// **'완료 처리'**
  String get cMarkDone;

  /// No description provided for @cMarkDoneAsk.
  ///
  /// In ko, this message translates to:
  /// **'청소를 마친 예약만 완료 처리하세요. 완료한 예약은 되돌릴 수 없어요.'**
  String get cMarkDoneAsk;

  /// No description provided for @cConfirm.
  ///
  /// In ko, this message translates to:
  /// **'확정 처리'**
  String get cConfirm;

  /// No description provided for @cCancelRefund.
  ///
  /// In ko, this message translates to:
  /// **'취소 · 환불'**
  String get cCancelRefund;

  /// No description provided for @cRefundAmount.
  ///
  /// In ko, this message translates to:
  /// **'환불 금액 (비우면 전액)'**
  String get cRefundAmount;

  /// No description provided for @cDone.
  ///
  /// In ko, this message translates to:
  /// **'처리했어요'**
  String get cDone;

  /// No description provided for @cAnswers.
  ///
  /// In ko, this message translates to:
  /// **'고객 답변'**
  String get cAnswers;

  /// No description provided for @cEstimateCalc.
  ///
  /// In ko, this message translates to:
  /// **'자동 산정'**
  String get cEstimateCalc;

  /// No description provided for @cBase.
  ///
  /// In ko, this message translates to:
  /// **'기본'**
  String get cBase;

  /// No description provided for @cExtras.
  ///
  /// In ko, this message translates to:
  /// **'추가'**
  String get cExtras;

  /// No description provided for @cSurcharge.
  ///
  /// In ko, this message translates to:
  /// **'할증'**
  String get cSurcharge;

  /// No description provided for @cBeforeVat.
  ///
  /// In ko, this message translates to:
  /// **'부가세 전'**
  String get cBeforeVat;

  /// No description provided for @cProQuotes.
  ///
  /// In ko, this message translates to:
  /// **'파트너 견적'**
  String get cProQuotes;

  /// No description provided for @cNoProQuotes.
  ///
  /// In ko, this message translates to:
  /// **'아직 받은 견적이 없어요'**
  String get cNoProQuotes;

  /// No description provided for @cFinalPrice.
  ///
  /// In ko, this message translates to:
  /// **'고객 최종 금액'**
  String get cFinalPrice;

  /// No description provided for @cQuoteNote.
  ///
  /// In ko, this message translates to:
  /// **'고객에게 보낼 메모'**
  String get cQuoteNote;

  /// No description provided for @cSendQuote.
  ///
  /// In ko, this message translates to:
  /// **'고객에게 견적 보내기'**
  String get cSendQuote;

  /// No description provided for @cQuoteSent.
  ///
  /// In ko, this message translates to:
  /// **'견적을 보냈어요'**
  String get cQuoteSent;

  /// No description provided for @cCustomerChats.
  ///
  /// In ko, this message translates to:
  /// **'고객'**
  String get cCustomerChats;

  /// No description provided for @cPartnerChats.
  ///
  /// In ko, this message translates to:
  /// **'파트너'**
  String get cPartnerChats;

  /// No description provided for @cSelectBooking.
  ///
  /// In ko, this message translates to:
  /// **'예약을 선택하세요'**
  String get cSelectBooking;

  /// No description provided for @cRefunded.
  ///
  /// In ko, this message translates to:
  /// **'환불됨'**
  String get cRefunded;

  /// No description provided for @cPartRefunded.
  ///
  /// In ko, this message translates to:
  /// **'부분 환불'**
  String get cPartRefunded;

  /// No description provided for @cFailed.
  ///
  /// In ko, this message translates to:
  /// **'실패'**
  String get cFailed;

  /// No description provided for @cSelectThread.
  ///
  /// In ko, this message translates to:
  /// **'대화를 선택하세요'**
  String get cSelectThread;

  /// No description provided for @cReplyHint.
  ///
  /// In ko, this message translates to:
  /// **'답장 입력 · Ctrl+Enter 전송'**
  String get cReplyHint;

  /// No description provided for @cOpenBooking.
  ///
  /// In ko, this message translates to:
  /// **'예약 열기'**
  String get cOpenBooking;

  /// No description provided for @cShortcuts.
  ///
  /// In ko, this message translates to:
  /// **'J/K 이동 · Ctrl+K 명령'**
  String get cShortcuts;

  /// No description provided for @cPricing.
  ///
  /// In ko, this message translates to:
  /// **'가격'**
  String get cPricing;

  /// No description provided for @cMinutes.
  ///
  /// In ko, this message translates to:
  /// **'소요(분)'**
  String get cMinutes;

  /// No description provided for @cActive.
  ///
  /// In ko, this message translates to:
  /// **'판매 중'**
  String get cActive;

  /// No description provided for @cSaved.
  ///
  /// In ko, this message translates to:
  /// **'저장했어요'**
  String get cSaved;

  /// No description provided for @cSlotCapacity.
  ///
  /// In ko, this message translates to:
  /// **'시간대별 수용량'**
  String get cSlotCapacity;

  /// No description provided for @cUnlimited.
  ///
  /// In ko, this message translates to:
  /// **'제한 없음'**
  String get cUnlimited;

  /// No description provided for @cFormula.
  ///
  /// In ko, this message translates to:
  /// **'견적 산정식'**
  String get cFormula;

  /// No description provided for @cTabCancelPolicy.
  ///
  /// In ko, this message translates to:
  /// **'취소 정책'**
  String get cTabCancelPolicy;

  /// No description provided for @cPolicyDefaultBanner.
  ///
  /// In ko, this message translates to:
  /// **'기본값이에요. 아래 내용을 확인하고 저장해 주세요.'**
  String get cPolicyDefaultBanner;

  /// No description provided for @cPolicyDaysBefore.
  ///
  /// In ko, this message translates to:
  /// **'방문 며칠 전부터 (일)'**
  String get cPolicyDaysBefore;

  /// No description provided for @cPolicyPercent.
  ///
  /// In ko, this message translates to:
  /// **'수수료 % (비우면 앱 취소 불가)'**
  String get cPolicyPercent;

  /// No description provided for @cPolicyMinFee.
  ///
  /// In ko, this message translates to:
  /// **'최소 수수료 (원)'**
  String get cPolicyMinFee;

  /// No description provided for @cPolicyReschedule.
  ///
  /// In ko, this message translates to:
  /// **'일정 변경 가능 (방문 며칠 전부터)'**
  String get cPolicyReschedule;

  /// No description provided for @cPolicyHint.
  ///
  /// In ko, this message translates to:
  /// **'고객 앱 취소 화면에 바로 반영돼요. 이용약관은 빌드 후 갱신돼요.'**
  String get cPolicyHint;

  /// No description provided for @f_base_studio.
  ///
  /// In ko, this message translates to:
  /// **'원룸 기본'**
  String get f_base_studio;

  /// No description provided for @f_base_one_and_half.
  ///
  /// In ko, this message translates to:
  /// **'1.5룸 기본'**
  String get f_base_one_and_half;

  /// No description provided for @f_base_two_rooms.
  ///
  /// In ko, this message translates to:
  /// **'방 2개 기본'**
  String get f_base_two_rooms;

  /// No description provided for @f_base_three_rooms.
  ///
  /// In ko, this message translates to:
  /// **'방 3개 기본'**
  String get f_base_three_rooms;

  /// No description provided for @f_base_four_plus.
  ///
  /// In ko, this message translates to:
  /// **'방 4개 이상 기본'**
  String get f_base_four_plus;

  /// No description provided for @f_per_extra_bathroom.
  ///
  /// In ko, this message translates to:
  /// **'욕실 추가당'**
  String get f_per_extra_bathroom;

  /// No description provided for @f_per_balcony.
  ///
  /// In ko, this message translates to:
  /// **'발코니당'**
  String get f_per_balcony;

  /// No description provided for @f_duplex.
  ///
  /// In ko, this message translates to:
  /// **'복층'**
  String get f_duplex;

  /// No description provided for @f_no_elevator_high_floor.
  ///
  /// In ko, this message translates to:
  /// **'엘리베이터 없음 + 3층 이상'**
  String get f_no_elevator_high_floor;

  /// No description provided for @cIssueCoupon.
  ///
  /// In ko, this message translates to:
  /// **'쿠폰 발급'**
  String get cIssueCoupon;

  /// No description provided for @cCouponName.
  ///
  /// In ko, this message translates to:
  /// **'쿠폰 이름'**
  String get cCouponName;

  /// No description provided for @cCouponPhones.
  ///
  /// In ko, this message translates to:
  /// **'대상 전화번호 (줄바꿈으로 구분)'**
  String get cCouponPhones;

  /// No description provided for @cAllCustomers.
  ///
  /// In ko, this message translates to:
  /// **'전체 고객에게'**
  String get cAllCustomers;

  /// No description provided for @cIssued.
  ///
  /// In ko, this message translates to:
  /// **'{n}장 발급했어요'**
  String cIssued(String n);

  /// No description provided for @cContent.
  ///
  /// In ko, this message translates to:
  /// **'콘텐츠'**
  String get cContent;

  /// No description provided for @cKind_notice.
  ///
  /// In ko, this message translates to:
  /// **'공지'**
  String get cKind_notice;

  /// No description provided for @cKind_tip.
  ///
  /// In ko, this message translates to:
  /// **'팁'**
  String get cKind_tip;

  /// No description provided for @cKind_faq.
  ///
  /// In ko, this message translates to:
  /// **'FAQ'**
  String get cKind_faq;

  /// No description provided for @cKind_banner.
  ///
  /// In ko, this message translates to:
  /// **'배너'**
  String get cKind_banner;

  /// No description provided for @cKind_legal.
  ///
  /// In ko, this message translates to:
  /// **'약관'**
  String get cKind_legal;

  /// No description provided for @cNewContent.
  ///
  /// In ko, this message translates to:
  /// **'새 콘텐츠'**
  String get cNewContent;

  /// No description provided for @cTitleField.
  ///
  /// In ko, this message translates to:
  /// **'제목'**
  String get cTitleField;

  /// No description provided for @cBodyField.
  ///
  /// In ko, this message translates to:
  /// **'본문'**
  String get cBodyField;

  /// No description provided for @cCardLabel.
  ///
  /// In ko, this message translates to:
  /// **'배너 카드 문구'**
  String get cCardLabel;

  /// No description provided for @cCardValue.
  ///
  /// In ko, this message translates to:
  /// **'배너 카드 강조 값'**
  String get cCardValue;

  /// No description provided for @cSlug.
  ///
  /// In ko, this message translates to:
  /// **'식별자 (약관: privacy / terms)'**
  String get cSlug;

  /// No description provided for @cVerify.
  ///
  /// In ko, this message translates to:
  /// **'승인'**
  String get cVerify;

  /// No description provided for @cSuspend.
  ///
  /// In ko, this message translates to:
  /// **'중지'**
  String get cSuspend;

  /// No description provided for @cPro_pending.
  ///
  /// In ko, this message translates to:
  /// **'승인 대기'**
  String get cPro_pending;

  /// No description provided for @cPro_verified.
  ///
  /// In ko, this message translates to:
  /// **'활동 중'**
  String get cPro_verified;

  /// No description provided for @cPro_suspended.
  ///
  /// In ko, this message translates to:
  /// **'중지됨'**
  String get cPro_suspended;

  /// No description provided for @cCompleted.
  ///
  /// In ko, this message translates to:
  /// **'완료'**
  String get cCompleted;

  /// No description provided for @cCancelledN.
  ///
  /// In ko, this message translates to:
  /// **'취소'**
  String get cCancelledN;

  /// No description provided for @cRating.
  ///
  /// In ko, this message translates to:
  /// **'평점'**
  String get cRating;

  /// No description provided for @cFeeRate.
  ///
  /// In ko, this message translates to:
  /// **'수수료율 {rate}%'**
  String cFeeRate(String rate);

  /// No description provided for @cProsEmpty.
  ///
  /// In ko, this message translates to:
  /// **'아직 파트너가 없어요'**
  String get cProsEmpty;

  /// No description provided for @cProsEmptyBody.
  ///
  /// In ko, this message translates to:
  /// **'파트너는 파트너 앱에서 가입해요. 가입하면 여기에서 확인하고 승인할 수 있어요.'**
  String get cProsEmptyBody;

  /// No description provided for @cRunPayouts.
  ///
  /// In ko, this message translates to:
  /// **'정산 지급 실행'**
  String get cRunPayouts;

  /// No description provided for @cPayoutDate.
  ///
  /// In ko, this message translates to:
  /// **'지급 기준일'**
  String get cPayoutDate;

  /// No description provided for @cPayoutDone.
  ///
  /// In ko, this message translates to:
  /// **'{n}명에게 지급 처리했어요'**
  String cPayoutDone(String n);

  /// No description provided for @cHold.
  ///
  /// In ko, this message translates to:
  /// **'보류'**
  String get cHold;

  /// No description provided for @cRelease.
  ///
  /// In ko, this message translates to:
  /// **'보류 해제'**
  String get cRelease;

  /// No description provided for @cNet.
  ///
  /// In ko, this message translates to:
  /// **'지급액'**
  String get cNet;

  /// No description provided for @cAddStaff.
  ///
  /// In ko, this message translates to:
  /// **'직원 추가'**
  String get cAddStaff;

  /// No description provided for @cRoleAdmin.
  ///
  /// In ko, this message translates to:
  /// **'관리자'**
  String get cRoleAdmin;

  /// No description provided for @cRoleConsultant.
  ///
  /// In ko, this message translates to:
  /// **'상담원'**
  String get cRoleConsultant;

  /// No description provided for @cDeactivate.
  ///
  /// In ko, this message translates to:
  /// **'비활성화'**
  String get cDeactivate;

  /// No description provided for @cActivate.
  ///
  /// In ko, this message translates to:
  /// **'활성화'**
  String get cActivate;

  /// No description provided for @cPasswordRule.
  ///
  /// In ko, this message translates to:
  /// **'12자 이상'**
  String get cPasswordRule;

  /// No description provided for @cAdminOnly.
  ///
  /// In ko, this message translates to:
  /// **'관리자만 할 수 있어요'**
  String get cAdminOnly;

  /// No description provided for @cBookingsCount.
  ///
  /// In ko, this message translates to:
  /// **'예약 {n}건'**
  String cBookingsCount(String n);

  /// No description provided for @cJoined.
  ///
  /// In ko, this message translates to:
  /// **'가입'**
  String get cJoined;

  /// No description provided for @cNewBooking.
  ///
  /// In ko, this message translates to:
  /// **'새 예약이 들어왔어요'**
  String get cNewBooking;

  /// No description provided for @cNewMessage.
  ///
  /// In ko, this message translates to:
  /// **'새 메시지'**
  String get cNewMessage;

  /// No description provided for @cConfirmAsk.
  ///
  /// In ko, this message translates to:
  /// **'정말 진행할까요?'**
  String get cConfirmAsk;

  /// No description provided for @cServerTitle.
  ///
  /// In ko, this message translates to:
  /// **'서버 주소 입력'**
  String get cServerTitle;

  /// No description provided for @cServerBody.
  ///
  /// In ko, this message translates to:
  /// **'설치할 때 안내받은 https:// 로 시작하는 서버 주소를 입력하세요. 한 번만 입력하면 돼요.'**
  String get cServerBody;

  /// No description provided for @cServerSave.
  ///
  /// In ko, this message translates to:
  /// **'저장하고 계속'**
  String get cServerSave;

  /// No description provided for @cServerInvalid.
  ///
  /// In ko, this message translates to:
  /// **'올바른 주소가 아니에요. https:// 로 시작하는 서버 주소를 입력하세요.'**
  String get cServerInvalid;

  /// No description provided for @cServerChange.
  ///
  /// In ko, this message translates to:
  /// **'서버 주소 변경'**
  String get cServerChange;

  /// No description provided for @svc_window.
  ///
  /// In ko, this message translates to:
  /// **'창문 청소'**
  String get svc_window;

  /// No description provided for @svc_disinfection.
  ///
  /// In ko, this message translates to:
  /// **'방역·소독'**
  String get svc_disinfection;

  /// No description provided for @svcDesc_window.
  ///
  /// In ko, this message translates to:
  /// **'창문 안팎을 창 크기별 개수대로 청소해요'**
  String get svcDesc_window;

  /// No description provided for @svcDesc_disinfection.
  ///
  /// In ko, this message translates to:
  /// **'필요한 방역과 소독을 골라 주세요'**
  String get svcDesc_disinfection;

  /// No description provided for @unitTitle_window.
  ///
  /// In ko, this message translates to:
  /// **'창문 크기와 개수를\n골라 주세요.'**
  String get unitTitle_window;

  /// No description provided for @unitTitle_disinfection.
  ///
  /// In ko, this message translates to:
  /// **'방역 종류를\n골라 주세요.'**
  String get unitTitle_disinfection;

  /// No description provided for @unit_window_small.
  ///
  /// In ko, this message translates to:
  /// **'작은 창 (1m 미만)'**
  String get unit_window_small;

  /// No description provided for @unit_window_large.
  ///
  /// In ko, this message translates to:
  /// **'큰 창 (1m 이상)'**
  String get unit_window_large;

  /// No description provided for @unit_pest.
  ///
  /// In ko, this message translates to:
  /// **'해충 방역'**
  String get unit_pest;

  /// No description provided for @unit_mite_bedbug.
  ///
  /// In ko, this message translates to:
  /// **'진드기·빈대 퇴치'**
  String get unit_mite_bedbug;

  /// No description provided for @unit_sanitize.
  ///
  /// In ko, this message translates to:
  /// **'살균·바이러스 소독'**
  String get unit_sanitize;

  /// No description provided for @unit_sick_house.
  ///
  /// In ko, this message translates to:
  /// **'새집증후군 제거'**
  String get unit_sick_house;

  /// No description provided for @unitShort_wall.
  ///
  /// In ko, this message translates to:
  /// **'벽걸이'**
  String get unitShort_wall;

  /// No description provided for @unitShort_stand.
  ///
  /// In ko, this message translates to:
  /// **'스탠드'**
  String get unitShort_stand;

  /// No description provided for @unitShort_two_in_one.
  ///
  /// In ko, this message translates to:
  /// **'2in1'**
  String get unitShort_two_in_one;

  /// No description provided for @unitShort_ceiling.
  ///
  /// In ko, this message translates to:
  /// **'천장형'**
  String get unitShort_ceiling;

  /// No description provided for @unitShort_seat_1_2.
  ///
  /// In ko, this message translates to:
  /// **'1~2인용'**
  String get unitShort_seat_1_2;

  /// No description provided for @unitShort_seat_3.
  ///
  /// In ko, this message translates to:
  /// **'3인용'**
  String get unitShort_seat_3;

  /// No description provided for @unitShort_seat_4_plus.
  ///
  /// In ko, this message translates to:
  /// **'4인용 이상'**
  String get unitShort_seat_4_plus;

  /// No description provided for @unitShort_l_shape.
  ///
  /// In ko, this message translates to:
  /// **'L자'**
  String get unitShort_l_shape;

  /// No description provided for @unitShort_small.
  ///
  /// In ko, this message translates to:
  /// **'작은 창 (1m 미만)'**
  String get unitShort_small;

  /// No description provided for @unitShort_large.
  ///
  /// In ko, this message translates to:
  /// **'큰 창 (1m 이상)'**
  String get unitShort_large;

  /// No description provided for @unitShort_pest.
  ///
  /// In ko, this message translates to:
  /// **'해충 방역'**
  String get unitShort_pest;

  /// No description provided for @unitShort_mite_bedbug.
  ///
  /// In ko, this message translates to:
  /// **'진드기·빈대'**
  String get unitShort_mite_bedbug;

  /// No description provided for @unitShort_sanitize.
  ///
  /// In ko, this message translates to:
  /// **'살균·소독'**
  String get unitShort_sanitize;

  /// No description provided for @unitShort_sick_house.
  ///
  /// In ko, this message translates to:
  /// **'새집증후군'**
  String get unitShort_sick_house;

  /// No description provided for @unitHint.
  ///
  /// In ko, this message translates to:
  /// **'필요한 만큼 +, −로 골라 주세요'**
  String get unitHint;

  /// No description provided for @countsDiscount.
  ///
  /// In ko, this message translates to:
  /// **'{percent}% 할인 적용 (2개 이상 선택)'**
  String countsDiscount(String percent);

  /// No description provided for @countMinus.
  ///
  /// In ko, this message translates to:
  /// **'개수 줄이기'**
  String get countMinus;

  /// No description provided for @countPlus.
  ///
  /// In ko, this message translates to:
  /// **'개수 늘리기'**
  String get countPlus;

  /// No description provided for @countSelect.
  ///
  /// In ko, this message translates to:
  /// **'선택'**
  String get countSelect;

  /// No description provided for @svcNotes_disinfection.
  ///
  /// In ko, this message translates to:
  /// **'가격은 약 30평 기준이에요\n더 넓은 집은 채팅에서 금액을 조정해 드려요'**
  String get svcNotes_disinfection;

  /// No description provided for @ok.
  ///
  /// In ko, this message translates to:
  /// **'확인'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In ko, this message translates to:
  /// **'취소'**
  String get cancel;

  /// No description provided for @next.
  ///
  /// In ko, this message translates to:
  /// **'다음'**
  String get next;

  /// No description provided for @close.
  ///
  /// In ko, this message translates to:
  /// **'닫기'**
  String get close;

  /// No description provided for @save.
  ///
  /// In ko, this message translates to:
  /// **'저장'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In ko, this message translates to:
  /// **'삭제'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In ko, this message translates to:
  /// **'수정'**
  String get edit;

  /// No description provided for @change.
  ///
  /// In ko, this message translates to:
  /// **'변경'**
  String get change;

  /// No description provided for @retry.
  ///
  /// In ko, this message translates to:
  /// **'다시 시도'**
  String get retry;

  /// No description provided for @yes.
  ///
  /// In ko, this message translates to:
  /// **'예'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In ko, this message translates to:
  /// **'아니요'**
  String get no;

  /// No description provided for @required.
  ///
  /// In ko, this message translates to:
  /// **'필수'**
  String get required;

  /// No description provided for @viewAll.
  ///
  /// In ko, this message translates to:
  /// **'전체 보기'**
  String get viewAll;

  /// No description provided for @today.
  ///
  /// In ko, this message translates to:
  /// **'오늘'**
  String get today;

  /// No description provided for @errorGeneric.
  ///
  /// In ko, this message translates to:
  /// **'문제가 생겼어요. 잠시 후 다시 시도해 주세요.'**
  String get errorGeneric;

  /// No description provided for @errorNetwork.
  ///
  /// In ko, this message translates to:
  /// **'인터넷 연결을 확인해 주세요'**
  String get errorNetwork;

  /// No description provided for @err_invalid_phone.
  ///
  /// In ko, this message translates to:
  /// **'휴대폰 번호를 확인해 주세요'**
  String get err_invalid_phone;

  /// No description provided for @err_otp_invalid.
  ///
  /// In ko, this message translates to:
  /// **'인증번호가 맞지 않아요'**
  String get err_otp_invalid;

  /// No description provided for @err_otp_expired.
  ///
  /// In ko, this message translates to:
  /// **'인증번호가 만료됐어요. 다시 받아 주세요.'**
  String get err_otp_expired;

  /// No description provided for @err_rate_limited.
  ///
  /// In ko, this message translates to:
  /// **'요청이 너무 많아요. 잠시 후 다시 시도해 주세요.'**
  String get err_rate_limited;

  /// No description provided for @err_studio_too_large.
  ///
  /// In ko, this message translates to:
  /// **'원룸 청소는 10평 이하만 가능해요.'**
  String get err_studio_too_large;

  /// No description provided for @err_date_out_of_range.
  ///
  /// In ko, this message translates to:
  /// **'내일부터 60일 이내로 골라 주세요'**
  String get err_date_out_of_range;

  /// No description provided for @err_slot_full.
  ///
  /// In ko, this message translates to:
  /// **'그 시간은 마감됐어요. 다른 시간을 골라 주세요.'**
  String get err_slot_full;

  /// No description provided for @err_coupon_expired.
  ///
  /// In ko, this message translates to:
  /// **'기간이 지난 쿠폰이에요'**
  String get err_coupon_expired;

  /// No description provided for @err_coupon_used.
  ///
  /// In ko, this message translates to:
  /// **'이미 사용한 쿠폰이에요'**
  String get err_coupon_used;

  /// No description provided for @err_coupon_wrong_service.
  ///
  /// In ko, this message translates to:
  /// **'이 서비스에는 쓸 수 없는 쿠폰이에요'**
  String get err_coupon_wrong_service;

  /// No description provided for @err_payment_failed.
  ///
  /// In ko, this message translates to:
  /// **'결제가 승인되지 않았어요. 다른 결제수단을 써 주세요.'**
  String get err_payment_failed;

  /// No description provided for @err_payment_method_required.
  ///
  /// In ko, this message translates to:
  /// **'결제수단을 선택해 주세요'**
  String get err_payment_method_required;

  /// No description provided for @err_cancellation_window_closed.
  ///
  /// In ko, this message translates to:
  /// **'이 시점부터는 앱에서 취소할 수 없어요. 상담팀에 문의해 주세요'**
  String get err_cancellation_window_closed;

  /// No description provided for @err_address_required.
  ///
  /// In ko, this message translates to:
  /// **'방문할 주소를 등록해 주세요'**
  String get err_address_required;

  /// No description provided for @err_already_taken.
  ///
  /// In ko, this message translates to:
  /// **'다른 파트너가 먼저 수락했어요'**
  String get err_already_taken;

  /// No description provided for @err_invalid_address.
  ///
  /// In ko, this message translates to:
  /// **'주소 정보를 모두 입력해 주세요'**
  String get err_invalid_address;

  /// No description provided for @tabHome.
  ///
  /// In ko, this message translates to:
  /// **'홈'**
  String get tabHome;

  /// No description provided for @tabBookings.
  ///
  /// In ko, this message translates to:
  /// **'내 예약'**
  String get tabBookings;

  /// No description provided for @tabChat.
  ///
  /// In ko, this message translates to:
  /// **'상담'**
  String get tabChat;

  /// No description provided for @tabMore.
  ///
  /// In ko, this message translates to:
  /// **'더보기'**
  String get tabMore;

  /// No description provided for @introTitle.
  ///
  /// In ko, this message translates to:
  /// **'전문가의 청소를\n가장 쉽게 예약하세요'**
  String get introTitle;

  /// No description provided for @introBody.
  ///
  /// In ko, this message translates to:
  /// **'정찰 가격 · 검증된 청소팀 · 실시간 진행 상황'**
  String get introBody;

  /// No description provided for @introStart.
  ///
  /// In ko, this message translates to:
  /// **'휴대폰 번호로 시작하기'**
  String get introStart;

  /// No description provided for @loginPhoneTitle.
  ///
  /// In ko, this message translates to:
  /// **'휴대폰 번호를 알려주세요'**
  String get loginPhoneTitle;

  /// No description provided for @loginPhoneHint.
  ///
  /// In ko, this message translates to:
  /// **'010-0000-0000'**
  String get loginPhoneHint;

  /// No description provided for @loginSendCode.
  ///
  /// In ko, this message translates to:
  /// **'인증번호 받기'**
  String get loginSendCode;

  /// No description provided for @loginCodeTitle.
  ///
  /// In ko, this message translates to:
  /// **'인증번호 6자리를 입력해 주세요'**
  String get loginCodeTitle;

  /// No description provided for @loginCodeSentTo.
  ///
  /// In ko, this message translates to:
  /// **'{phone}(으)로 보냈어요'**
  String loginCodeSentTo(String phone);

  /// No description provided for @loginResend.
  ///
  /// In ko, this message translates to:
  /// **'다시 받기'**
  String get loginResend;

  /// No description provided for @loginVerify.
  ///
  /// In ko, this message translates to:
  /// **'확인'**
  String get loginVerify;

  /// No description provided for @loginTerms.
  ///
  /// In ko, this message translates to:
  /// **'계속하면 이용약관과 개인정보 처리방침에 동의하게 돼요'**
  String get loginTerms;

  /// No description provided for @profileTitle.
  ///
  /// In ko, this message translates to:
  /// **'이름을 알려주세요'**
  String get profileTitle;

  /// No description provided for @profileNameHint.
  ///
  /// In ko, this message translates to:
  /// **'이름'**
  String get profileNameHint;

  /// No description provided for @profileDone.
  ///
  /// In ko, this message translates to:
  /// **'시작하기'**
  String get profileDone;

  /// No description provided for @welcomeToast.
  ///
  /// In ko, this message translates to:
  /// **'가입 축하 쿠폰 2장을 드렸어요'**
  String get welcomeToast;

  /// No description provided for @svc_studio.
  ///
  /// In ko, this message translates to:
  /// **'원룸 청소'**
  String get svc_studio;

  /// No description provided for @svc_kitchen.
  ///
  /// In ko, this message translates to:
  /// **'주방 청소'**
  String get svc_kitchen;

  /// No description provided for @svc_bathroom.
  ///
  /// In ko, this message translates to:
  /// **'화장실 청소'**
  String get svc_bathroom;

  /// No description provided for @svc_mattress.
  ///
  /// In ko, this message translates to:
  /// **'매트리스 청소'**
  String get svc_mattress;

  /// No description provided for @svc_aircon.
  ///
  /// In ko, this message translates to:
  /// **'에어컨 청소'**
  String get svc_aircon;

  /// No description provided for @svc_sofa.
  ///
  /// In ko, this message translates to:
  /// **'소파 청소'**
  String get svc_sofa;

  /// No description provided for @svc_move_out.
  ///
  /// In ko, this message translates to:
  /// **'이사 청소'**
  String get svc_move_out;

  /// No description provided for @svc_move_in.
  ///
  /// In ko, this message translates to:
  /// **'입주 청소'**
  String get svc_move_in;

  /// No description provided for @svcShort_studio.
  ///
  /// In ko, this message translates to:
  /// **'원룸'**
  String get svcShort_studio;

  /// No description provided for @svcShort_kitchen.
  ///
  /// In ko, this message translates to:
  /// **'주방'**
  String get svcShort_kitchen;

  /// No description provided for @svcShort_bathroom.
  ///
  /// In ko, this message translates to:
  /// **'화장실'**
  String get svcShort_bathroom;

  /// No description provided for @svcShort_mattress.
  ///
  /// In ko, this message translates to:
  /// **'매트리스'**
  String get svcShort_mattress;

  /// No description provided for @svcShort_aircon.
  ///
  /// In ko, this message translates to:
  /// **'에어컨'**
  String get svcShort_aircon;

  /// No description provided for @svcShort_sofa.
  ///
  /// In ko, this message translates to:
  /// **'소파'**
  String get svcShort_sofa;

  /// No description provided for @svcShort_move_out.
  ///
  /// In ko, this message translates to:
  /// **'이사'**
  String get svcShort_move_out;

  /// No description provided for @svcShort_move_in.
  ///
  /// In ko, this message translates to:
  /// **'입주'**
  String get svcShort_move_in;

  /// No description provided for @svcDesc_studio.
  ///
  /// In ko, this message translates to:
  /// **'방 1개, 화장실 1개인 10평 이하 원룸을 2시간 동안 꼼꼼하게 청소해요.'**
  String get svcDesc_studio;

  /// No description provided for @svcDesc_kitchen.
  ///
  /// In ko, this message translates to:
  /// **'싱크대, 가스레인지, 후드 겉면, 상판을 중심으로 주방을 집중 청소해요.'**
  String get svcDesc_kitchen;

  /// No description provided for @svcDesc_bathroom.
  ///
  /// In ko, this message translates to:
  /// **'선반, 수전, 세면대와 변기의 안팎을 청소하고 바닥 물기까지 정리해요.'**
  String get svcDesc_bathroom;

  /// No description provided for @svcDesc_mattress.
  ///
  /// In ko, this message translates to:
  /// **'전문 장비로 먼지, 진드기, 얼룩을 흡입하고 스팀으로 살균 세척해요.'**
  String get svcDesc_mattress;

  /// No description provided for @svcDesc_aircon.
  ///
  /// In ko, this message translates to:
  /// **'분해 후 열교환기, 송풍팬, 필터를 고압 세척하고 살균으로 마무리해요.'**
  String get svcDesc_aircon;

  /// No description provided for @svcDesc_sofa.
  ///
  /// In ko, this message translates to:
  /// **'소재에 맞는 세제로 오염을 분해하고 습식 추출 방식으로 세척해요.'**
  String get svcDesc_sofa;

  /// No description provided for @svcDesc_move_out.
  ///
  /// In ko, this message translates to:
  /// **'이사 나가기 전, 짐을 뺀 집을 전문 청소팀이 장비를 가지고 방문해 청소해요.'**
  String get svcDesc_move_out;

  /// No description provided for @svcDesc_move_in.
  ///
  /// In ko, this message translates to:
  /// **'새 집에 들어가기 전, 전문 청소팀이 장비를 가지고 방문해 실내를 청소해요.'**
  String get svcDesc_move_in;

  /// No description provided for @svcNotes_bathroom.
  ///
  /// In ko, this message translates to:
  /// **'배수구·변기 막힘이 있으면 서비스가 제한될 수 있어요\n특수 약품이 필요한 청소, 천장·환풍기 청소는 제공하지 않아요\n오래된 곰팡이·찌든 때는 완전히 제거되지 않을 수 있어요'**
  String get svcNotes_bathroom;

  /// No description provided for @svcNotes_mattress.
  ///
  /// In ko, this message translates to:
  /// **'싱글부터 킹 사이즈까지 같은 금액이에요\n세척 후 완전 건조까지 4~6시간 걸려요\n스프링 손상, 꺼짐 등 구조적인 문제는 개선되지 않아요'**
  String get svcNotes_mattress;

  /// No description provided for @svcNotes_aircon.
  ///
  /// In ko, this message translates to:
  /// **'제조 10년 이상 제품은 분해 세척이 어려울 수 있어요\n실외기 청소는 포함되지 않아요\n세척 전후 정상 작동 여부를 함께 확인해요'**
  String get svcNotes_aircon;

  /// No description provided for @svcNotes_sofa.
  ///
  /// In ko, this message translates to:
  /// **'가죽 소파는 클리닝과 보습 코팅으로 진행돼요\n오래된 얼룩·이염은 완전히 제거되지 않을 수 있어요\n완전 건조까지 4~6시간 걸려요'**
  String get svcNotes_sofa;

  /// No description provided for @unitTitle_bathroom.
  ///
  /// In ko, this message translates to:
  /// **'화장실 개수'**
  String get unitTitle_bathroom;

  /// No description provided for @unitTitle_mattress.
  ///
  /// In ko, this message translates to:
  /// **'매트리스 개수'**
  String get unitTitle_mattress;

  /// No description provided for @unitTitle_aircon.
  ///
  /// In ko, this message translates to:
  /// **'에어컨 종류를\n선택해 주세요.'**
  String get unitTitle_aircon;

  /// No description provided for @unitTitle_sofa.
  ///
  /// In ko, this message translates to:
  /// **'소파 크기'**
  String get unitTitle_sofa;

  /// No description provided for @unit_count.
  ///
  /// In ko, this message translates to:
  /// **'{n}개'**
  String unit_count(String n);

  /// No description provided for @unit_wall.
  ///
  /// In ko, this message translates to:
  /// **'벽걸이 1대'**
  String get unit_wall;

  /// No description provided for @unit_stand.
  ///
  /// In ko, this message translates to:
  /// **'스탠드 1대'**
  String get unit_stand;

  /// No description provided for @unit_two_in_one.
  ///
  /// In ko, this message translates to:
  /// **'2in1 (스탠드+벽걸이)'**
  String get unit_two_in_one;

  /// No description provided for @unit_ceiling.
  ///
  /// In ko, this message translates to:
  /// **'천장형 1대'**
  String get unit_ceiling;

  /// No description provided for @unit_seat_1_2.
  ///
  /// In ko, this message translates to:
  /// **'1~2인용'**
  String get unit_seat_1_2;

  /// No description provided for @unit_seat_3.
  ///
  /// In ko, this message translates to:
  /// **'3인용'**
  String get unit_seat_3;

  /// No description provided for @unit_seat_4_plus.
  ///
  /// In ko, this message translates to:
  /// **'4인용 이상'**
  String get unit_seat_4_plus;

  /// No description provided for @unit_l_shape.
  ///
  /// In ko, this message translates to:
  /// **'L자 · 카우치'**
  String get unit_l_shape;

  /// No description provided for @durH.
  ///
  /// In ko, this message translates to:
  /// **'{h}시간'**
  String durH(String h);

  /// No description provided for @durHM.
  ///
  /// In ko, this message translates to:
  /// **'{h}시간 {m}분'**
  String durHM(String h, String m);

  /// No description provided for @durM.
  ///
  /// In ko, this message translates to:
  /// **'{m}분'**
  String durM(String m);

  /// No description provided for @about.
  ///
  /// In ko, this message translates to:
  /// **'약 {value}'**
  String about(String value);

  /// No description provided for @fromPrice.
  ///
  /// In ko, this message translates to:
  /// **'{price}~'**
  String fromPrice(String price);

  /// No description provided for @quoteBadge.
  ///
  /// In ko, this message translates to:
  /// **'견적'**
  String get quoteBadge;

  /// No description provided for @status0.
  ///
  /// In ko, this message translates to:
  /// **'상담 중'**
  String get status0;

  /// No description provided for @status1.
  ///
  /// In ko, this message translates to:
  /// **'예약 확정'**
  String get status1;

  /// No description provided for @status2.
  ///
  /// In ko, this message translates to:
  /// **'팀 배정 완료'**
  String get status2;

  /// No description provided for @status3.
  ///
  /// In ko, this message translates to:
  /// **'청소 완료'**
  String get status3;

  /// No description provided for @statusCancelled.
  ///
  /// In ko, this message translates to:
  /// **'취소됨'**
  String get statusCancelled;

  /// No description provided for @homeGreeting.
  ///
  /// In ko, this message translates to:
  /// **'{name}님,\n오늘은 어디를 깨끗하게 할까요?'**
  String homeGreeting(String name);

  /// No description provided for @homeGreetingAnon.
  ///
  /// In ko, this message translates to:
  /// **'오늘은 어디를\n깨끗하게 할까요?'**
  String get homeGreetingAnon;

  /// No description provided for @homeUpcoming.
  ///
  /// In ko, this message translates to:
  /// **'다가오는 예약'**
  String get homeUpcoming;

  /// No description provided for @dDay.
  ///
  /// In ko, this message translates to:
  /// **'D-{days}'**
  String dDay(String days);

  /// No description provided for @homeServices.
  ///
  /// In ko, this message translates to:
  /// **'어떤 청소가 필요하세요?'**
  String get homeServices;

  /// No description provided for @homeAddAddress.
  ///
  /// In ko, this message translates to:
  /// **'주소를 등록하면 가능한 서비스와 가격을 바로 보여드려요'**
  String get homeAddAddress;

  /// No description provided for @homeAddAddressCta.
  ///
  /// In ko, this message translates to:
  /// **'주소 등록'**
  String get homeAddAddressCta;

  /// No description provided for @homeRebook.
  ///
  /// In ko, this message translates to:
  /// **'{service} 다시 예약하기'**
  String homeRebook(String service);

  /// No description provided for @homeRebookBody.
  ///
  /// In ko, this message translates to:
  /// **'지난번과 같은 조건으로 빠르게 예약해요'**
  String get homeRebookBody;

  /// No description provided for @homeNotices.
  ///
  /// In ko, this message translates to:
  /// **'새 소식'**
  String get homeNotices;

  /// No description provided for @trustVat.
  ///
  /// In ko, this message translates to:
  /// **'부가세 포함\n표시된 가격 그대로'**
  String get trustVat;

  /// No description provided for @trustCancel.
  ///
  /// In ko, this message translates to:
  /// **'방문 2일 전까지\n무료 취소'**
  String get trustCancel;

  /// No description provided for @trustCard.
  ///
  /// In ko, this message translates to:
  /// **'카드 정보는\n결제사에만 보관'**
  String get trustCard;

  /// No description provided for @stepOf.
  ///
  /// In ko, this message translates to:
  /// **'{current} / {total}'**
  String stepOf(String current, String total);

  /// No description provided for @chooseDate.
  ///
  /// In ko, this message translates to:
  /// **'날짜 고르기'**
  String get chooseDate;

  /// No description provided for @notIncluded.
  ///
  /// In ko, this message translates to:
  /// **'꼭 확인해 주세요'**
  String get notIncluded;

  /// No description provided for @studioBlockedTitle.
  ///
  /// In ko, this message translates to:
  /// **'{size}평은 원룸 청소 대상이 아니에요'**
  String studioBlockedTitle(String size);

  /// No description provided for @studioBlockedBody.
  ///
  /// In ko, this message translates to:
  /// **'상담팀이 집에 맞는 서비스를 추천해 드릴게요.'**
  String get studioBlockedBody;

  /// No description provided for @consultCta.
  ///
  /// In ko, this message translates to:
  /// **'상담으로 문의하기'**
  String get consultCta;

  /// No description provided for @addressTitle.
  ///
  /// In ko, this message translates to:
  /// **'어디로 방문할까요?'**
  String get addressTitle;

  /// No description provided for @addressAdd.
  ///
  /// In ko, this message translates to:
  /// **'주소 추가'**
  String get addressAdd;

  /// No description provided for @addressLabel.
  ///
  /// In ko, this message translates to:
  /// **'이름'**
  String get addressLabel;

  /// No description provided for @addressLabelHint.
  ///
  /// In ko, this message translates to:
  /// **'예: 우리집'**
  String get addressLabelHint;

  /// No description provided for @addressDistrict.
  ///
  /// In ko, this message translates to:
  /// **'구'**
  String get addressDistrict;

  /// No description provided for @addressRoad.
  ///
  /// In ko, this message translates to:
  /// **'도로명 주소'**
  String get addressRoad;

  /// No description provided for @addressDetail.
  ///
  /// In ko, this message translates to:
  /// **'상세주소'**
  String get addressDetail;

  /// No description provided for @addressSize.
  ///
  /// In ko, this message translates to:
  /// **'집 크기 (평)'**
  String get addressSize;

  /// No description provided for @addressSizeHelp.
  ///
  /// In ko, this message translates to:
  /// **'전용면적 기준 · 1평 ≈ 3.3㎡'**
  String get addressSizeHelp;

  /// No description provided for @addressHome.
  ///
  /// In ko, this message translates to:
  /// **'집'**
  String get addressHome;

  /// No description provided for @addressOffice.
  ///
  /// In ko, this message translates to:
  /// **'사무실'**
  String get addressOffice;

  /// No description provided for @addressEmpty.
  ///
  /// In ko, this message translates to:
  /// **'저장된 주소가 없어요'**
  String get addressEmpty;

  /// No description provided for @addressSaved.
  ///
  /// In ko, this message translates to:
  /// **'주소를 저장했어요'**
  String get addressSaved;

  /// No description provided for @pyeong.
  ///
  /// In ko, this message translates to:
  /// **'{n}평'**
  String pyeong(String n);

  /// No description provided for @scheduleTitle.
  ///
  /// In ko, this message translates to:
  /// **'언제 방문할까요?'**
  String get scheduleTitle;

  /// No description provided for @scheduleArrival.
  ///
  /// In ko, this message translates to:
  /// **'도착 시간'**
  String get scheduleArrival;

  /// No description provided for @scheduleFull.
  ///
  /// In ko, this message translates to:
  /// **'마감'**
  String get scheduleFull;

  /// No description provided for @scheduleWindow.
  ///
  /// In ko, this message translates to:
  /// **'{start}–{end} 도착'**
  String scheduleWindow(String start, String end);

  /// No description provided for @scheduleEnds.
  ///
  /// In ko, this message translates to:
  /// **'{duration} 소요 · {time}쯤 끝나요'**
  String scheduleEnds(String duration, String time);

  /// No description provided for @scheduleRange.
  ///
  /// In ko, this message translates to:
  /// **'내일부터 60일 이내로 예약할 수 있어요'**
  String get scheduleRange;

  /// No description provided for @morning.
  ///
  /// In ko, this message translates to:
  /// **'오전'**
  String get morning;

  /// No description provided for @afternoon.
  ///
  /// In ko, this message translates to:
  /// **'오후'**
  String get afternoon;

  /// No description provided for @scheduleQuoteNote.
  ///
  /// In ko, this message translates to:
  /// **'정확한 도착 시간은 상담에서 안내해 드려요'**
  String get scheduleQuoteNote;

  /// No description provided for @goToPayment.
  ///
  /// In ko, this message translates to:
  /// **'결제하러 가기'**
  String get goToPayment;

  /// No description provided for @prepTitle.
  ///
  /// In ko, this message translates to:
  /// **'방문 전에 준비해 주세요'**
  String get prepTitle;

  /// No description provided for @prepBody.
  ///
  /// In ko, this message translates to:
  /// **'준비하지 않으면 일부 서비스가 제한될 수 있어요.'**
  String get prepBody;

  /// No description provided for @prepAsk.
  ///
  /// In ko, this message translates to:
  /// **'준비가 어렵다면 상담으로 미리 알려 주세요'**
  String get prepAsk;

  /// No description provided for @tool_vacuum.
  ///
  /// In ko, this message translates to:
  /// **'청소기'**
  String get tool_vacuum;

  /// No description provided for @tool_trash.
  ///
  /// In ko, this message translates to:
  /// **'쓰레기봉투'**
  String get tool_trash;

  /// No description provided for @tool_mop.
  ///
  /// In ko, this message translates to:
  /// **'막대걸레'**
  String get tool_mop;

  /// No description provided for @tool_cloth.
  ///
  /// In ko, this message translates to:
  /// **'손걸레'**
  String get tool_cloth;

  /// No description provided for @tool_gloves.
  ///
  /// In ko, this message translates to:
  /// **'고무장갑'**
  String get tool_gloves;

  /// No description provided for @tool_sponge.
  ///
  /// In ko, this message translates to:
  /// **'수세미'**
  String get tool_sponge;

  /// No description provided for @tool_spray.
  ///
  /// In ko, this message translates to:
  /// **'다목적세제'**
  String get tool_spray;

  /// No description provided for @checkoutTitle.
  ///
  /// In ko, this message translates to:
  /// **'결제'**
  String get checkoutTitle;

  /// No description provided for @coupon.
  ///
  /// In ko, this message translates to:
  /// **'쿠폰'**
  String get coupon;

  /// No description provided for @couponNone.
  ///
  /// In ko, this message translates to:
  /// **'사용 안 함'**
  String get couponNone;

  /// No description provided for @couponAvailable.
  ///
  /// In ko, this message translates to:
  /// **'사용 가능 {count}장'**
  String couponAvailable(String count);

  /// No description provided for @paymentMethod.
  ///
  /// In ko, this message translates to:
  /// **'결제수단'**
  String get paymentMethod;

  /// No description provided for @addPaymentMethod.
  ///
  /// In ko, this message translates to:
  /// **'결제수단 등록'**
  String get addPaymentMethod;

  /// No description provided for @methodCard.
  ///
  /// In ko, this message translates to:
  /// **'신용·체크카드'**
  String get methodCard;

  /// No description provided for @methodKakao.
  ///
  /// In ko, this message translates to:
  /// **'카카오페이'**
  String get methodKakao;

  /// No description provided for @methodNaver.
  ///
  /// In ko, this message translates to:
  /// **'네이버페이'**
  String get methodNaver;

  /// No description provided for @methodToss.
  ///
  /// In ko, this message translates to:
  /// **'토스페이'**
  String get methodToss;

  /// No description provided for @methodRegistered.
  ///
  /// In ko, this message translates to:
  /// **'등록됨'**
  String get methodRegistered;

  /// No description provided for @methodAdded.
  ///
  /// In ko, this message translates to:
  /// **'결제수단을 등록했어요'**
  String get methodAdded;

  /// No description provided for @listPrice.
  ///
  /// In ko, this message translates to:
  /// **'서비스 금액'**
  String get listPrice;

  /// No description provided for @discount.
  ///
  /// In ko, this message translates to:
  /// **'쿠폰 할인'**
  String get discount;

  /// No description provided for @total.
  ///
  /// In ko, this message translates to:
  /// **'결제 금액'**
  String get total;

  /// No description provided for @vatIncluded.
  ///
  /// In ko, this message translates to:
  /// **'부가세 포함'**
  String get vatIncluded;

  /// No description provided for @payAmount.
  ///
  /// In ko, this message translates to:
  /// **'{amount} 결제하기'**
  String payAmount(String amount);

  /// No description provided for @needMethod.
  ///
  /// In ko, this message translates to:
  /// **'결제수단을 등록해 주세요'**
  String get needMethod;

  /// No description provided for @dfCancelNote.
  ///
  /// In ko, this message translates to:
  /// **'방문 2일 전까지 무료로 취소할 수 있어요. 결제시 이용약관 및 취소 규정에 동의한 것으로 간주합니다.'**
  String get dfCancelNote;

  /// No description provided for @doneTitle.
  ///
  /// In ko, this message translates to:
  /// **'예약이 완료됐어요'**
  String get doneTitle;

  /// No description provided for @doneConfirmedTitle.
  ///
  /// In ko, this message translates to:
  /// **'예약이 확정됐어요'**
  String get doneConfirmedTitle;

  /// No description provided for @doneBody.
  ///
  /// In ko, this message translates to:
  /// **'매니저님이 배정되면 알림으로 알려드릴게요.'**
  String get doneBody;

  /// No description provided for @doneQuoteTitle.
  ///
  /// In ko, this message translates to:
  /// **'상담 요청이 접수됐어요'**
  String get doneQuoteTitle;

  /// No description provided for @doneQuoteBody.
  ///
  /// In ko, this message translates to:
  /// **'상담팀이 확인 후 최종 견적을 보내드려요. 견적은 상담 탭에서 확인할 수 있어요.'**
  String get doneQuoteBody;

  /// No description provided for @goHome.
  ///
  /// In ko, this message translates to:
  /// **'홈으로'**
  String get goHome;

  /// No description provided for @viewBooking.
  ///
  /// In ko, this message translates to:
  /// **'예약 보기'**
  String get viewBooking;

  /// No description provided for @bookingsTitle.
  ///
  /// In ko, this message translates to:
  /// **'예약'**
  String get bookingsTitle;

  /// No description provided for @bookingsUpcoming.
  ///
  /// In ko, this message translates to:
  /// **'다가오는 예약'**
  String get bookingsUpcoming;

  /// No description provided for @bookingsPast.
  ///
  /// In ko, this message translates to:
  /// **'지난 예약'**
  String get bookingsPast;

  /// No description provided for @bookingsEmpty.
  ///
  /// In ko, this message translates to:
  /// **'아직 예약이 없어요'**
  String get bookingsEmpty;

  /// No description provided for @bookingsEmptyBody.
  ///
  /// In ko, this message translates to:
  /// **'첫 예약에 쓸 수 있는 쿠폰이 준비돼 있어요'**
  String get bookingsEmptyBody;

  /// No description provided for @bookNow.
  ///
  /// In ko, this message translates to:
  /// **'청소 예약하기'**
  String get bookNow;

  /// No description provided for @detailTitle.
  ///
  /// In ko, this message translates to:
  /// **'예약 상세'**
  String get detailTitle;

  /// No description provided for @stepRequested.
  ///
  /// In ko, this message translates to:
  /// **'상담 접수'**
  String get stepRequested;

  /// No description provided for @stepConfirmed.
  ///
  /// In ko, this message translates to:
  /// **'예약 확정'**
  String get stepConfirmed;

  /// No description provided for @stepAssigned.
  ///
  /// In ko, this message translates to:
  /// **'청소팀 배정'**
  String get stepAssigned;

  /// No description provided for @stepCompleted.
  ///
  /// In ko, this message translates to:
  /// **'청소 완료'**
  String get stepCompleted;

  /// No description provided for @teamVisiting.
  ///
  /// In ko, this message translates to:
  /// **'{team}이(가) 방문해요'**
  String teamVisiting(String team);

  /// No description provided for @photosSoon.
  ///
  /// In ko, this message translates to:
  /// **'끝나면 전후 사진이 여기에 올라와요'**
  String get photosSoon;

  /// No description provided for @photoThumb.
  ///
  /// In ko, this message translates to:
  /// **'사진 {n}'**
  String photoThumb(String n);

  /// No description provided for @before.
  ///
  /// In ko, this message translates to:
  /// **'청소 전'**
  String get before;

  /// No description provided for @after.
  ///
  /// In ko, this message translates to:
  /// **'청소 후'**
  String get after;

  /// No description provided for @prepCheck.
  ///
  /// In ko, this message translates to:
  /// **'준비물 체크'**
  String get prepCheck;

  /// No description provided for @prepAllSet.
  ///
  /// In ko, this message translates to:
  /// **'모두 준비됐어요'**
  String get prepAllSet;

  /// No description provided for @visitAddress.
  ///
  /// In ko, this message translates to:
  /// **'방문 주소'**
  String get visitAddress;

  /// No description provided for @paid.
  ///
  /// In ko, this message translates to:
  /// **'결제'**
  String get paid;

  /// No description provided for @askTeam.
  ///
  /// In ko, this message translates to:
  /// **'상담팀에 문의하기'**
  String get askTeam;

  /// No description provided for @cancelBooking.
  ///
  /// In ko, this message translates to:
  /// **'예약 취소'**
  String get cancelBooking;

  /// No description provided for @cancelTitle.
  ///
  /// In ko, this message translates to:
  /// **'예약을 취소할까요?'**
  String get cancelTitle;

  /// No description provided for @cancelFree.
  ///
  /// In ko, this message translates to:
  /// **'지금 취소하면 결제 금액 전액이 환불되고 쿠폰도 돌려드려요.'**
  String get cancelFree;

  /// No description provided for @cancelKeep.
  ///
  /// In ko, this message translates to:
  /// **'유지하기'**
  String get cancelKeep;

  /// No description provided for @cancelFeeNow.
  ///
  /// In ko, this message translates to:
  /// **'지금 취소하면 취소 수수료 {fee}이 적용되고 {refund}이 환불돼요.'**
  String cancelFeeNow(String fee, String refund);

  /// No description provided for @cancelFeeAccept.
  ///
  /// In ko, this message translates to:
  /// **'수수료 {fee} 확인하고 취소'**
  String cancelFeeAccept(String fee);

  /// No description provided for @cancelled.
  ///
  /// In ko, this message translates to:
  /// **'예약이 취소됐어요'**
  String get cancelled;

  /// No description provided for @reschedule.
  ///
  /// In ko, this message translates to:
  /// **'일정 변경'**
  String get reschedule;

  /// No description provided for @rescheduled.
  ///
  /// In ko, this message translates to:
  /// **'일정을 변경했어요'**
  String get rescheduled;

  /// No description provided for @rescheduleRequested.
  ///
  /// In ko, this message translates to:
  /// **'일정 변경을 요청했어요. 파트너가 확인하면 알려 드릴게요.'**
  String get rescheduleRequested;

  /// No description provided for @reschedulePending.
  ///
  /// In ko, this message translates to:
  /// **'일정 변경 확인 중'**
  String get reschedulePending;

  /// No description provided for @reschedulePendingTo.
  ///
  /// In ko, this message translates to:
  /// **'{when}(으)로 변경을 요청했어요. 파트너가 확인하면 바뀌어요.'**
  String reschedulePendingTo(String when);

  /// No description provided for @visitNotes.
  ///
  /// In ko, this message translates to:
  /// **'방문 요청사항'**
  String get visitNotes;

  /// No description provided for @notesEntry.
  ///
  /// In ko, this message translates to:
  /// **'출입 방법 (공동현관 비밀번호 등)'**
  String get notesEntry;

  /// No description provided for @notesParking.
  ///
  /// In ko, this message translates to:
  /// **'주차'**
  String get notesParking;

  /// No description provided for @notesOther.
  ///
  /// In ko, this message translates to:
  /// **'기타'**
  String get notesOther;

  /// No description provided for @notesSaved.
  ///
  /// In ko, this message translates to:
  /// **'요청사항을 저장했어요'**
  String get notesSaved;

  /// No description provided for @depositDue.
  ///
  /// In ko, this message translates to:
  /// **'예약금 {amount}을(를) 결제하면 예약이 확정돼요'**
  String depositDue(String amount);

  /// No description provided for @payDeposit.
  ///
  /// In ko, this message translates to:
  /// **'예약금 결제하기'**
  String get payDeposit;

  /// No description provided for @waitingQuote.
  ///
  /// In ko, this message translates to:
  /// **'상담팀이 견적을 준비하고 있어요'**
  String get waitingQuote;

  /// No description provided for @estimate.
  ///
  /// In ko, this message translates to:
  /// **'예상 금액'**
  String get estimate;

  /// No description provided for @finalPrice.
  ///
  /// In ko, this message translates to:
  /// **'최종 견적'**
  String get finalPrice;

  /// No description provided for @deposit.
  ///
  /// In ko, this message translates to:
  /// **'예약금'**
  String get deposit;

  /// No description provided for @balance.
  ///
  /// In ko, this message translates to:
  /// **'잔금'**
  String get balance;

  /// No description provided for @balanceDue.
  ///
  /// In ko, this message translates to:
  /// **'잔금 {amount}을(를) 결제해 주세요'**
  String balanceDue(String amount);

  /// No description provided for @payBalance.
  ///
  /// In ko, this message translates to:
  /// **'잔금 결제하기'**
  String get payBalance;

  /// No description provided for @reviewTitle.
  ///
  /// In ko, this message translates to:
  /// **'청소는 어떠셨나요?'**
  String get reviewTitle;

  /// No description provided for @reviewHint.
  ///
  /// In ko, this message translates to:
  /// **'좋았던 점이나 아쉬운 점을 알려 주세요'**
  String get reviewHint;

  /// No description provided for @ratingStars.
  ///
  /// In ko, this message translates to:
  /// **'{n}점'**
  String ratingStars(String n);

  /// No description provided for @reviewSubmit.
  ///
  /// In ko, this message translates to:
  /// **'후기 남기기'**
  String get reviewSubmit;

  /// No description provided for @reviewThanks.
  ///
  /// In ko, this message translates to:
  /// **'소중한 후기 고마워요'**
  String get reviewThanks;

  /// No description provided for @bookAgain.
  ///
  /// In ko, this message translates to:
  /// **'같은 조건으로 다시 예약'**
  String get bookAgain;

  /// No description provided for @chatTitle.
  ///
  /// In ko, this message translates to:
  /// **'상담'**
  String get chatTitle;

  /// No description provided for @chatTeam.
  ///
  /// In ko, this message translates to:
  /// **'상담팀'**
  String get chatTeam;

  /// No description provided for @chatHours.
  ///
  /// In ko, this message translates to:
  /// **'평일 09:00~18:00'**
  String get chatHours;

  /// No description provided for @chatEmpty.
  ///
  /// In ko, this message translates to:
  /// **'궁금한 점이 있으면 언제든 물어보세요'**
  String get chatEmpty;

  /// No description provided for @chatAiNotice.
  ///
  /// In ko, this message translates to:
  /// **'AI 상담이 답변하면 입력한 대화 내용이 미국의 Anthropic, PBC로 전송돼요.'**
  String get chatAiNotice;

  /// No description provided for @chatNew.
  ///
  /// In ko, this message translates to:
  /// **'새 상담'**
  String get chatNew;

  /// No description provided for @chatTopicTitle.
  ///
  /// In ko, this message translates to:
  /// **'무엇이 궁금하세요?'**
  String get chatTopicTitle;

  /// No description provided for @topicOther.
  ///
  /// In ko, this message translates to:
  /// **'기타 문의'**
  String get topicOther;

  /// No description provided for @chatHint.
  ///
  /// In ko, this message translates to:
  /// **'메시지를 입력하세요'**
  String get chatHint;

  /// No description provided for @chatSend.
  ///
  /// In ko, this message translates to:
  /// **'보내기'**
  String get chatSend;

  /// No description provided for @chatPhoto.
  ///
  /// In ko, this message translates to:
  /// **'사진 보내기'**
  String get chatPhoto;

  /// No description provided for @chatTyping.
  ///
  /// In ko, this message translates to:
  /// **'상담팀이 입력 중'**
  String get chatTyping;

  /// No description provided for @quick_confirm.
  ///
  /// In ko, this message translates to:
  /// **'예약 확정할게요'**
  String get quick_confirm;

  /// No description provided for @quick_price.
  ///
  /// In ko, this message translates to:
  /// **'가격이 궁금해요'**
  String get quick_price;

  /// No description provided for @quick_date.
  ///
  /// In ko, this message translates to:
  /// **'날짜를 바꾸고 싶어요'**
  String get quick_date;

  /// No description provided for @quick_parking.
  ///
  /// In ko, this message translates to:
  /// **'주차가 가능한가요?'**
  String get quick_parking;

  /// No description provided for @quick_hello.
  ///
  /// In ko, this message translates to:
  /// **'안녕하세요'**
  String get quick_hello;

  /// No description provided for @quick_duration.
  ///
  /// In ko, this message translates to:
  /// **'얼마나 걸리나요?'**
  String get quick_duration;

  /// No description provided for @quoteArrived.
  ///
  /// In ko, this message translates to:
  /// **'최종 견적이 도착했어요'**
  String get quoteArrived;

  /// No description provided for @quoteDepositNow.
  ///
  /// In ko, this message translates to:
  /// **'지금 예약금 10%'**
  String get quoteDepositNow;

  /// No description provided for @quoteBalanceLater.
  ///
  /// In ko, this message translates to:
  /// **'청소 후 잔금'**
  String get quoteBalanceLater;

  /// No description provided for @quotePay.
  ///
  /// In ko, this message translates to:
  /// **'예약금 결제하고 확정하기'**
  String get quotePay;

  /// No description provided for @quotePaid.
  ///
  /// In ko, this message translates to:
  /// **'결제 완료'**
  String get quotePaid;

  /// No description provided for @requestCard.
  ///
  /// In ko, this message translates to:
  /// **'견적 요청'**
  String get requestCard;

  /// No description provided for @sys_consultation_received.
  ///
  /// In ko, this message translates to:
  /// **'상담이 접수됐어요'**
  String get sys_consultation_received;

  /// No description provided for @sys_deposit_paid.
  ///
  /// In ko, this message translates to:
  /// **'예약금 {amount}이 결제됐어요. 예약이 확정됐어요.'**
  String sys_deposit_paid(String amount);

  /// No description provided for @sys_booking_cancelled.
  ///
  /// In ko, this message translates to:
  /// **'예약이 취소됐어요'**
  String get sys_booking_cancelled;

  /// No description provided for @sys_status_changed.
  ///
  /// In ko, this message translates to:
  /// **'예약 상태가 \'{status}\'(으)로 바뀌었어요'**
  String sys_status_changed(String status);

  /// No description provided for @sys_job_completed.
  ///
  /// In ko, this message translates to:
  /// **'청소가 끝났어요. 전후 사진을 확인해 보세요.'**
  String get sys_job_completed;

  /// No description provided for @sys_rescheduled.
  ///
  /// In ko, this message translates to:
  /// **'일정이 {date}(으)로 변경됐어요'**
  String sys_rescheduled(String date);

  /// No description provided for @sys_reschedule_declined.
  ///
  /// In ko, this message translates to:
  /// **'파트너가 변경된 일정에 방문이 어려워요. 상담팀이 다시 조율할게요.'**
  String get sys_reschedule_declined;

  /// No description provided for @moreTitle.
  ///
  /// In ko, this message translates to:
  /// **'더보기'**
  String get moreTitle;

  /// No description provided for @moreScope.
  ///
  /// In ko, this message translates to:
  /// **'서비스 범위'**
  String get moreScope;

  /// No description provided for @morePayments.
  ///
  /// In ko, this message translates to:
  /// **'결제수단 관리'**
  String get morePayments;

  /// No description provided for @moreCoupons.
  ///
  /// In ko, this message translates to:
  /// **'쿠폰'**
  String get moreCoupons;

  /// No description provided for @morePoints.
  ///
  /// In ko, this message translates to:
  /// **'포인트'**
  String get morePoints;

  /// No description provided for @moreAccount.
  ///
  /// In ko, this message translates to:
  /// **'계정정보'**
  String get moreAccount;

  /// No description provided for @moreAddresses.
  ///
  /// In ko, this message translates to:
  /// **'주소 관리'**
  String get moreAddresses;

  /// No description provided for @moreNotices.
  ///
  /// In ko, this message translates to:
  /// **'공지사항'**
  String get moreNotices;

  /// No description provided for @moreTips.
  ///
  /// In ko, this message translates to:
  /// **'청소 팁'**
  String get moreTips;

  /// No description provided for @moreFaq.
  ///
  /// In ko, this message translates to:
  /// **'자주 묻는 질문'**
  String get moreFaq;

  /// No description provided for @morePartner.
  ///
  /// In ko, this message translates to:
  /// **'제휴 문의'**
  String get morePartner;

  /// No description provided for @brandTagline.
  ///
  /// In ko, this message translates to:
  /// **'집안일, 다 해드려요'**
  String get brandTagline;

  /// No description provided for @moreLanguage.
  ///
  /// In ko, this message translates to:
  /// **'언어'**
  String get moreLanguage;

  /// No description provided for @langSystem.
  ///
  /// In ko, this message translates to:
  /// **'기기 설정 따르기'**
  String get langSystem;

  /// No description provided for @moreVersion.
  ///
  /// In ko, this message translates to:
  /// **'버전 {v}'**
  String moreVersion(String v);

  /// No description provided for @morePrivacy.
  ///
  /// In ko, this message translates to:
  /// **'개인정보 처리방침'**
  String get morePrivacy;

  /// No description provided for @moreTerms.
  ///
  /// In ko, this message translates to:
  /// **'이용약관'**
  String get moreTerms;

  /// No description provided for @moreLicenses.
  ///
  /// In ko, this message translates to:
  /// **'오픈소스 라이선스'**
  String get moreLicenses;

  /// No description provided for @logout.
  ///
  /// In ko, this message translates to:
  /// **'로그아웃'**
  String get logout;

  /// No description provided for @deleteAccount.
  ///
  /// In ko, this message translates to:
  /// **'회원 탈퇴'**
  String get deleteAccount;

  /// No description provided for @deleteAccountBody.
  ///
  /// In ko, this message translates to:
  /// **'개인정보가 삭제되고 되돌릴 수 없어요. 진행 중인 예약은 먼저 취소해 주세요.'**
  String get deleteAccountBody;

  /// No description provided for @couponsEmpty.
  ///
  /// In ko, this message translates to:
  /// **'보유한 쿠폰이 없어요'**
  String get couponsEmpty;

  /// No description provided for @couponUntil.
  ///
  /// In ko, this message translates to:
  /// **'{date}까지'**
  String couponUntil(String date);

  /// No description provided for @couponUsed.
  ///
  /// In ko, this message translates to:
  /// **'사용 완료'**
  String get couponUsed;

  /// No description provided for @couponExpired.
  ///
  /// In ko, this message translates to:
  /// **'기간 만료'**
  String get couponExpired;

  /// No description provided for @couponAnyService.
  ///
  /// In ko, this message translates to:
  /// **'모든 서비스'**
  String get couponAnyService;

  /// No description provided for @coupon_welcome_studio.
  ///
  /// In ko, this message translates to:
  /// **'가입 축하 원룸 쿠폰'**
  String get coupon_welcome_studio;

  /// No description provided for @coupon_welcome_any.
  ///
  /// In ko, this message translates to:
  /// **'가입 축하 쿠폰'**
  String get coupon_welcome_any;

  /// No description provided for @pointsBalance.
  ///
  /// In ko, this message translates to:
  /// **'보유 포인트'**
  String get pointsBalance;

  /// No description provided for @pointsEmpty.
  ///
  /// In ko, this message translates to:
  /// **'포인트 내역이 없어요'**
  String get pointsEmpty;

  /// No description provided for @accountName.
  ///
  /// In ko, this message translates to:
  /// **'이름'**
  String get accountName;

  /// No description provided for @accountPhone.
  ///
  /// In ko, this message translates to:
  /// **'휴대폰 번호'**
  String get accountPhone;

  /// No description provided for @accountEmail.
  ///
  /// In ko, this message translates to:
  /// **'이메일'**
  String get accountEmail;

  /// No description provided for @accountLogin.
  ///
  /// In ko, this message translates to:
  /// **'로그인 방식'**
  String get accountLogin;

  /// No description provided for @accountLoginPhone.
  ///
  /// In ko, this message translates to:
  /// **'휴대폰 인증'**
  String get accountLoginPhone;

  /// No description provided for @methodsEmpty.
  ///
  /// In ko, this message translates to:
  /// **'등록된 결제수단이 없어요'**
  String get methodsEmpty;

  /// No description provided for @noContent.
  ///
  /// In ko, this message translates to:
  /// **'아직 등록된 내용이 없어요'**
  String get noContent;

  /// No description provided for @quoteTypeTitle.
  ///
  /// In ko, this message translates to:
  /// **'어떤 청소가 필요하세요?'**
  String get quoteTypeTitle;

  /// No description provided for @type_standard.
  ///
  /// In ko, this message translates to:
  /// **'퇴거 청소'**
  String get type_standard;

  /// No description provided for @type_same_day_move.
  ///
  /// In ko, this message translates to:
  /// **'이사 당일 청소'**
  String get type_same_day_move;

  /// No description provided for @type_some_luggage_left.
  ///
  /// In ko, this message translates to:
  /// **'짐 일부 남음'**
  String get type_some_luggage_left;

  /// No description provided for @type_normal_move_in.
  ///
  /// In ko, this message translates to:
  /// **'일반 입주'**
  String get type_normal_move_in;

  /// No description provided for @type_after_interior.
  ///
  /// In ko, this message translates to:
  /// **'인테리어 후'**
  String get type_after_interior;

  /// No description provided for @type_lived_in_deep_clean.
  ///
  /// In ko, this message translates to:
  /// **'거주 중 대청소'**
  String get type_lived_in_deep_clean;

  /// No description provided for @luggageTitle.
  ///
  /// In ko, this message translates to:
  /// **'짐은 어떤 상태인가요?'**
  String get luggageTitle;

  /// No description provided for @luggage_empty.
  ///
  /// In ko, this message translates to:
  /// **'짐 없음'**
  String get luggage_empty;

  /// No description provided for @luggage_partly_unpacked.
  ///
  /// In ko, this message translates to:
  /// **'일부 정리 중'**
  String get luggage_partly_unpacked;

  /// No description provided for @luggage_fully_lived_in.
  ///
  /// In ko, this message translates to:
  /// **'생활 중'**
  String get luggage_fully_lived_in;

  /// No description provided for @luggage_unknown.
  ///
  /// In ko, this message translates to:
  /// **'잘 모르겠어요'**
  String get luggage_unknown;

  /// No description provided for @quoteBasicTitle.
  ///
  /// In ko, this message translates to:
  /// **'집 구조를 알려주세요'**
  String get quoteBasicTitle;

  /// No description provided for @buildingType.
  ///
  /// In ko, this message translates to:
  /// **'건물 유형'**
  String get buildingType;

  /// No description provided for @building_apartment.
  ///
  /// In ko, this message translates to:
  /// **'아파트'**
  String get building_apartment;

  /// No description provided for @building_villa.
  ///
  /// In ko, this message translates to:
  /// **'빌라'**
  String get building_villa;

  /// No description provided for @building_officetel.
  ///
  /// In ko, this message translates to:
  /// **'오피스텔'**
  String get building_officetel;

  /// No description provided for @building_house.
  ///
  /// In ko, this message translates to:
  /// **'단독주택'**
  String get building_house;

  /// No description provided for @building_other.
  ///
  /// In ko, this message translates to:
  /// **'기타'**
  String get building_other;

  /// No description provided for @layoutTitle.
  ///
  /// In ko, this message translates to:
  /// **'구조'**
  String get layoutTitle;

  /// No description provided for @layout_studio.
  ///
  /// In ko, this message translates to:
  /// **'원룸'**
  String get layout_studio;

  /// No description provided for @layout_one_and_half.
  ///
  /// In ko, this message translates to:
  /// **'1.5룸'**
  String get layout_one_and_half;

  /// No description provided for @layout_two_rooms.
  ///
  /// In ko, this message translates to:
  /// **'방 2개'**
  String get layout_two_rooms;

  /// No description provided for @layout_three_rooms.
  ///
  /// In ko, this message translates to:
  /// **'방 3개'**
  String get layout_three_rooms;

  /// No description provided for @layout_four_plus.
  ///
  /// In ko, this message translates to:
  /// **'방 4개 이상'**
  String get layout_four_plus;

  /// No description provided for @duplexTitle.
  ///
  /// In ko, this message translates to:
  /// **'복층인가요?'**
  String get duplexTitle;

  /// No description provided for @quoteSpaceTitle.
  ///
  /// In ko, this message translates to:
  /// **'공간을 알려주세요'**
  String get quoteSpaceTitle;

  /// No description provided for @bathroomsLabel.
  ///
  /// In ko, this message translates to:
  /// **'화장실'**
  String get bathroomsLabel;

  /// No description provided for @balconiesLabel.
  ///
  /// In ko, this message translates to:
  /// **'발코니 · 다용도실'**
  String get balconiesLabel;

  /// No description provided for @elevatorTitle.
  ///
  /// In ko, this message translates to:
  /// **'엘리베이터가 있나요?'**
  String get elevatorTitle;

  /// No description provided for @floor3Label.
  ///
  /// In ko, this message translates to:
  /// **'3층 이상이에요'**
  String get floor3Label;

  /// No description provided for @quoteEstimateTitle.
  ///
  /// In ko, this message translates to:
  /// **'예상 견적이에요'**
  String get quoteEstimateTitle;

  /// No description provided for @quoteEstimateBody.
  ///
  /// In ko, this message translates to:
  /// **'상담에서 사진과 상황을 확인한 뒤 최종 금액이 정해져요'**
  String get quoteEstimateBody;

  /// No description provided for @quoteG1.
  ///
  /// In ko, this message translates to:
  /// **'최종 금액은 상담에서 확정해요'**
  String get quoteG1;

  /// No description provided for @quoteG2.
  ///
  /// In ko, this message translates to:
  /// **'예약금 10%로 확정, 잔금은 청소 후'**
  String get quoteG2;

  /// No description provided for @quoteG3.
  ///
  /// In ko, this message translates to:
  /// **'확정 전에는 언제든 무료 취소'**
  String get quoteG3;

  /// No description provided for @quoteConfirmTitle.
  ///
  /// In ko, this message translates to:
  /// **'요청 내용을 확인해 주세요'**
  String get quoteConfirmTitle;

  /// No description provided for @quoteRequest.
  ///
  /// In ko, this message translates to:
  /// **'상담 요청하기'**
  String get quoteRequest;

  /// No description provided for @quoteNoPayNow.
  ///
  /// In ko, this message translates to:
  /// **'지금은 결제하지 않아요'**
  String get quoteNoPayNow;

  /// No description provided for @summaryType.
  ///
  /// In ko, this message translates to:
  /// **'청소 종류'**
  String get summaryType;

  /// No description provided for @summaryHome.
  ///
  /// In ko, this message translates to:
  /// **'집 정보'**
  String get summaryHome;

  /// No description provided for @summaryDate.
  ///
  /// In ko, this message translates to:
  /// **'방문 일정'**
  String get summaryDate;

  /// No description provided for @cpTitle.
  ///
  /// In ko, this message translates to:
  /// **'취소·변경 정책'**
  String get cpTitle;

  /// No description provided for @cpWhen.
  ///
  /// In ko, this message translates to:
  /// **'방문 {days}일 이상 전'**
  String cpWhen(String days);

  /// No description provided for @cpWhenSameDay.
  ///
  /// In ko, this message translates to:
  /// **'방문 당일'**
  String get cpWhenSameDay;

  /// No description provided for @cpFree.
  ///
  /// In ko, this message translates to:
  /// **'전액 환불'**
  String get cpFree;

  /// No description provided for @cpFee.
  ///
  /// In ko, this message translates to:
  /// **'수수료 {percent}% ({fee}), 환불 {refund}'**
  String cpFee(String percent, String fee, String refund);

  /// No description provided for @cpClosed.
  ///
  /// In ko, this message translates to:
  /// **'앱에서 취소 불가 (상담팀 확인)'**
  String get cpClosed;

  /// No description provided for @hhTitle.
  ///
  /// In ko, this message translates to:
  /// **'가구 정보'**
  String get hhTitle;

  /// No description provided for @hhAddPet.
  ///
  /// In ko, this message translates to:
  /// **'반려동물 추가'**
  String get hhAddPet;

  /// No description provided for @hhPetCount.
  ///
  /// In ko, this message translates to:
  /// **'마리 수'**
  String get hhPetCount;

  /// No description provided for @hhFloorLabel.
  ///
  /// In ko, this message translates to:
  /// **'층 (지하는 음수)'**
  String get hhFloorLabel;

  /// No description provided for @hhElevator.
  ///
  /// In ko, this message translates to:
  /// **'엘리베이터 있음'**
  String get hhElevator;

  /// No description provided for @hhNotes.
  ///
  /// In ko, this message translates to:
  /// **'메모'**
  String get hhNotes;

  /// No description provided for @hhHint.
  ///
  /// In ko, this message translates to:
  /// **'주소에 저장되고, 예약마다 바꿀 수 있어요.'**
  String get hhHint;

  /// No description provided for @bkStepConsult.
  ///
  /// In ko, this message translates to:
  /// **'상담요청'**
  String get bkStepConsult;

  /// No description provided for @bkStepConfirmed.
  ///
  /// In ko, this message translates to:
  /// **'예약확정'**
  String get bkStepConfirmed;

  /// No description provided for @bkStepMatched.
  ///
  /// In ko, this message translates to:
  /// **'매칭 완료'**
  String get bkStepMatched;

  /// No description provided for @bkStepCompleted.
  ///
  /// In ko, this message translates to:
  /// **'서비스 완료'**
  String get bkStepCompleted;

  /// No description provided for @bkViewWeek.
  ///
  /// In ko, this message translates to:
  /// **'주간 보기'**
  String get bkViewWeek;

  /// No description provided for @bkViewMonth.
  ///
  /// In ko, this message translates to:
  /// **'월간 보기'**
  String get bkViewMonth;

  /// No description provided for @chatHoursTitle.
  ///
  /// In ko, this message translates to:
  /// **'상담 가능 시간'**
  String get chatHoursTitle;

  /// No description provided for @chatReplyFast.
  ///
  /// In ko, this message translates to:
  /// **'보통 10분 안에 답변해요'**
  String get chatReplyFast;

  /// No description provided for @quoteVisit.
  ///
  /// In ko, this message translates to:
  /// **'방문 일정'**
  String get quoteVisit;

  /// No description provided for @quoteKind.
  ///
  /// In ko, this message translates to:
  /// **'유형'**
  String get quoteKind;

  /// No description provided for @quotePayAmount.
  ///
  /// In ko, this message translates to:
  /// **'예약금 결제 {amount}'**
  String quotePayAmount(String amount);

  /// No description provided for @quoteSuperseded.
  ///
  /// In ko, this message translates to:
  /// **'새 견적으로 바뀌었어요'**
  String get quoteSuperseded;

  /// No description provided for @quick_quote.
  ///
  /// In ko, this message translates to:
  /// **'견적이 궁금해요'**
  String get quick_quote;

  /// No description provided for @cQuoteOverride.
  ///
  /// In ko, this message translates to:
  /// **'예상 금액과 크게 다른 견적 보내기'**
  String get cQuoteOverride;

  /// No description provided for @cQuoteOverrideBody.
  ///
  /// In ko, this message translates to:
  /// **'견적 {price} · 예상 금액 {estimate} · {ratio}배. 그래도 보낼까요?'**
  String cQuoteOverrideBody(String price, String estimate, String ratio);

  /// No description provided for @cQuoteNeedsAdmin.
  ///
  /// In ko, this message translates to:
  /// **'예상 금액과 차이가 커서 관리자 승인이 필요해요'**
  String get cQuoteNeedsAdmin;

  /// No description provided for @quick_reschedule.
  ///
  /// In ko, this message translates to:
  /// **'일정 변경할래요'**
  String get quick_reschedule;

  /// No description provided for @chatThreadConsult.
  ///
  /// In ko, this message translates to:
  /// **'{service} 상담'**
  String chatThreadConsult(String service);

  /// No description provided for @chatThreadAsk.
  ///
  /// In ko, this message translates to:
  /// **'{service} 문의'**
  String chatThreadAsk(String service);

  /// No description provided for @chatYesterday.
  ///
  /// In ko, this message translates to:
  /// **'어제'**
  String get chatYesterday;

  /// No description provided for @chatDayReceived.
  ///
  /// In ko, this message translates to:
  /// **'상담이 접수됐어요'**
  String get chatDayReceived;

  /// No description provided for @chatRequestTitle.
  ///
  /// In ko, this message translates to:
  /// **'{service} 예약 요청'**
  String chatRequestTitle(String service);

  /// No description provided for @quoteConfirmedTitle.
  ///
  /// In ko, this message translates to:
  /// **'확정 견적'**
  String get quoteConfirmedTitle;

  /// No description provided for @quoteDepositLine.
  ///
  /// In ko, this message translates to:
  /// **'예약금 {pct}% · {amount}을 결제하면 예약이 확정돼요.'**
  String quoteDepositLine(String pct, String amount);

  /// No description provided for @quotePayDeposit.
  ///
  /// In ko, this message translates to:
  /// **'예약금 결제하기'**
  String get quotePayDeposit;

  /// No description provided for @dfScopeDusting.
  ///
  /// In ko, this message translates to:
  /// **'가구 위 먼지 제거'**
  String get dfScopeDusting;

  /// No description provided for @dfScopeVacuum.
  ///
  /// In ko, this message translates to:
  /// **'청소기 및 막대걸레로 바닥 청소'**
  String get dfScopeVacuum;

  /// No description provided for @dfScopeDishes.
  ///
  /// In ko, this message translates to:
  /// **'식기 설거지 및 싱크볼 세척'**
  String get dfScopeDishes;

  /// No description provided for @dfScopeBathroom.
  ///
  /// In ko, this message translates to:
  /// **'수전, 세면대, 변기 내/외부 청소'**
  String get dfScopeBathroom;

  /// No description provided for @dfScopeTrash.
  ///
  /// In ko, this message translates to:
  /// **'분리수거 및 쓰레기 배출'**
  String get dfScopeTrash;

  /// No description provided for @dfScopeBedding.
  ///
  /// In ko, this message translates to:
  /// **'침구 정리정돈'**
  String get dfScopeBedding;

  /// No description provided for @dfScopeTidy.
  ///
  /// In ko, this message translates to:
  /// **'물건 제자리 정리정돈'**
  String get dfScopeTidy;

  /// No description provided for @dfScopeStove.
  ///
  /// In ko, this message translates to:
  /// **'가스레인지·상판 닦기'**
  String get dfScopeStove;

  /// No description provided for @dfScopeFridge.
  ///
  /// In ko, this message translates to:
  /// **'냉장고 외부 닦기'**
  String get dfScopeFridge;

  /// No description provided for @dfScopeTiles.
  ///
  /// In ko, this message translates to:
  /// **'욕실 바닥·벽 타일 청소'**
  String get dfScopeTiles;

  /// No description provided for @dfScopeMold.
  ///
  /// In ko, this message translates to:
  /// **'곰팡이·물때 제거'**
  String get dfScopeMold;

  /// No description provided for @dfScopeHood.
  ///
  /// In ko, this message translates to:
  /// **'후드·가스레인지 기름때 제거'**
  String get dfScopeHood;

  /// No description provided for @dfScopeCabinets.
  ///
  /// In ko, this message translates to:
  /// **'붙박이장·수납장 내부 청소'**
  String get dfScopeCabinets;

  /// No description provided for @dfScopeWindows.
  ///
  /// In ko, this message translates to:
  /// **'창틀·샷시 먼지 제거'**
  String get dfScopeWindows;

  /// No description provided for @dfScopeShoes.
  ///
  /// In ko, this message translates to:
  /// **'신발장 내부 청소'**
  String get dfScopeShoes;

  /// No description provided for @dfScopeEntrance.
  ///
  /// In ko, this message translates to:
  /// **'현관 바닥 청소'**
  String get dfScopeEntrance;

  /// No description provided for @dfScopePest.
  ///
  /// In ko, this message translates to:
  /// **'해충 방역 약제 살포'**
  String get dfScopePest;

  /// No description provided for @dfScopeMite.
  ///
  /// In ko, this message translates to:
  /// **'진드기·빈대 퇴치'**
  String get dfScopeMite;

  /// No description provided for @dfScopeSanitize.
  ///
  /// In ko, this message translates to:
  /// **'살균·바이러스 소독'**
  String get dfScopeSanitize;

  /// No description provided for @dfScopeSickHouse.
  ///
  /// In ko, this message translates to:
  /// **'새집증후군 제거 작업'**
  String get dfScopeSickHouse;

  /// No description provided for @dfScopeWholeHomeGroup.
  ///
  /// In ko, this message translates to:
  /// **'집 전체 청소'**
  String get dfScopeWholeHomeGroup;

  /// No description provided for @dfScopeWindowGroup.
  ///
  /// In ko, this message translates to:
  /// **'창문 청소'**
  String get dfScopeWindowGroup;

  /// No description provided for @dfScopeDisinfGroup.
  ///
  /// In ko, this message translates to:
  /// **'방역·소독'**
  String get dfScopeDisinfGroup;

  /// No description provided for @dfBasicService.
  ///
  /// In ko, this message translates to:
  /// **'기본 서비스'**
  String get dfBasicService;

  /// No description provided for @dfNotProvided.
  ///
  /// In ko, this message translates to:
  /// **'제공하지 않는 서비스'**
  String get dfNotProvided;

  /// No description provided for @dfNp1.
  ///
  /// In ko, this message translates to:
  /// **'세탁 및 빨래 정리'**
  String get dfNp1;

  /// No description provided for @dfNp2.
  ///
  /// In ko, this message translates to:
  /// **'손이 닿지 않는 곳'**
  String get dfNp2;

  /// No description provided for @dfNp3.
  ///
  /// In ko, this message translates to:
  /// **'특수 청소'**
  String get dfNp3;

  /// No description provided for @dfNp4.
  ///
  /// In ko, this message translates to:
  /// **'청소 외의 가사 업무'**
  String get dfNp4;

  /// No description provided for @dfRoom.
  ///
  /// In ko, this message translates to:
  /// **'방'**
  String get dfRoom;

  /// No description provided for @dfKitchen.
  ///
  /// In ko, this message translates to:
  /// **'주방'**
  String get dfKitchen;

  /// No description provided for @dfBath.
  ///
  /// In ko, this message translates to:
  /// **'화장실'**
  String get dfBath;

  /// No description provided for @dfEntrance.
  ///
  /// In ko, this message translates to:
  /// **'현관'**
  String get dfEntrance;

  /// No description provided for @dfEntranceTrash.
  ///
  /// In ko, this message translates to:
  /// **'현관/쓰레기'**
  String get dfEntranceTrash;

  /// No description provided for @dfScopeMove.
  ///
  /// In ko, this message translates to:
  /// **'이사/입주 청소'**
  String get dfScopeMove;

  /// No description provided for @dfScopeBathKitchen.
  ///
  /// In ko, this message translates to:
  /// **'화장실·주방'**
  String get dfScopeBathKitchen;

  /// No description provided for @dfDuration.
  ///
  /// In ko, this message translates to:
  /// **'소요 시간'**
  String get dfDuration;

  /// No description provided for @dfPriceVat.
  ///
  /// In ko, this message translates to:
  /// **'금액 (VAT 포함)'**
  String get dfPriceVat;

  /// No description provided for @dfDetails.
  ///
  /// In ko, this message translates to:
  /// **'자세히'**
  String get dfDetails;

  /// No description provided for @dfStudioNote.
  ///
  /// In ko, this message translates to:
  /// **'※ {max}평을 넘는 집은 원룸 청소를 예약할 수 없어요. 상담으로 맞는 서비스를 안내해 드려요.'**
  String dfStudioNote(String max);

  /// No description provided for @dfBookNow.
  ///
  /// In ko, this message translates to:
  /// **'예약하기'**
  String get dfBookNow;

  /// No description provided for @dfMustCheck.
  ///
  /// In ko, this message translates to:
  /// **'꼭 확인해 주세요'**
  String get dfMustCheck;

  /// No description provided for @dfAddressTitle.
  ///
  /// In ko, this message translates to:
  /// **'예약할 주소를 선택해 주세요.'**
  String get dfAddressTitle;

  /// No description provided for @dfEdit.
  ///
  /// In ko, this message translates to:
  /// **'수정'**
  String get dfEdit;

  /// No description provided for @dfStudioToast.
  ///
  /// In ko, this message translates to:
  /// **'{service}는 {max}평 이하만 가능해요.'**
  String dfStudioToast(String service, String max);

  /// No description provided for @dfOverPyeong.
  ///
  /// In ko, this message translates to:
  /// **'{max}평 이하만 예약할 수 있어요'**
  String dfOverPyeong(String max);

  /// No description provided for @dfDateTitle.
  ///
  /// In ko, this message translates to:
  /// **'날짜/시간을 선택해 주세요.'**
  String get dfDateTitle;

  /// No description provided for @dfManagerIntro.
  ///
  /// In ko, this message translates to:
  /// **'교육받은 매니저님이 방문합니다.'**
  String get dfManagerIntro;

  /// No description provided for @dfTrainingLink.
  ///
  /// In ko, this message translates to:
  /// **'어떤 교육을 받나요?'**
  String get dfTrainingLink;

  /// No description provided for @dfServiceTime.
  ///
  /// In ko, this message translates to:
  /// **'서비스 시간'**
  String get dfServiceTime;

  /// No description provided for @dfChange.
  ///
  /// In ko, this message translates to:
  /// **'변경'**
  String get dfChange;

  /// No description provided for @dfVisitDay.
  ///
  /// In ko, this message translates to:
  /// **'방문 일'**
  String get dfVisitDay;

  /// No description provided for @dfVisitTime.
  ///
  /// In ko, this message translates to:
  /// **'방문 시간'**
  String get dfVisitTime;

  /// No description provided for @dfConsultNote.
  ///
  /// In ko, this message translates to:
  /// **'상담으로 안내해 드릴게요.'**
  String get dfConsultNote;

  /// No description provided for @dfSelect.
  ///
  /// In ko, this message translates to:
  /// **'선택'**
  String get dfSelect;

  /// No description provided for @dfSlotClosed.
  ///
  /// In ko, this message translates to:
  /// **'마감'**
  String get dfSlotClosed;

  /// No description provided for @dfSelectDone.
  ///
  /// In ko, this message translates to:
  /// **'선택 완료'**
  String get dfSelectDone;

  /// No description provided for @dfDateNote.
  ///
  /// In ko, this message translates to:
  /// **'날짜와 시간에 따라 금액이 추가될 수 있어요.'**
  String get dfDateNote;

  /// No description provided for @dfAmVisit.
  ///
  /// In ko, this message translates to:
  /// **'오전 방문'**
  String get dfAmVisit;

  /// No description provided for @dfPmVisit.
  ///
  /// In ko, this message translates to:
  /// **'오후 방문'**
  String get dfPmVisit;

  /// No description provided for @dfArrive.
  ///
  /// In ko, this message translates to:
  /// **'{range} 도착'**
  String dfArrive(String range);

  /// No description provided for @dfPrepHeader.
  ///
  /// In ko, this message translates to:
  /// **'{name}님\n서비스 전 꼭 준비해 주세요!'**
  String dfPrepHeader(String name);

  /// No description provided for @dfPrepTools.
  ///
  /// In ko, this message translates to:
  /// **'준비할 청소도구'**
  String get dfPrepTools;

  /// No description provided for @dfNoTools.
  ///
  /// In ko, this message translates to:
  /// **'도구가 없으신가요?'**
  String get dfNoTools;

  /// No description provided for @dfNoToolsBody.
  ///
  /// In ko, this message translates to:
  /// **'상담팀에 준비물을 물어보세요'**
  String get dfNoToolsBody;

  /// No description provided for @dfPayTitle.
  ///
  /// In ko, this message translates to:
  /// **'할인 및 결제 수단을 선택해 주세요.'**
  String get dfPayTitle;

  /// No description provided for @dfPoints.
  ///
  /// In ko, this message translates to:
  /// **'포인트'**
  String get dfPoints;

  /// No description provided for @dfPointsFirst.
  ///
  /// In ko, this message translates to:
  /// **'포인트 우선 사용'**
  String get dfPointsFirst;

  /// No description provided for @dfPointsOff.
  ///
  /// In ko, this message translates to:
  /// **'미적용'**
  String get dfPointsOff;

  /// No description provided for @dfPointsNone.
  ///
  /// In ko, this message translates to:
  /// **'사용 가능한 포인트가 없어요'**
  String get dfPointsNone;

  /// No description provided for @dfPayMethod.
  ///
  /// In ko, this message translates to:
  /// **'결제수단'**
  String get dfPayMethod;

  /// No description provided for @dfBaseAmount.
  ///
  /// In ko, this message translates to:
  /// **'기본금액 ({duration})'**
  String dfBaseAmount(String duration);

  /// No description provided for @dfCouponDiscount.
  ///
  /// In ko, this message translates to:
  /// **'쿠폰 할인'**
  String get dfCouponDiscount;

  /// No description provided for @dfDue.
  ///
  /// In ko, this message translates to:
  /// **'결제 예정 금액'**
  String get dfDue;

  /// No description provided for @dfPgNotice.
  ///
  /// In ko, this message translates to:
  /// **'결제는 전자결제대행사(PG)를 통해 처리돼요.'**
  String get dfPgNotice;

  /// No description provided for @dfRefundPolicy.
  ///
  /// In ko, this message translates to:
  /// **'취소·환불 규정'**
  String get dfRefundPolicy;

  /// No description provided for @dfSummaryService.
  ///
  /// In ko, this message translates to:
  /// **'서비스'**
  String get dfSummaryService;

  /// No description provided for @dfSummaryWhen.
  ///
  /// In ko, this message translates to:
  /// **'방문 일시'**
  String get dfSummaryWhen;

  /// No description provided for @dfSummaryAddress.
  ///
  /// In ko, this message translates to:
  /// **'주소'**
  String get dfSummaryAddress;

  /// No description provided for @dfSummaryPaid.
  ///
  /// In ko, this message translates to:
  /// **'결제 금액'**
  String get dfSummaryPaid;

  /// No description provided for @luggage_not_unpacked.
  ///
  /// In ko, this message translates to:
  /// **'이삿짐을 풀지 않은 상태'**
  String get luggage_not_unpacked;

  /// No description provided for @luggage_out_partly_unpacked.
  ///
  /// In ko, this message translates to:
  /// **'이삿짐을 일부 푼 상태'**
  String get luggage_out_partly_unpacked;

  /// No description provided for @luggage_out_fully_lived_in.
  ///
  /// In ko, this message translates to:
  /// **'짐을 다 풀었거나 생활 중인 상태'**
  String get luggage_out_fully_lived_in;

  /// No description provided for @luggage_out_unknown.
  ///
  /// In ko, this message translates to:
  /// **'짐 상태를 잘 모르겠어요'**
  String get luggage_out_unknown;

  /// No description provided for @dfReviewsTitle.
  ///
  /// In ko, this message translates to:
  /// **'생생한 이용 후기를 확인하세요.'**
  String get dfReviewsTitle;

  /// No description provided for @dfBefore.
  ///
  /// In ko, this message translates to:
  /// **'BEFORE'**
  String get dfBefore;

  /// No description provided for @dfAfter.
  ///
  /// In ko, this message translates to:
  /// **'AFTER'**
  String get dfAfter;

  /// No description provided for @dfBasicBody.
  ///
  /// In ko, this message translates to:
  /// **'선택한 내용은 서비스에 필요한 필수정보예요. 서비스 가격에 영향을 줄 수 있어요.'**
  String get dfBasicBody;

  /// No description provided for @building_commercial.
  ///
  /// In ko, this message translates to:
  /// **'상업공간'**
  String get building_commercial;

  /// No description provided for @dfBldVillaHouse.
  ///
  /// In ko, this message translates to:
  /// **'빌라/주택'**
  String get dfBldVillaHouse;

  /// No description provided for @dfLayoutOneHalf.
  ///
  /// In ko, this message translates to:
  /// **'1.5룸 (분리형 원룸 / 거실+방 1개)'**
  String get dfLayoutOneHalf;

  /// No description provided for @dfLayoutTwo.
  ///
  /// In ko, this message translates to:
  /// **'거실+방 2개'**
  String get dfLayoutTwo;

  /// No description provided for @dfLayoutThree.
  ///
  /// In ko, this message translates to:
  /// **'거실+방 3개'**
  String get dfLayoutThree;

  /// No description provided for @dfLayoutFour.
  ///
  /// In ko, this message translates to:
  /// **'거실+방 4개 이상'**
  String get dfLayoutFour;

  /// No description provided for @dfDuplexTitle.
  ///
  /// In ko, this message translates to:
  /// **'복층 유무'**
  String get dfDuplexTitle;

  /// No description provided for @dfNone.
  ///
  /// In ko, this message translates to:
  /// **'없음'**
  String get dfNone;

  /// No description provided for @dfHas.
  ///
  /// In ko, this message translates to:
  /// **'있음'**
  String get dfHas;

  /// No description provided for @dfPleaseSelect.
  ///
  /// In ko, this message translates to:
  /// **'선택해 주세요'**
  String get dfPleaseSelect;

  /// No description provided for @dfBathCount.
  ///
  /// In ko, this message translates to:
  /// **'화장실 개수'**
  String get dfBathCount;

  /// No description provided for @dfBalconyCount.
  ///
  /// In ko, this message translates to:
  /// **'베란다/다용도실 개수'**
  String get dfBalconyCount;

  /// No description provided for @dfCountN.
  ///
  /// In ko, this message translates to:
  /// **'{n}개'**
  String dfCountN(String n);

  /// No description provided for @dfElevatorTitle.
  ///
  /// In ko, this message translates to:
  /// **'엘리베이터 유무'**
  String get dfElevatorTitle;

  /// No description provided for @dfFloor3.
  ///
  /// In ko, this message translates to:
  /// **'서비스 받을 공간이 3층 이상입니다'**
  String get dfFloor3;

  /// No description provided for @dfAcAddonBanner.
  ///
  /// In ko, this message translates to:
  /// **'에어컨 청소도 함께하면 할인돼요'**
  String get dfAcAddonBanner;

  /// No description provided for @dfAcAddonBody.
  ///
  /// In ko, this message translates to:
  /// **'새 집 에어컨까지 깨끗하게 맞이하세요.'**
  String get dfAcAddonBody;

  /// No description provided for @dfAcAddonAdd.
  ///
  /// In ko, this message translates to:
  /// **'추가하기'**
  String get dfAcAddonAdd;

  /// No description provided for @dfAcAddonAdded.
  ///
  /// In ko, this message translates to:
  /// **'에어컨 {count}대 추가됨'**
  String dfAcAddonAdded(String count);

  /// No description provided for @dfAcAddonNote.
  ///
  /// In ko, this message translates to:
  /// **'할인된 금액은 견적에서 확인할 수 있어요'**
  String get dfAcAddonNote;

  /// No description provided for @dfAcCouponCta.
  ///
  /// In ko, this message translates to:
  /// **'쿠폰받기'**
  String get dfAcCouponCta;

  /// No description provided for @dfAcCouponTitle.
  ///
  /// In ko, this message translates to:
  /// **'에어컨 청소 {amount} 할인'**
  String dfAcCouponTitle(String amount);

  /// No description provided for @dfAcCouponClaimed.
  ///
  /// In ko, this message translates to:
  /// **'쿠폰이 쿠폰함에 담겼어요. 에어컨 청소를 예약할 때 쓸 수 있어요.'**
  String get dfAcCouponClaimed;

  /// No description provided for @dfEstAddons.
  ///
  /// In ko, this message translates to:
  /// **'에어컨 청소 추가 ({pct}% 할인)'**
  String dfEstAddons(String pct);

  /// No description provided for @dfCountUnits.
  ///
  /// In ko, this message translates to:
  /// **'{count}대'**
  String dfCountUnits(String count);

  /// No description provided for @f_ac_addon_discount_bps.
  ///
  /// In ko, this message translates to:
  /// **'에어컨 추가 할인 (bps, 1000 = 10%)'**
  String get f_ac_addon_discount_bps;

  /// No description provided for @dfQuoteMethodTitle.
  ///
  /// In ko, this message translates to:
  /// **'견적 방식을 확인하고\n예약을 진행해 주세요.'**
  String get dfQuoteMethodTitle;

  /// No description provided for @dfSafeBooking.
  ///
  /// In ko, this message translates to:
  /// **'{brand} 안심예약'**
  String dfSafeBooking(String brand);

  /// No description provided for @dfRecommended.
  ///
  /// In ko, this message translates to:
  /// **'추천!'**
  String get dfRecommended;

  /// No description provided for @dfEstimateVat.
  ///
  /// In ko, this message translates to:
  /// **'예상 견적 (VAT 포함) · 상담 후 변경될 수 있어요'**
  String get dfEstimateVat;

  /// No description provided for @dfBenefit1.
  ///
  /// In ko, this message translates to:
  /// **'교육 인증을 받은 전문 청소팀이 진행'**
  String get dfBenefit1;

  /// No description provided for @dfBenefit2.
  ///
  /// In ko, this message translates to:
  /// **'서비스 후 7일 무상 AS 제공'**
  String get dfBenefit2;

  /// No description provided for @dfBenefit3.
  ///
  /// In ko, this message translates to:
  /// **'상담 채팅으로 진행 상황 실시간 확인'**
  String get dfBenefit3;

  /// No description provided for @dfBenefit4.
  ///
  /// In ko, this message translates to:
  /// **'친환경 세제 사용'**
  String get dfBenefit4;

  /// No description provided for @dfBenefit5.
  ///
  /// In ko, this message translates to:
  /// **'후기 작성 시 포인트 증정'**
  String get dfBenefit5;

  /// No description provided for @dfDepositNote.
  ///
  /// In ko, this message translates to:
  /// **'※ 지금은 결제되지 않아요. 상담으로 금액을 확정한 뒤 예약금 {pct}%를 결제하면 예약이 확정돼요.'**
  String dfDepositNote(String pct);

  /// No description provided for @dfReviewHeader.
  ///
  /// In ko, this message translates to:
  /// **'{date}\n예약을 완료해 주세요.'**
  String dfReviewHeader(String date);

  /// No description provided for @dfVisitTimeLine.
  ///
  /// In ko, this message translates to:
  /// **'방문 시간 : {slot}'**
  String dfVisitTimeLine(String slot);

  /// No description provided for @dfReviewNote.
  ///
  /// In ko, this message translates to:
  /// **'※ 예약 신청 후 상담 채팅방이 열려요. 상담팀과 견적·일정을 확정한 뒤 예약금을 결제하면 예약이 확정돼요.'**
  String get dfReviewNote;

  /// No description provided for @dfHomeInfo.
  ///
  /// In ko, this message translates to:
  /// **'집 정보'**
  String get dfHomeInfo;

  /// No description provided for @dfName.
  ///
  /// In ko, this message translates to:
  /// **'이름'**
  String get dfName;

  /// No description provided for @dfBasicInfo.
  ///
  /// In ko, this message translates to:
  /// **'기본 정보'**
  String get dfBasicInfo;

  /// No description provided for @dfCleanType.
  ///
  /// In ko, this message translates to:
  /// **'청소 유형'**
  String get dfCleanType;

  /// No description provided for @dfBuilding.
  ///
  /// In ko, this message translates to:
  /// **'건물'**
  String get dfBuilding;

  /// No description provided for @dfSpaceInfo.
  ///
  /// In ko, this message translates to:
  /// **'공간 정보'**
  String get dfSpaceInfo;

  /// No description provided for @dfPayInfo.
  ///
  /// In ko, this message translates to:
  /// **'결제 정보'**
  String get dfPayInfo;

  /// No description provided for @dfEstAmount.
  ///
  /// In ko, this message translates to:
  /// **'예상 서비스 금액'**
  String get dfEstAmount;

  /// No description provided for @dfDepositOnConfirm.
  ///
  /// In ko, this message translates to:
  /// **'예약금 (확정 시 결제)'**
  String get dfDepositOnConfirm;

  /// No description provided for @dfNotes.
  ///
  /// In ko, this message translates to:
  /// **'유의사항'**
  String get dfNotes;

  /// No description provided for @dfNote1.
  ///
  /// In ko, this message translates to:
  /// **'상담 중이거나 방문 2일 전까지는 무료로 취소할 수 있어요.'**
  String get dfNote1;

  /// No description provided for @dfNote2.
  ///
  /// In ko, this message translates to:
  /// **'최종 금액은 상담 채팅에서 확정되며, 잔금은 서비스 후 결제해요.'**
  String get dfNote2;

  /// No description provided for @dfNote3.
  ///
  /// In ko, this message translates to:
  /// **'방문 당일 연락이 닿지 않아 입실하지 못하면 30분 대기 후 철수해요. 출입 방법을 미리 확인해 주세요.'**
  String get dfNote3;

  /// No description provided for @dfNoteWarn.
  ///
  /// In ko, this message translates to:
  /// **'매니저가 직거래를 요구하면 피해가 생길 수 있어요. 바로 고객센터로 알려주세요.'**
  String get dfNoteWarn;

  /// No description provided for @dfSubmitRequest.
  ///
  /// In ko, this message translates to:
  /// **'예약 신청하기'**
  String get dfSubmitRequest;

  /// No description provided for @dfRequested.
  ///
  /// In ko, this message translates to:
  /// **'상담을 요청했습니다.'**
  String get dfRequested;

  /// No description provided for @dfStatusNote.
  ///
  /// In ko, this message translates to:
  /// **'※ 상담팀이 채팅으로 확정 견적을 보내드려요. 예약금을 결제하면 예약이 확정됩니다.'**
  String get dfStatusNote;

  /// No description provided for @dfPayInfoBody.
  ///
  /// In ko, this message translates to:
  /// **'서비스 금액은 상담 후 변경될 수 있어요. 예약금은 확정 금액의 {pct}%예요.'**
  String dfPayInfoBody(String pct);

  /// No description provided for @dfQuoteMethod.
  ///
  /// In ko, this message translates to:
  /// **'견적 방식'**
  String get dfQuoteMethod;

  /// No description provided for @dfDeposit.
  ///
  /// In ko, this message translates to:
  /// **'예약금'**
  String get dfDeposit;

  /// No description provided for @dfAwaitingPay.
  ///
  /// In ko, this message translates to:
  /// **'결제 대기'**
  String get dfAwaitingPay;

  /// No description provided for @dfServiceInfo.
  ///
  /// In ko, this message translates to:
  /// **'서비스 정보'**
  String get dfServiceInfo;

  /// No description provided for @dfSpace.
  ///
  /// In ko, this message translates to:
  /// **'공간'**
  String get dfSpace;

  /// No description provided for @dfChat.
  ///
  /// In ko, this message translates to:
  /// **'상담 채팅'**
  String get dfChat;

  /// No description provided for @dfRequestDone.
  ///
  /// In ko, this message translates to:
  /// **'예약 신청 완료'**
  String get dfRequestDone;

  /// No description provided for @dfRequestDoneBody.
  ///
  /// In ko, this message translates to:
  /// **'상담 채팅방이 열렸어요.\n상담팀이 확정 견적을 보내드릴게요.'**
  String get dfRequestDoneBody;

  /// No description provided for @dfAcUpsell.
  ///
  /// In ko, this message translates to:
  /// **'이사 후 에어컨도 청소할까요?'**
  String get dfAcUpsell;

  /// No description provided for @dfAcUpsellCta.
  ///
  /// In ko, this message translates to:
  /// **'에어컨 청소 예약하기'**
  String get dfAcUpsellCta;

  /// No description provided for @dfViewChat.
  ///
  /// In ko, this message translates to:
  /// **'상담 채팅 보기'**
  String get dfViewChat;

  /// No description provided for @dhHomeRecommended.
  ///
  /// In ko, this message translates to:
  /// **'추천 서비스'**
  String get dhHomeRecommended;

  /// No description provided for @dhHomeNews.
  ///
  /// In ko, this message translates to:
  /// **'{brand} 소식'**
  String dhHomeNews(String brand);

  /// No description provided for @dhHomeAll.
  ///
  /// In ko, this message translates to:
  /// **'전체'**
  String get dhHomeAll;

  /// No description provided for @dhHomePick.
  ///
  /// In ko, this message translates to:
  /// **'{brand} PICK'**
  String dhHomePick(String brand);

  /// No description provided for @dhBadgeNew.
  ///
  /// In ko, this message translates to:
  /// **'N'**
  String get dhBadgeNew;

  /// No description provided for @dhBadgeHot.
  ///
  /// In ko, this message translates to:
  /// **'HOT'**
  String get dhBadgeHot;

  /// No description provided for @dhNoticeTag.
  ///
  /// In ko, this message translates to:
  /// **'공지'**
  String get dhNoticeTag;

  /// No description provided for @dhBannerPage.
  ///
  /// In ko, this message translates to:
  /// **'{n}/{total}'**
  String dhBannerPage(String n, String total);

  /// No description provided for @cKind_news.
  ///
  /// In ko, this message translates to:
  /// **'소식'**
  String get cKind_news;

  /// No description provided for @cLink.
  ///
  /// In ko, this message translates to:
  /// **'링크 (coupons, service/move_in, https://…)'**
  String get cLink;

  /// No description provided for @welcomePackTitle.
  ///
  /// In ko, this message translates to:
  /// **'가입 웰컴쿠폰'**
  String get welcomePackTitle;

  /// No description provided for @welcomePackBody.
  ///
  /// In ko, this message translates to:
  /// **'가입을 마친 고객에게 한 번 발급돼요. 모두 지우면 발급하지 않아요.'**
  String get welcomePackBody;

  /// No description provided for @welcomePackAmount.
  ///
  /// In ko, this message translates to:
  /// **'쿠폰 금액 (원)'**
  String get welcomePackAmount;

  /// No description provided for @welcomePackAdd.
  ///
  /// In ko, this message translates to:
  /// **'쿠폰 추가'**
  String get welcomePackAdd;

  /// No description provided for @welcomePackRemove.
  ///
  /// In ko, this message translates to:
  /// **'쿠폰 삭제'**
  String get welcomePackRemove;

  /// No description provided for @moreGreeting.
  ///
  /// In ko, this message translates to:
  /// **'오늘도 집안일은 {brand}에 맡기세요.'**
  String moreGreeting(String brand);

  /// No description provided for @moreBrandTips.
  ///
  /// In ko, this message translates to:
  /// **'{brand} 팁'**
  String moreBrandTips(String brand);

  /// No description provided for @moreContact.
  ///
  /// In ko, this message translates to:
  /// **'상담하기'**
  String get moreContact;

  /// No description provided for @moreVersionInfo.
  ///
  /// In ko, this message translates to:
  /// **'버전 정보'**
  String get moreVersionInfo;

  /// No description provided for @payAvailableTitle.
  ///
  /// In ko, this message translates to:
  /// **'사용할 수 있는 결제수단'**
  String get payAvailableTitle;

  /// No description provided for @accountLoginKakao.
  ///
  /// In ko, this message translates to:
  /// **'카카오'**
  String get accountLoginKakao;

  /// No description provided for @accountLoginNaver.
  ///
  /// In ko, this message translates to:
  /// **'네이버'**
  String get accountLoginNaver;

  /// No description provided for @accountLoginApple.
  ///
  /// In ko, this message translates to:
  /// **'Apple'**
  String get accountLoginApple;

  /// No description provided for @accountLoginGoogle.
  ///
  /// In ko, this message translates to:
  /// **'Google'**
  String get accountLoginGoogle;

  /// No description provided for @moreNameSuffix.
  ///
  /// In ko, this message translates to:
  /// **'{name}님'**
  String moreNameSuffix(String name);

  /// No description provided for @moreCouponCount.
  ///
  /// In ko, this message translates to:
  /// **'{n}장'**
  String moreCouponCount(String n);

  /// No description provided for @couponsAvailableTitle.
  ///
  /// In ko, this message translates to:
  /// **'사용 가능한 쿠폰'**
  String get couponsAvailableTitle;

  /// No description provided for @couponsUsedTitle.
  ///
  /// In ko, this message translates to:
  /// **'사용한 쿠폰'**
  String get couponsUsedTitle;

  /// No description provided for @couponsNote.
  ///
  /// In ko, this message translates to:
  /// **'※ 예약 1건에 쿠폰 1장만 쓸 수 있어요.'**
  String get couponsNote;

  /// No description provided for @payCardNote.
  ///
  /// In ko, this message translates to:
  /// **'※ 카드 번호는 {brand}에 저장되지 않고 결제대행사가 안전하게 보관해요.'**
  String payCardNote(String brand);

  /// No description provided for @accountJoined.
  ///
  /// In ko, this message translates to:
  /// **'{date} 가입'**
  String accountJoined(String date);

  /// No description provided for @addressPyeongNote.
  ///
  /// In ko, this message translates to:
  /// **'평수는 꼭 입력해 주세요. 원룸 청소는 {max}평 이하만 예약할 수 있어요.'**
  String addressPyeongNote(String max);

  /// No description provided for @faqAll.
  ///
  /// In ko, this message translates to:
  /// **'전체'**
  String get faqAll;

  /// No description provided for @faqCat_booking.
  ///
  /// In ko, this message translates to:
  /// **'예약·변경'**
  String get faqCat_booking;

  /// No description provided for @faqCat_payment.
  ///
  /// In ko, this message translates to:
  /// **'결제·쿠폰'**
  String get faqCat_payment;

  /// No description provided for @faqCat_move.
  ///
  /// In ko, this message translates to:
  /// **'이사·입주'**
  String get faqCat_move;

  /// No description provided for @themeTitle.
  ///
  /// In ko, this message translates to:
  /// **'테마'**
  String get themeTitle;

  /// No description provided for @themeDark.
  ///
  /// In ko, this message translates to:
  /// **'다크'**
  String get themeDark;

  /// No description provided for @themeLight.
  ///
  /// In ko, this message translates to:
  /// **'라이트'**
  String get themeLight;

  /// No description provided for @themeSystem.
  ///
  /// In ko, this message translates to:
  /// **'시스템 설정'**
  String get themeSystem;

  /// No description provided for @themeTip.
  ///
  /// In ko, this message translates to:
  /// **'테마 바꾸기'**
  String get themeTip;

  /// No description provided for @ednTitle.
  ///
  /// In ko, this message translates to:
  /// **'업데이트 판 (Edition)'**
  String get ednTitle;

  /// No description provided for @ednBody.
  ///
  /// In ko, this message translates to:
  /// **'지금 판: {current}. 판을 바꾸면 이 서버가 다른 릴리스의 업데이트를 받아요. 사장님 코드와 서버 승인 코드가 필요해요.'**
  String ednBody(String current);

  /// No description provided for @ednSwitch.
  ///
  /// In ko, this message translates to:
  /// **'{name}(으)로 바꾸기'**
  String ednSwitch(String name);

  /// No description provided for @ednConfirm.
  ///
  /// In ko, this message translates to:
  /// **'먼저 백업해요. 그다음부터 서버가 {name}의 릴리스를 따라가요. 데이터, 키, 도메인, 스토어 앱은 그대로예요. \'이전 버전으로 되돌리기\'는 계속 쓸 수 있어요. 몇 분 동안 서비스가 다시 시작돼요.'**
  String ednConfirm(String name);

  /// No description provided for @ednRunning.
  ///
  /// In ko, this message translates to:
  /// **'판을 바꾸고 있어요: 백업, 확인, 바꾸기, 응답 확인 순서예요. 이 화면을 닫아도 서버에서 계속돼요.'**
  String get ednRunning;

  /// No description provided for @ednDone.
  ///
  /// In ko, this message translates to:
  /// **'{name}(으)로 바꿨어요.'**
  String ednDone(String name);

  /// No description provided for @ednRolledBack.
  ///
  /// In ko, this message translates to:
  /// **'새 판이 응답하지 않아 되돌렸어요. 그대로 {current}이에요.'**
  String ednRolledBack(String current);

  /// No description provided for @ednFailed.
  ///
  /// In ko, this message translates to:
  /// **'판을 바꾸지 못했어요: {reason}'**
  String ednFailed(String reason);

  /// No description provided for @ednNoSummary.
  ///
  /// In ko, this message translates to:
  /// **'서버가 보낸 요약이 판 바꾸기가 아니어서 승인 코드를 보내지 않았어요. 아래 최근 작업을 확인해 주세요.'**
  String get ednNoSummary;

  /// No description provided for @ednCancelled.
  ///
  /// In ko, this message translates to:
  /// **'서버 승인 코드를 넣지 않아서 판을 바꾸지 않았어요. 기다리던 작업은 10분 뒤에 저절로 취소돼요.'**
  String get ednCancelled;

  /// No description provided for @ednToolsStale.
  ///
  /// In ko, this message translates to:
  /// **'관리 도구는 아직 예전 것이에요. 위의 \'지금 업데이트\'를 한 번 눌러 주세요.'**
  String get ednToolsStale;

  /// No description provided for @ednKind.
  ///
  /// In ko, this message translates to:
  /// **'업데이트 판 바꾸기'**
  String get ednKind;

  /// No description provided for @err_price_changed.
  ///
  /// In ko, this message translates to:
  /// **'가격이 바뀌었어요. 새 견적을 확인하고 다시 시도해 주세요.'**
  String get err_price_changed;

  /// No description provided for @err_checkout_closed.
  ///
  /// In ko, this message translates to:
  /// **'이 결제는 이미 종료됐어요. 다시 시작해 주세요.'**
  String get err_checkout_closed;

  /// No description provided for @err_checkout_refunded.
  ///
  /// In ko, this message translates to:
  /// **'이 결제는 취소되어 환불됐어요.'**
  String get err_checkout_refunded;

  /// No description provided for @err_checkout_refund_pending.
  ///
  /// In ko, this message translates to:
  /// **'결제를 취소하고 환불을 진행하고 있어요. 환불이 끝나면 알려드릴게요.'**
  String get err_checkout_refund_pending;

  /// No description provided for @err_payment_not_for_checkout.
  ///
  /// In ko, this message translates to:
  /// **'이 결제는 지금 주문과 맞지 않아요. 다시 결제해 주세요.'**
  String get err_payment_not_for_checkout;

  /// No description provided for @err_already_paid.
  ///
  /// In ko, this message translates to:
  /// **'이미 결제가 끝났어요.'**
  String get err_already_paid;

  /// No description provided for @err_quote_not_payable.
  ///
  /// In ko, this message translates to:
  /// **'아직 결제할 수 없는 견적이에요. 상담팀에 확인해 주세요.'**
  String get err_quote_not_payable;

  /// No description provided for @err_payment_method_disabled.
  ///
  /// In ko, this message translates to:
  /// **'지금은 이 결제수단을 쓸 수 없어요.'**
  String get err_payment_method_disabled;

  /// No description provided for @err_payment_methods_empty.
  ///
  /// In ko, this message translates to:
  /// **'결제 수단을 하나 이상 켜 주세요. 모두 끄면 고객이 결제할 수 없어요.'**
  String get err_payment_methods_empty;

  /// No description provided for @err_invalid_payment_method.
  ///
  /// In ko, this message translates to:
  /// **'선택한 결제수단을 쓸 수 없어요. 다른 방법을 골라 주세요.'**
  String get err_invalid_payment_method;

  /// No description provided for @err_balance_not_due.
  ///
  /// In ko, this message translates to:
  /// **'잔금은 아직 결제할 시기가 아니에요.'**
  String get err_balance_not_due;

  /// No description provided for @err_invalid_slot.
  ///
  /// In ko, this message translates to:
  /// **'이 서비스에서는 고를 수 없는 시간이에요.'**
  String get err_invalid_slot;

  /// No description provided for @err_booking_changed.
  ///
  /// In ko, this message translates to:
  /// **'예약 내용이 바뀌었어요. 새로고침 후 다시 확인해 주세요.'**
  String get err_booking_changed;

  /// No description provided for @err_booking_closed.
  ///
  /// In ko, this message translates to:
  /// **'이 예약은 더 이상 바꿀 수 없어요.'**
  String get err_booking_closed;

  /// No description provided for @err_reschedule_closed.
  ///
  /// In ko, this message translates to:
  /// **'방문 날짜는 지금 변경할 수 없어요. 상담팀에 문의해 주세요.'**
  String get err_reschedule_closed;

  /// No description provided for @err_reschedule_changed.
  ///
  /// In ko, this message translates to:
  /// **'고객이 일정 변경 요청을 바꿨어요. 새 요청을 확인해 주세요.'**
  String get err_reschedule_changed;

  /// No description provided for @err_reschedule_expired.
  ///
  /// In ko, this message translates to:
  /// **'요청한 날짜로는 이제 옮길 수 없어요. 거절한 뒤 고객과 다시 조율해 주세요.'**
  String get err_reschedule_expired;

  /// No description provided for @err_too_many_open_requests.
  ///
  /// In ko, this message translates to:
  /// **'진행 중인 요청이 너무 많아요. 하나를 마무리한 뒤 다시 시도해 주세요.'**
  String get err_too_many_open_requests;

  /// No description provided for @err_already_reviewed.
  ///
  /// In ko, this message translates to:
  /// **'이미 후기를 남긴 방문이에요.'**
  String get err_already_reviewed;

  /// No description provided for @err_identity_not_verified.
  ///
  /// In ko, this message translates to:
  /// **'본인인증을 먼저 완료해 주세요.'**
  String get err_identity_not_verified;

  /// No description provided for @err_email_taken.
  ///
  /// In ko, this message translates to:
  /// **'이미 사용 중인 이메일이에요.'**
  String get err_email_taken;

  /// No description provided for @err_invalid_email.
  ///
  /// In ko, this message translates to:
  /// **'이메일 주소를 확인해 주세요.'**
  String get err_invalid_email;

  /// No description provided for @err_file_too_large.
  ///
  /// In ko, this message translates to:
  /// **'파일이 너무 커요. 더 작은 파일을 올려 주세요.'**
  String get err_file_too_large;

  /// No description provided for @err_unsupported_image.
  ///
  /// In ko, this message translates to:
  /// **'지원하지 않는 사진 형식이에요. JPG나 PNG로 올려 주세요.'**
  String get err_unsupported_image;

  /// No description provided for @err_upload_quota.
  ///
  /// In ko, this message translates to:
  /// **'오늘은 업로드 한도에 도달했어요. 내일 다시 시도해 주세요.'**
  String get err_upload_quota;

  /// No description provided for @err_provider_unreachable.
  ///
  /// In ko, this message translates to:
  /// **'서비스에 연결할 수 없어요. 잠시 후 다시 시도해 주세요.'**
  String get err_provider_unreachable;

  /// No description provided for @err_invalid_token.
  ///
  /// In ko, this message translates to:
  /// **'로그인 정보가 올바르지 않아요. 다시 시도해 주세요.'**
  String get err_invalid_token;

  /// No description provided for @err_invalid_transition.
  ///
  /// In ko, this message translates to:
  /// **'지금은 이 상태로 바꿀 수 없어요.'**
  String get err_invalid_transition;

  /// No description provided for @err_job_not_started.
  ///
  /// In ko, this message translates to:
  /// **'먼저 작업을 시작해 주세요.'**
  String get err_job_not_started;

  /// No description provided for @err_not_checked_in.
  ///
  /// In ko, this message translates to:
  /// **'도착 기록이 없어요. 먼저 도착을 기록하거나 사유를 적어 주세요.'**
  String get err_not_checked_in;

  /// No description provided for @err_override_reason_too_long.
  ///
  /// In ko, this message translates to:
  /// **'사유는 200자 이하로 적어 주세요.'**
  String get err_override_reason_too_long;

  /// No description provided for @err_job_not_active.
  ///
  /// In ko, this message translates to:
  /// **'지금은 진행할 수 없는 작업이에요.'**
  String get err_job_not_active;

  /// No description provided for @err_quote_locked.
  ///
  /// In ko, this message translates to:
  /// **'확정된 견적이라 수정할 수 없어요.'**
  String get err_quote_locked;

  /// No description provided for @err_request_closed.
  ///
  /// In ko, this message translates to:
  /// **'이미 마감된 요청이에요.'**
  String get err_request_closed;

  /// No description provided for @err_team_full.
  ///
  /// In ko, this message translates to:
  /// **'팀 인원이 가득 찼어요.'**
  String get err_team_full;

  /// No description provided for @err_invalid_store_id.
  ///
  /// In ko, this message translates to:
  /// **'상점 아이디는 store-로 시작해야 해요.'**
  String get err_invalid_store_id;

  /// No description provided for @err_invalid_api_secret.
  ///
  /// In ko, this message translates to:
  /// **'V2 API Secret 형식이 맞지 않아요. 공백 없이 전체를 붙여넣어 주세요.'**
  String get err_invalid_api_secret;

  /// No description provided for @err_invalid_channel_key.
  ///
  /// In ko, this message translates to:
  /// **'채널 키는 channel-key-로 시작해야 해요.'**
  String get err_invalid_channel_key;

  /// No description provided for @err_unknown_channel_key.
  ///
  /// In ko, this message translates to:
  /// **'이 결제수단 칸은 알 수 없어요.'**
  String get err_unknown_channel_key;

  /// No description provided for @err_invalid_secret_key.
  ///
  /// In ko, this message translates to:
  /// **'시크릿 키는 test_sk_ 또는 live_sk_로 시작해야 해요.'**
  String get err_invalid_secret_key;

  /// No description provided for @err_invalid_security_key.
  ///
  /// In ko, this message translates to:
  /// **'보안 키는 0~9, a~f 글자 64개예요. 토스 개발자센터에서 그대로 복사해 붙여넣어 주세요.'**
  String get err_invalid_security_key;

  /// No description provided for @err_invalid_webhook_secret.
  ///
  /// In ko, this message translates to:
  /// **'웹훅 시크릿은 whsec_로 시작해야 해요.'**
  String get err_invalid_webhook_secret;

  /// No description provided for @err_invalid_endpoint.
  ///
  /// In ko, this message translates to:
  /// **'엔드포인트는 https://로 시작해야 해요.'**
  String get err_invalid_endpoint;

  /// No description provided for @err_invalid_bucket.
  ///
  /// In ko, this message translates to:
  /// **'버킷 이름이 올바르지 않아요.'**
  String get err_invalid_bucket;

  /// No description provided for @err_invalid_region.
  ///
  /// In ko, this message translates to:
  /// **'리전 값이 올바르지 않아요.'**
  String get err_invalid_region;

  /// No description provided for @err_invalid_retention.
  ///
  /// In ko, this message translates to:
  /// **'보관 기간 값이 범위를 벗어났어요.'**
  String get err_invalid_retention;

  /// No description provided for @err_invalid_service_account.
  ///
  /// In ko, this message translates to:
  /// **'서비스 계정 파일이 올바르지 않아요.'**
  String get err_invalid_service_account;

  /// No description provided for @err_invalid_mode.
  ///
  /// In ko, this message translates to:
  /// **'AI 응답 모드를 다시 골라 주세요.'**
  String get err_invalid_mode;

  /// No description provided for @err_invalid_model.
  ///
  /// In ko, this message translates to:
  /// **'AI 모델 이름이 올바르지 않아요.'**
  String get err_invalid_model;

  /// No description provided for @err_missing_field.
  ///
  /// In ko, this message translates to:
  /// **'필수 항목을 모두 입력해 주세요.'**
  String get err_missing_field;

  /// No description provided for @err_invalid_amount.
  ///
  /// In ko, this message translates to:
  /// **'금액을 올바르게 입력해 주세요.'**
  String get err_invalid_amount;

  /// No description provided for @err_cannot_deactivate_self.
  ///
  /// In ko, this message translates to:
  /// **'본인 계정은 비활성화할 수 없어요.'**
  String get err_cannot_deactivate_self;

  /// No description provided for @err_invalid_coupon.
  ///
  /// In ko, this message translates to:
  /// **'쿠폰 정보가 올바르지 않아요.'**
  String get err_invalid_coupon;

  /// No description provided for @err_settlement_state.
  ///
  /// In ko, this message translates to:
  /// **'지금은 정산 상태를 바꿀 수 없어요.'**
  String get err_settlement_state;

  /// No description provided for @err_deposit_required.
  ///
  /// In ko, this message translates to:
  /// **'예약금을 먼저 받아야 해요.'**
  String get err_deposit_required;

  /// No description provided for @err_payout_state.
  ///
  /// In ko, this message translates to:
  /// **'정산 상태가 바뀌었어요. 새로고침 후 다시 확인해 주세요.'**
  String get err_payout_state;

  /// No description provided for @err_payout_provider.
  ///
  /// In ko, this message translates to:
  /// **'이 지급 방식은 지금 쓸 수 없어요.'**
  String get err_payout_provider;

  /// No description provided for @err_payout_in_transfer.
  ///
  /// In ko, this message translates to:
  /// **'이 정산은 이미 송금되었을 수 있어 지금 바꿀 수 없어요. 상태를 확인해 주세요.'**
  String get err_payout_in_transfer;

  /// No description provided for @err_payout_checked.
  ///
  /// In ko, this message translates to:
  /// **'토스에서 답을 받아 상태를 새로 반영했어요. 목록을 확인해 주세요.'**
  String get err_payout_checked;

  /// No description provided for @err_settlement_in_transfer.
  ///
  /// In ko, this message translates to:
  /// **'이 예약의 정산이 송금 중이라 취소할 수 없어요.'**
  String get err_settlement_in_transfer;

  /// No description provided for @err_checkout_not_open.
  ///
  /// In ko, this message translates to:
  /// **'결제가 이미 진행되었거나 끝나서 지금은 바꿀 수 없어요.'**
  String get err_checkout_not_open;

  /// No description provided for @err_unsupported_bank.
  ///
  /// In ko, this message translates to:
  /// **'이 은행은 지급을 지원하지 않아요.'**
  String get err_unsupported_bank;

  /// No description provided for @err_toss_unverified.
  ///
  /// In ko, this message translates to:
  /// **'토스 지급대행은 아직 연결할 수 없어요. 직접 이체를 써 주세요.'**
  String get err_toss_unverified;

  /// No description provided for @err_invalid_cap.
  ///
  /// In ko, this message translates to:
  /// **'한도는 정해진 범위 안의 숫자로 입력해 주세요.'**
  String get err_invalid_cap;

  /// No description provided for @err_invalid_capacity.
  ///
  /// In ko, this message translates to:
  /// **'정원은 숫자로 입력해 주세요.'**
  String get err_invalid_capacity;

  /// No description provided for @err_seller_declined.
  ///
  /// In ko, this message translates to:
  /// **'토스가 판매자 등록을 승인하지 않았어요. 사업자 정보를 확인해 주세요.'**
  String get err_seller_declined;

  /// No description provided for @err_payout_account_unverified.
  ///
  /// In ko, this message translates to:
  /// **'확인된 정산 계좌가 없어요. 먼저 계좌를 확인해 주세요.'**
  String get err_payout_account_unverified;

  /// No description provided for @err_sms_required.
  ///
  /// In ko, this message translates to:
  /// **'인증 앱을 아직 등록하지 않은 직원은 본인 휴대폰으로 가는 문자로만 재설정할 수 있어요.'**
  String get err_sms_required;

  /// No description provided for @err_invite_pending.
  ///
  /// In ko, this message translates to:
  /// **'아직 비밀번호를 정하지 않은 초대예요. 직원이 인증번호를 입력하면 켜져요.'**
  String get err_invite_pending;

  /// No description provided for @err_phone_taken.
  ///
  /// In ko, this message translates to:
  /// **'이 휴대폰 번호는 다른 직원이 쓰고 있어요.'**
  String get err_phone_taken;

  /// No description provided for @err_code_invalid.
  ///
  /// In ko, this message translates to:
  /// **'인증번호가 맞지 않거나 시간이 지났어요. 관리자에게 새 번호를 받아 주세요.'**
  String get err_code_invalid;

  /// No description provided for @err_no_phone.
  ///
  /// In ko, this message translates to:
  /// **'휴대폰 번호가 없어요. 번호를 입력해 주세요.'**
  String get err_no_phone;

  /// No description provided for @guestSheetTitle.
  ///
  /// In ko, this message translates to:
  /// **'계속하려면 전화번호로 로그인하세요'**
  String get guestSheetTitle;

  /// No description provided for @guestSheetBody.
  ///
  /// In ko, this message translates to:
  /// **'입력하신 내용은 그대로 남아 있어요. 인증 후 바로 이어서 진행됩니다.'**
  String get guestSheetBody;

  /// No description provided for @greetMorning.
  ///
  /// In ko, this message translates to:
  /// **'좋은 아침이에요'**
  String get greetMorning;

  /// No description provided for @greetAfternoon.
  ///
  /// In ko, this message translates to:
  /// **'좋은 오후예요'**
  String get greetAfternoon;

  /// No description provided for @greetEvening.
  ///
  /// In ko, this message translates to:
  /// **'좋은 저녁이에요'**
  String get greetEvening;

  /// No description provided for @feedHeading.
  ///
  /// In ko, this message translates to:
  /// **'회원님을 위한 추천'**
  String get feedHeading;

  /// No description provided for @feedTitleDue.
  ///
  /// In ko, this message translates to:
  /// **'다음 청소 시기가 됐어요'**
  String get feedTitleDue;

  /// No description provided for @feedTitleRebook.
  ///
  /// In ko, this message translates to:
  /// **'지난번 파트너를 다시 예약하세요'**
  String get feedTitleRebook;

  /// No description provided for @feedTitleDraft.
  ///
  /// In ko, this message translates to:
  /// **'작성 중이던 견적을 이어서 보세요'**
  String get feedTitleDraft;

  /// No description provided for @feedTitleSeasonal.
  ///
  /// In ko, this message translates to:
  /// **'지금 계절에 꼭 필요한 청소예요'**
  String get feedTitleSeasonal;

  /// No description provided for @feedTitleSize.
  ///
  /// In ko, this message translates to:
  /// **'저장된 집 크기로 바로 견적 보기'**
  String get feedTitleSize;

  /// No description provided for @feedTitleSubscription.
  ///
  /// In ko, this message translates to:
  /// **'정기 구독으로 더 저렴하게'**
  String get feedTitleSubscription;

  /// No description provided for @feedTitleDistrict.
  ///
  /// In ko, this message translates to:
  /// **'우리 동네에서도 예약이 이어지고 있어요'**
  String get feedTitleDistrict;

  /// No description provided for @feedWhyCadence.
  ///
  /// In ko, this message translates to:
  /// **'마지막 청소 후 {days}일이 지났어요'**
  String feedWhyCadence(String days);

  /// No description provided for @feedWhyRated.
  ///
  /// In ko, this message translates to:
  /// **'{days}일 전 5점을 드린 파트너예요'**
  String feedWhyRated(String days);

  /// No description provided for @feedWhyDraft.
  ///
  /// In ko, this message translates to:
  /// **'이 기기에서 견적을 끝내지 않았어요'**
  String get feedWhyDraft;

  /// No description provided for @feedWhySummer.
  ///
  /// In ko, this message translates to:
  /// **'여름 전에 에어컨을 청소하기 좋은 때예요'**
  String get feedWhySummer;

  /// No description provided for @feedWhyMoving.
  ///
  /// In ko, this message translates to:
  /// **'입주·이사가 몰리는 시기예요'**
  String get feedWhyMoving;

  /// No description provided for @feedWhyHoliday.
  ///
  /// In ko, this message translates to:
  /// **'명절 대청소까지 {days}일 남았어요'**
  String feedWhyHoliday(String days);

  /// No description provided for @feedWhySize.
  ///
  /// In ko, this message translates to:
  /// **'저장된 {pyeong}평 기준으로 바로 견적을 볼 수 있어요'**
  String feedWhySize(String pyeong);

  /// No description provided for @feedWhyRepeat.
  ///
  /// In ko, this message translates to:
  /// **'자주 예약하신다면 구독이 더 저렴해요'**
  String get feedWhyRepeat;

  /// No description provided for @feedWhyDistrict.
  ///
  /// In ko, this message translates to:
  /// **'이번 주 {district}에서 {count}집이 예약했어요'**
  String feedWhyDistrict(String district, String count);

  /// No description provided for @fFinance.
  ///
  /// In ko, this message translates to:
  /// **'재무'**
  String get fFinance;

  /// No description provided for @fPeriodDay.
  ///
  /// In ko, this message translates to:
  /// **'일'**
  String get fPeriodDay;

  /// No description provided for @fPeriodWeek.
  ///
  /// In ko, this message translates to:
  /// **'주'**
  String get fPeriodWeek;

  /// No description provided for @fPeriodMonth.
  ///
  /// In ko, this message translates to:
  /// **'월'**
  String get fPeriodMonth;

  /// No description provided for @fPeriodCustom.
  ///
  /// In ko, this message translates to:
  /// **'기간'**
  String get fPeriodCustom;

  /// No description provided for @fFrom.
  ///
  /// In ko, this message translates to:
  /// **'시작'**
  String get fFrom;

  /// No description provided for @fTo.
  ///
  /// In ko, this message translates to:
  /// **'종료'**
  String get fTo;

  /// No description provided for @fGross.
  ///
  /// In ko, this message translates to:
  /// **'총결제액'**
  String get fGross;

  /// No description provided for @fRefunds.
  ///
  /// In ko, this message translates to:
  /// **'환불'**
  String get fRefunds;

  /// No description provided for @fNetRevenue.
  ///
  /// In ko, this message translates to:
  /// **'순매출'**
  String get fNetRevenue;

  /// No description provided for @fPlatformFee.
  ///
  /// In ko, this message translates to:
  /// **'플랫폼 수수료'**
  String get fPlatformFee;

  /// No description provided for @fPaidOut.
  ///
  /// In ko, this message translates to:
  /// **'파트너 지급 완료'**
  String get fPaidOut;

  /// No description provided for @fPendingOut.
  ///
  /// In ko, this message translates to:
  /// **'지급 예정'**
  String get fPendingOut;

  /// No description provided for @fHeldOut.
  ///
  /// In ko, this message translates to:
  /// **'보류'**
  String get fHeldOut;

  /// No description provided for @fVatEstimate.
  ///
  /// In ko, this message translates to:
  /// **'부가세 추정'**
  String get fVatEstimate;

  /// No description provided for @fVatNote.
  ///
  /// In ko, this message translates to:
  /// **'플랫폼 수수료의 10%로 계산한 추정치예요. 세무사와 확인하세요.'**
  String get fVatNote;

  /// No description provided for @fAov.
  ///
  /// In ko, this message translates to:
  /// **'평균 주문액'**
  String get fAov;

  /// No description provided for @fBookings.
  ///
  /// In ko, this message translates to:
  /// **'예약'**
  String get fBookings;

  /// No description provided for @fCancelRate.
  ///
  /// In ko, this message translates to:
  /// **'취소율'**
  String get fCancelRate;

  /// No description provided for @fDiscounts.
  ///
  /// In ko, this message translates to:
  /// **'할인·쿠폰'**
  String get fDiscounts;

  /// No description provided for @fMethods.
  ///
  /// In ko, this message translates to:
  /// **'결제수단'**
  String get fMethods;

  /// No description provided for @fTrend.
  ///
  /// In ko, this message translates to:
  /// **'추이'**
  String get fTrend;

  /// No description provided for @fRangeDays.
  ///
  /// In ko, this message translates to:
  /// **'최근 {n}일'**
  String fRangeDays(String n);

  /// No description provided for @fRangeWeeks.
  ///
  /// In ko, this message translates to:
  /// **'최근 12주'**
  String get fRangeWeeks;

  /// No description provided for @fRangeMonths.
  ///
  /// In ko, this message translates to:
  /// **'최근 12개월'**
  String get fRangeMonths;

  /// No description provided for @fByPartner.
  ///
  /// In ko, this message translates to:
  /// **'파트너별 정산'**
  String get fByPartner;

  /// No description provided for @fByService.
  ///
  /// In ko, this message translates to:
  /// **'서비스별 매출'**
  String get fByService;

  /// No description provided for @fExportTitle.
  ///
  /// In ko, this message translates to:
  /// **'회계 자료 내려받기'**
  String get fExportTitle;

  /// No description provided for @fExportLedger.
  ///
  /// In ko, this message translates to:
  /// **'결제 원장 CSV'**
  String get fExportLedger;

  /// No description provided for @fExportSettlements.
  ///
  /// In ko, this message translates to:
  /// **'정산 내역 CSV'**
  String get fExportSettlements;

  /// No description provided for @fExportMonthly.
  ///
  /// In ko, this message translates to:
  /// **'월별 요약 CSV (세무사용)'**
  String get fExportMonthly;

  /// No description provided for @fDownload.
  ///
  /// In ko, this message translates to:
  /// **'CSV 내려받기'**
  String get fDownload;

  /// No description provided for @fDownloadWebOnly.
  ///
  /// In ko, this message translates to:
  /// **'CSV 내려받기는 웹 콘솔에서 할 수 있어요'**
  String get fDownloadWebOnly;

  /// No description provided for @fDownloadFailed.
  ///
  /// In ko, this message translates to:
  /// **'내려받지 못했어요'**
  String get fDownloadFailed;

  /// No description provided for @fNoRecords.
  ///
  /// In ko, this message translates to:
  /// **'이 기간에 기록이 없어요'**
  String get fNoRecords;

  /// No description provided for @fLoadFailed.
  ///
  /// In ko, this message translates to:
  /// **'재무 자료를 불러오지 못했어요'**
  String get fLoadFailed;

  /// No description provided for @fRetry.
  ///
  /// In ko, this message translates to:
  /// **'다시 시도'**
  String get fRetry;

  /// No description provided for @fColPartner.
  ///
  /// In ko, this message translates to:
  /// **'파트너'**
  String get fColPartner;

  /// No description provided for @fColJobs.
  ///
  /// In ko, this message translates to:
  /// **'건수'**
  String get fColJobs;

  /// No description provided for @fColSettled.
  ///
  /// In ko, this message translates to:
  /// **'정산 총액'**
  String get fColSettled;

  /// No description provided for @fColFee.
  ///
  /// In ko, this message translates to:
  /// **'수수료'**
  String get fColFee;

  /// No description provided for @fColNet.
  ///
  /// In ko, this message translates to:
  /// **'지급액'**
  String get fColNet;

  /// No description provided for @pEarnings.
  ///
  /// In ko, this message translates to:
  /// **'수입'**
  String get pEarnings;

  /// No description provided for @pNextPayout.
  ///
  /// In ko, this message translates to:
  /// **'다음 지급'**
  String get pNextPayout;

  /// No description provided for @pNextPayoutOn.
  ///
  /// In ko, this message translates to:
  /// **'{date} 지급 예정'**
  String pNextPayoutOn(String date);

  /// No description provided for @pNoPayout.
  ///
  /// In ko, this message translates to:
  /// **'예정된 지급이 없어요'**
  String get pNoPayout;

  /// No description provided for @pPendingTotal.
  ///
  /// In ko, this message translates to:
  /// **'지급 대기'**
  String get pPendingTotal;

  /// No description provided for @pPaidTotal.
  ///
  /// In ko, this message translates to:
  /// **'지급 완료'**
  String get pPaidTotal;

  /// No description provided for @pWeekly.
  ///
  /// In ko, this message translates to:
  /// **'주간'**
  String get pWeekly;

  /// No description provided for @pMonthly.
  ///
  /// In ko, this message translates to:
  /// **'월간'**
  String get pMonthly;

  /// No description provided for @proofHomes.
  ///
  /// In ko, this message translates to:
  /// **'이번 달 {count}집을 청소했어요'**
  String proofHomes(String count);

  /// No description provided for @proofRating.
  ///
  /// In ko, this message translates to:
  /// **'평균 평점 {rating}점 · 후기 {count}개'**
  String proofRating(String rating, String count);

  /// No description provided for @proofReviewsTitle.
  ///
  /// In ko, this message translates to:
  /// **'최근 후기'**
  String get proofReviewsTitle;

  /// No description provided for @rebookTitle.
  ///
  /// In ko, this message translates to:
  /// **'지난번 서비스를 다시 예약할까요?'**
  String get rebookTitle;

  /// No description provided for @rebookBody.
  ///
  /// In ko, this message translates to:
  /// **'{service} · 지난 방문 {date}'**
  String rebookBody(String service, String date);

  /// No description provided for @rebookButton.
  ///
  /// In ko, this message translates to:
  /// **'다시 예약하기'**
  String get rebookButton;

  /// No description provided for @seatsLeft.
  ///
  /// In ko, this message translates to:
  /// **'{count}자리 남음'**
  String seatsLeft(String count);

  /// No description provided for @reviewSheetTitle.
  ///
  /// In ko, this message translates to:
  /// **'이번 청소는 어떠셨나요?'**
  String get reviewSheetTitle;

  /// No description provided for @reviewPhotosAdd.
  ///
  /// In ko, this message translates to:
  /// **'사진 추가'**
  String get reviewPhotosAdd;

  /// No description provided for @reviewPhotosHint.
  ///
  /// In ko, this message translates to:
  /// **'사진은 최대 5장까지 올릴 수 있어요'**
  String get reviewPhotosHint;

  /// No description provided for @reviewSaved.
  ///
  /// In ko, this message translates to:
  /// **'후기를 남겨 주셔서 고마워요'**
  String get reviewSaved;

  /// No description provided for @reviewPhotoFailed.
  ///
  /// In ko, this message translates to:
  /// **'사진을 올리지 못했어요. 다시 시도해 주세요.'**
  String get reviewPhotoFailed;

  /// No description provided for @referralTitle.
  ///
  /// In ko, this message translates to:
  /// **'친구를 초대하면 쿠폰을 드려요'**
  String get referralTitle;

  /// No description provided for @referralBody.
  ///
  /// In ko, this message translates to:
  /// **'친구가 첫 예약을 마치면 두 분 모두 {amount} 쿠폰을 받아요'**
  String referralBody(String amount);

  /// No description provided for @referralCopy.
  ///
  /// In ko, this message translates to:
  /// **'코드 복사'**
  String get referralCopy;

  /// No description provided for @referralCopied.
  ///
  /// In ko, this message translates to:
  /// **'추천 코드를 복사했어요'**
  String get referralCopied;

  /// No description provided for @referralClaimTitle.
  ///
  /// In ko, this message translates to:
  /// **'추천 코드가 있나요?'**
  String get referralClaimTitle;

  /// No description provided for @referralClaimField.
  ///
  /// In ko, this message translates to:
  /// **'추천 코드 입력'**
  String get referralClaimField;

  /// No description provided for @referralClaimButton.
  ///
  /// In ko, this message translates to:
  /// **'등록'**
  String get referralClaimButton;

  /// No description provided for @referralClaimed.
  ///
  /// In ko, this message translates to:
  /// **'추천 코드가 등록됐어요'**
  String get referralClaimed;

  /// No description provided for @referralStats.
  ///
  /// In ko, this message translates to:
  /// **'초대 {invited}명 · 보상 {rewarded}건'**
  String referralStats(String invited, String rewarded);

  /// No description provided for @err_self_referral.
  ///
  /// In ko, this message translates to:
  /// **'내 추천 코드는 쓸 수 없어요'**
  String get err_self_referral;

  /// No description provided for @err_referee_already_booked.
  ///
  /// In ko, this message translates to:
  /// **'예약 이후에는 추천 코드를 등록할 수 없어요'**
  String get err_referee_already_booked;

  /// No description provided for @err_already_referred.
  ///
  /// In ko, this message translates to:
  /// **'이미 추천 코드를 등록했어요'**
  String get err_already_referred;

  /// No description provided for @err_invalid_referral_code.
  ///
  /// In ko, this message translates to:
  /// **'추천 코드를 확인해 주세요'**
  String get err_invalid_referral_code;

  /// No description provided for @err_referral_disabled.
  ///
  /// In ko, this message translates to:
  /// **'지금은 친구 추천을 받지 않아요'**
  String get err_referral_disabled;

  /// No description provided for @err_invalid_photos.
  ///
  /// In ko, this message translates to:
  /// **'사진은 이 앱에서 올린 파일만 첨부할 수 있어요'**
  String get err_invalid_photos;

  /// No description provided for @welcomeOfferTitle.
  ///
  /// In ko, this message translates to:
  /// **'첫 예약 할인'**
  String get welcomeOfferTitle;

  /// No description provided for @welcomeOfferBody.
  ///
  /// In ko, this message translates to:
  /// **'신규 고객의 첫 예약에 자동으로 적용돼요. 쿠폰과는 중복되지 않아요.'**
  String get welcomeOfferBody;

  /// No description provided for @offerKindAmount.
  ///
  /// In ko, this message translates to:
  /// **'정액(원)'**
  String get offerKindAmount;

  /// No description provided for @offerKindPercent.
  ///
  /// In ko, this message translates to:
  /// **'정률(%)'**
  String get offerKindPercent;

  /// No description provided for @offerValue.
  ///
  /// In ko, this message translates to:
  /// **'할인 값'**
  String get offerValue;

  /// No description provided for @offerEnabled.
  ///
  /// In ko, this message translates to:
  /// **'사용'**
  String get offerEnabled;

  /// No description provided for @offerSaved.
  ///
  /// In ko, this message translates to:
  /// **'저장했어요'**
  String get offerSaved;

  /// No description provided for @referralSettingsTitle.
  ///
  /// In ko, this message translates to:
  /// **'친구 추천 보상'**
  String get referralSettingsTitle;

  /// No description provided for @referralSettingsBody.
  ///
  /// In ko, this message translates to:
  /// **'친구가 첫 예약을 완료하고 결제까지 끝나면 지급돼요. 본인 추천, 같은 번호 중복은 막아요.'**
  String get referralSettingsBody;

  /// No description provided for @referralRewardAmount.
  ///
  /// In ko, this message translates to:
  /// **'보상 금액(원)'**
  String get referralRewardAmount;

  /// No description provided for @reviewsModerationTitle.
  ///
  /// In ko, this message translates to:
  /// **'후기 관리'**
  String get reviewsModerationTitle;

  /// No description provided for @reviewHide.
  ///
  /// In ko, this message translates to:
  /// **'숨기기'**
  String get reviewHide;

  /// No description provided for @reviewShow.
  ///
  /// In ko, this message translates to:
  /// **'다시 보이기'**
  String get reviewShow;

  /// No description provided for @reviewHiddenTag.
  ///
  /// In ko, this message translates to:
  /// **'숨김'**
  String get reviewHiddenTag;

  /// No description provided for @growthAverageRating.
  ///
  /// In ko, this message translates to:
  /// **'평균 평점'**
  String get growthAverageRating;

  /// No description provided for @growthReviewCount.
  ///
  /// In ko, this message translates to:
  /// **'후기 {count}개'**
  String growthReviewCount(String count);

  /// No description provided for @growthReferralConversion.
  ///
  /// In ko, this message translates to:
  /// **'친구 추천 전환'**
  String get growthReferralConversion;

  /// No description provided for @growthTab.
  ///
  /// In ko, this message translates to:
  /// **'성장'**
  String get growthTab;

  /// No description provided for @growthReferralValue.
  ///
  /// In ko, this message translates to:
  /// **'{rewarded}/{invited}명'**
  String growthReferralValue(String rewarded, String invited);

  /// No description provided for @guestReasonQuote.
  ///
  /// In ko, this message translates to:
  /// **'견적을 저장하고 예약하려면 로그인하세요'**
  String get guestReasonQuote;

  /// No description provided for @guestReasonBook.
  ///
  /// In ko, this message translates to:
  /// **'예약을 확정하려면 로그인하세요'**
  String get guestReasonBook;

  /// No description provided for @guestReasonChat.
  ///
  /// In ko, this message translates to:
  /// **'상담원과 대화하려면 로그인하세요'**
  String get guestReasonChat;

  /// No description provided for @guestReasonAccount.
  ///
  /// In ko, this message translates to:
  /// **'내 쿠폰·포인트·예약은 로그인 후 볼 수 있어요'**
  String get guestReasonAccount;

  /// No description provided for @guestAccountHint.
  ///
  /// In ko, this message translates to:
  /// **'로그인하면 확인할 수 있어요'**
  String get guestAccountHint;

  /// No description provided for @guestPriceLine.
  ///
  /// In ko, this message translates to:
  /// **'예상 금액 {amount} · 가입 없이 확인한 견적이에요'**
  String guestPriceLine(String amount);

  /// No description provided for @guestPeakNote.
  ///
  /// In ko, this message translates to:
  /// **'방문 시간대에 따라 피크 요금이 더해질 수 있어요'**
  String get guestPeakNote;

  /// No description provided for @guestBookWithQuote.
  ///
  /// In ko, this message translates to:
  /// **'이 견적으로 예약하기'**
  String get guestBookWithQuote;

  /// No description provided for @guestSeePrices.
  ///
  /// In ko, this message translates to:
  /// **'가입 없이 가격 확인'**
  String get guestSeePrices;

  /// No description provided for @guestFlowTitle.
  ///
  /// In ko, this message translates to:
  /// **'예약 후 이렇게 진행돼요'**
  String get guestFlowTitle;

  /// No description provided for @guestFlowQuote.
  ///
  /// In ko, this message translates to:
  /// **'견적'**
  String get guestFlowQuote;

  /// No description provided for @guestFlowQuoteBody.
  ///
  /// In ko, this message translates to:
  /// **'집 조건을 알려주면 가격을 바로 보여드려요'**
  String get guestFlowQuoteBody;

  /// No description provided for @guestFlowConfirm.
  ///
  /// In ko, this message translates to:
  /// **'예약 확정'**
  String get guestFlowConfirm;

  /// No description provided for @guestFlowConfirmBody.
  ///
  /// In ko, this message translates to:
  /// **'날짜와 시간을 고르면 예약이 확정돼요'**
  String get guestFlowConfirmBody;

  /// No description provided for @guestFlowVisit.
  ///
  /// In ko, this message translates to:
  /// **'방문'**
  String get guestFlowVisit;

  /// No description provided for @guestFlowVisitBody.
  ///
  /// In ko, this message translates to:
  /// **'약속한 시간에 담당 전문가가 방문해요'**
  String get guestFlowVisitBody;

  /// No description provided for @guestFlowDone.
  ///
  /// In ko, this message translates to:
  /// **'완료·리뷰'**
  String get guestFlowDone;

  /// No description provided for @guestFlowDoneBody.
  ///
  /// In ko, this message translates to:
  /// **'작업 사진을 확인하고 후기를 남길 수 있어요'**
  String get guestFlowDoneBody;

  /// No description provided for @guestFirstQuoteCta.
  ///
  /// In ko, this message translates to:
  /// **'첫 청소 견적 보기'**
  String get guestFirstQuoteCta;

  /// No description provided for @guestFaqTitle.
  ///
  /// In ko, this message translates to:
  /// **'자주 묻는 질문'**
  String get guestFaqTitle;

  /// No description provided for @guestChatCta.
  ///
  /// In ko, this message translates to:
  /// **'상담원과 대화하기 (로그인 필요)'**
  String get guestChatCta;

  /// No description provided for @welcomeOfferLine.
  ///
  /// In ko, this message translates to:
  /// **'첫 예약 {value} 할인 · 가입 후 첫 예약 1회 · 발급일로부터 {days}일'**
  String welcomeOfferLine(String value, String days);

  /// No description provided for @referralOfferLine.
  ///
  /// In ko, this message translates to:
  /// **'친구 초대 시 둘 다 {amount}'**
  String referralOfferLine(String amount);

  /// No description provided for @hgMoveQuestion.
  ///
  /// In ko, this message translates to:
  /// **'어떤 집으로 입주하시나요?'**
  String get hgMoveQuestion;

  /// No description provided for @hgNewBuild.
  ///
  /// In ko, this message translates to:
  /// **'신축'**
  String get hgNewBuild;

  /// No description provided for @hgNewBuildBody.
  ///
  /// In ko, this message translates to:
  /// **'새로 지은 집 · 입주 청소'**
  String get hgNewBuildBody;

  /// No description provided for @hgOldBuild.
  ///
  /// In ko, this message translates to:
  /// **'구축'**
  String get hgOldBuild;

  /// No description provided for @hgOldBuildBody.
  ///
  /// In ko, this message translates to:
  /// **'오래된 집 · 이사 청소'**
  String get hgOldBuildBody;

  /// No description provided for @hgSizeQuestion.
  ///
  /// In ko, this message translates to:
  /// **'집 크기는 어떻게 되나요?'**
  String get hgSizeQuestion;

  /// No description provided for @hgHomeOneTwo.
  ///
  /// In ko, this message translates to:
  /// **'원룸·투룸'**
  String get hgHomeOneTwo;

  /// No description provided for @hgHomeApartment.
  ///
  /// In ko, this message translates to:
  /// **'아파트'**
  String get hgHomeApartment;

  /// No description provided for @hgHomeVilla.
  ///
  /// In ko, this message translates to:
  /// **'빌라·주택'**
  String get hgHomeVilla;

  /// No description provided for @hgEstimateOnly.
  ///
  /// In ko, this message translates to:
  /// **'예상 견적'**
  String get hgEstimateOnly;

  /// No description provided for @hgEstimateNote.
  ///
  /// In ko, this message translates to:
  /// **'가격은 예상 견적이에요. 상담 후 확정 견적을 드려요.'**
  String get hgEstimateNote;

  /// No description provided for @hgFloorTitle.
  ///
  /// In ko, this message translates to:
  /// **'몇 층인가요?'**
  String get hgFloorTitle;

  /// No description provided for @hgFloorLow.
  ///
  /// In ko, this message translates to:
  /// **'1~2층'**
  String get hgFloorLow;

  /// No description provided for @hgFloorHigh.
  ///
  /// In ko, this message translates to:
  /// **'3층 이상'**
  String get hgFloorHigh;

  /// No description provided for @hgAddressAlias.
  ///
  /// In ko, this message translates to:
  /// **'주소 별칭'**
  String get hgAddressAlias;

  /// No description provided for @inboxSummaryTitle.
  ///
  /// In ko, this message translates to:
  /// **'예약 요약'**
  String get inboxSummaryTitle;

  /// No description provided for @inboxSummaryService.
  ///
  /// In ko, this message translates to:
  /// **'서비스'**
  String get inboxSummaryService;

  /// No description provided for @inboxSummaryVisit.
  ///
  /// In ko, this message translates to:
  /// **'방문 일시'**
  String get inboxSummaryVisit;

  /// No description provided for @inboxSummaryAddress.
  ///
  /// In ko, this message translates to:
  /// **'주소'**
  String get inboxSummaryAddress;

  /// No description provided for @inboxSummaryAmount.
  ///
  /// In ko, this message translates to:
  /// **'금액'**
  String get inboxSummaryAmount;

  /// No description provided for @inboxSummaryStatus.
  ///
  /// In ko, this message translates to:
  /// **'상태'**
  String get inboxSummaryStatus;

  /// No description provided for @inboxSummaryCustomer.
  ///
  /// In ko, this message translates to:
  /// **'고객'**
  String get inboxSummaryCustomer;

  /// No description provided for @inboxSummaryNoBooking.
  ///
  /// In ko, this message translates to:
  /// **'예약 정보를 불러오지 못했어요'**
  String get inboxSummaryNoBooking;

  /// No description provided for @quoteSentEntry.
  ///
  /// In ko, this message translates to:
  /// **'견적 발송됨 · {amount} · {time}'**
  String quoteSentEntry(String amount, String time);

  /// No description provided for @quoteResend.
  ///
  /// In ko, this message translates to:
  /// **'재발송'**
  String get quoteResend;

  /// No description provided for @quoteRevise.
  ///
  /// In ko, this message translates to:
  /// **'수정'**
  String get quoteRevise;

  /// No description provided for @quoteResent.
  ///
  /// In ko, this message translates to:
  /// **'견적을 다시 보냈어요'**
  String get quoteResent;

  /// No description provided for @quoteSentChip.
  ///
  /// In ko, this message translates to:
  /// **'견적 발송'**
  String get quoteSentChip;

  /// No description provided for @legalCopyright.
  ///
  /// In ko, this message translates to:
  /// **'다해 소프트웨어 © 2026 Eric Wijesinghe. All rights reserved.'**
  String get legalCopyright;

  /// No description provided for @lgiTitle.
  ///
  /// In ko, this message translates to:
  /// **'약관·방침 문서함'**
  String get lgiTitle;

  /// No description provided for @lgiIntro.
  ///
  /// In ko, this message translates to:
  /// **'이 나라에 맞춰 준비된 약관과 개인정보처리방침이에요. 새 문구는 여기에 먼저 오고, 게시를 눌러야 고객에게 적용돼요.'**
  String get lgiIntro;

  /// No description provided for @lgiPublished.
  ///
  /// In ko, this message translates to:
  /// **'게시됨 · {version} · {date}'**
  String lgiPublished(String version, String date);

  /// No description provided for @lgiNotPublished.
  ///
  /// In ko, this message translates to:
  /// **'아직 게시하지 않았어요'**
  String get lgiNotPublished;

  /// No description provided for @lgiPending.
  ///
  /// In ko, this message translates to:
  /// **'새 문구'**
  String get lgiPending;

  /// No description provided for @lgiPreview.
  ///
  /// In ko, this message translates to:
  /// **'미리보기'**
  String get lgiPreview;

  /// No description provided for @lgiVersions.
  ///
  /// In ko, this message translates to:
  /// **'게시 기록'**
  String get lgiVersions;

  /// No description provided for @lgiNoVersions.
  ///
  /// In ko, this message translates to:
  /// **'게시된 버전이 없어요.'**
  String get lgiNoVersions;

  /// No description provided for @lgiPublish.
  ///
  /// In ko, this message translates to:
  /// **'게시'**
  String get lgiPublish;

  /// No description provided for @lgiPublishAsk.
  ///
  /// In ko, this message translates to:
  /// **'{title} {version} 버전을 게시할까요? 게시하면 바로 적용돼요.'**
  String lgiPublishAsk(String title, String version);

  /// No description provided for @lgiReconsent.
  ///
  /// In ko, this message translates to:
  /// **'이 버전을 게시하면 고객에게 다시 동의를 받아요.'**
  String get lgiReconsent;

  /// No description provided for @lgiPublishedDone.
  ///
  /// In ko, this message translates to:
  /// **'게시했어요.'**
  String get lgiPublishedDone;

  /// No description provided for @locUseCurrent.
  ///
  /// In ko, this message translates to:
  /// **'현재 위치로 찾기'**
  String get locUseCurrent;

  /// No description provided for @locConsentTitle.
  ///
  /// In ko, this message translates to:
  /// **'위치기반서비스 이용약관 동의'**
  String get locConsentTitle;

  /// No description provided for @locConsentBody.
  ///
  /// In ko, this message translates to:
  /// **'현재 위치로 주소를 찾으려면 위치기반서비스 이용약관에 동의해 주세요. 위치는 \'현재 위치로 찾기\'를 누를 때 한 번만 확인하고, 주소를 제안하는 데만 써요. 위치 좌표는 서버에 저장하지 않아요. 동의는 동의 관리에서 언제든지 철회할 수 있어요.'**
  String get locConsentBody;

  /// No description provided for @locConsentAgree.
  ///
  /// In ko, this message translates to:
  /// **'동의하고 계속'**
  String get locConsentAgree;

  /// No description provided for @locSuggestionTitle.
  ///
  /// In ko, this message translates to:
  /// **'이 주소가 맞나요?'**
  String get locSuggestionTitle;

  /// No description provided for @locUseAddress.
  ///
  /// In ko, this message translates to:
  /// **'이 주소 사용'**
  String get locUseAddress;

  /// No description provided for @locDenied.
  ///
  /// In ko, this message translates to:
  /// **'위치 권한이 없어요. 주소를 직접 입력해 주세요.'**
  String get locDenied;

  /// No description provided for @locServicesOff.
  ///
  /// In ko, this message translates to:
  /// **'기기의 위치 서비스가 꺼져 있어요. 주소를 직접 입력해 주세요.'**
  String get locServicesOff;

  /// No description provided for @locTimeout.
  ///
  /// In ko, this message translates to:
  /// **'위치를 확인하는 데 시간이 너무 오래 걸려요. 주소를 직접 입력해 주세요.'**
  String get locTimeout;

  /// No description provided for @locNoAddress.
  ///
  /// In ko, this message translates to:
  /// **'현재 위치의 주소를 찾지 못했어요. 주소를 직접 입력해 주세요.'**
  String get locNoAddress;

  /// No description provided for @uMaintenanceTitle.
  ///
  /// In ko, this message translates to:
  /// **'점검 중이에요'**
  String get uMaintenanceTitle;

  /// No description provided for @uMaintenanceBody.
  ///
  /// In ko, this message translates to:
  /// **'더 나은 서비스를 위해 점검하고 있어요. 잠시 후 다시 열어 주세요.'**
  String get uMaintenanceBody;

  /// No description provided for @uMaintenanceBookingPaused.
  ///
  /// In ko, this message translates to:
  /// **'점검 중에는 새 예약을 받지 않아요.'**
  String get uMaintenanceBookingPaused;

  /// No description provided for @cmTab.
  ///
  /// In ko, this message translates to:
  /// **'캠페인'**
  String get cmTab;

  /// No description provided for @cmNew.
  ///
  /// In ko, this message translates to:
  /// **'새 캠페인'**
  String get cmNew;

  /// No description provided for @cmAudience.
  ///
  /// In ko, this message translates to:
  /// **'대상 고객'**
  String get cmAudience;

  /// No description provided for @cmSegAll.
  ///
  /// In ko, this message translates to:
  /// **'전체 고객'**
  String get cmSegAll;

  /// No description provided for @cmSegNever.
  ///
  /// In ko, this message translates to:
  /// **'예약 이력 없음'**
  String get cmSegNever;

  /// No description provided for @cmSegLapsed.
  ///
  /// In ko, this message translates to:
  /// **'마지막 예약 {days}일 이상 전'**
  String cmSegLapsed(String days);

  /// No description provided for @cmDays.
  ///
  /// In ko, this message translates to:
  /// **'일 수'**
  String get cmDays;

  /// No description provided for @cmConsentCount.
  ///
  /// In ko, this message translates to:
  /// **'전체 {total}명 중 마케팅 동의 {consented}명'**
  String cmConsentCount(String total, String consented);

  /// No description provided for @cmChannel.
  ///
  /// In ko, this message translates to:
  /// **'발송 채널'**
  String get cmChannel;

  /// No description provided for @cmPush.
  ///
  /// In ko, this message translates to:
  /// **'앱 푸시'**
  String get cmPush;

  /// No description provided for @cmSms.
  ///
  /// In ko, this message translates to:
  /// **'문자(SMS)'**
  String get cmSms;

  /// No description provided for @cmTitle.
  ///
  /// In ko, this message translates to:
  /// **'제목'**
  String get cmTitle;

  /// No description provided for @cmBody.
  ///
  /// In ko, this message translates to:
  /// **'내용'**
  String get cmBody;

  /// No description provided for @cmOptout.
  ///
  /// In ko, this message translates to:
  /// **'수신거부 번호 (080)'**
  String get cmOptout;

  /// No description provided for @cmPreview.
  ///
  /// In ko, this message translates to:
  /// **'미리보기'**
  String get cmPreview;

  /// No description provided for @cmSchedule.
  ///
  /// In ko, this message translates to:
  /// **'발송 시각'**
  String get cmSchedule;

  /// No description provided for @cmSendNow.
  ///
  /// In ko, this message translates to:
  /// **'바로 발송'**
  String get cmSendNow;

  /// No description provided for @cmTestSend.
  ///
  /// In ko, this message translates to:
  /// **'내 번호로 테스트 발송'**
  String get cmTestSend;

  /// No description provided for @cmCreate.
  ///
  /// In ko, this message translates to:
  /// **'캠페인 저장'**
  String get cmCreate;

  /// No description provided for @cmNeedOptout.
  ///
  /// In ko, this message translates to:
  /// **'문자 발송에는 080 수신거부 번호가 필요해요'**
  String get cmNeedOptout;

  /// No description provided for @cmLog.
  ///
  /// In ko, this message translates to:
  /// **'발송 기록'**
  String get cmLog;

  /// No description provided for @cmStatSent.
  ///
  /// In ko, this message translates to:
  /// **'발송 {count}'**
  String cmStatSent(String count);

  /// No description provided for @cmStatSkipped.
  ///
  /// In ko, this message translates to:
  /// **'동의 없음 {count}'**
  String cmStatSkipped(String count);

  /// No description provided for @cmStatFailed.
  ///
  /// In ko, this message translates to:
  /// **'실패 {count}'**
  String cmStatFailed(String count);

  /// No description provided for @cmSaved.
  ///
  /// In ko, this message translates to:
  /// **'캠페인을 만들었어요'**
  String get cmSaved;

  /// No description provided for @anFunnel.
  ///
  /// In ko, this message translates to:
  /// **'가입 후 퍼널 (최근 {days}일)'**
  String anFunnel(String days);

  /// No description provided for @anInstalls.
  ///
  /// In ko, this message translates to:
  /// **'앱 실행 (동의)'**
  String get anInstalls;

  /// No description provided for @anSignedUp.
  ///
  /// In ko, this message translates to:
  /// **'가입'**
  String get anSignedUp;

  /// No description provided for @anQuoted.
  ///
  /// In ko, this message translates to:
  /// **'견적 요청'**
  String get anQuoted;

  /// No description provided for @anBooked.
  ///
  /// In ko, this message translates to:
  /// **'예약'**
  String get anBooked;

  /// No description provided for @anPaid.
  ///
  /// In ko, this message translates to:
  /// **'결제'**
  String get anPaid;

  /// No description provided for @anRepeat.
  ///
  /// In ko, this message translates to:
  /// **'재구매 (2회 이상)'**
  String get anRepeat;

  /// No description provided for @anCohorts.
  ///
  /// In ko, this message translates to:
  /// **'주간 코호트 (가입 주 기준 예약률)'**
  String get anCohorts;

  /// No description provided for @anCohortSize.
  ///
  /// In ko, this message translates to:
  /// **'가입 {count}'**
  String anCohortSize(String count);

  /// No description provided for @anWeekAfter.
  ///
  /// In ko, this message translates to:
  /// **'{n}주 후 예약'**
  String anWeekAfter(String n);

  /// No description provided for @err_gateway_has_refundable_payments.
  ///
  /// In ko, this message translates to:
  /// **'이 결제사로 받은 결제 중 아직 환불할 수 있는 결제(결제 후 1년 이내)가 있어 연결을 끊을 수 없어요. 연결을 끊으면 그 환불이 실패해요. 새 결제만 멈추려면 토스페이먼츠는 사용을 끄고, PortOne은 채널 키 칸을 지우세요.'**
  String get err_gateway_has_refundable_payments;

  /// No description provided for @err_gateway_account_changed.
  ///
  /// In ko, this message translates to:
  /// **'이 결제사로 받은 결제, 저장된 카드나 남은 환불이 아직 지금 계정(PortOne 상점, 토스페이먼츠 MID)에 있어서 다른 계정으로 바꿀 수 없어요. 바꾸면 그 조회와 환불이 새 계정으로 가서 실패해요. 같은 계정에서 새로 받은 키로 바꾸는 건 돼요.'**
  String get err_gateway_account_changed;

  /// No description provided for @oRuleTestChannel.
  ///
  /// In ko, this message translates to:
  /// **'PortOne 테스트 채널로 들어온 결제'**
  String get oRuleTestChannel;

  /// No description provided for @oCheckTestChannel.
  ///
  /// In ko, this message translates to:
  /// **'PortOne 테스트 채널 결제'**
  String get oCheckTestChannel;

  /// No description provided for @oActTestChannel.
  ///
  /// In ko, this message translates to:
  /// **'PortOne 테스트 채널로 결제나 카드 저장이 들어왔어요. 실제 돈은 오가지 않았어요. 이 서버의 키가 아닌 테스트 채널로 들어온 건은 거절해서 예약되지 않았어요. 테스트 키로 시험 중이면 괜찮아요. 운영 중이라면 설정 > 결제 (PortOne)의 채널 키가 라이브 채널 키인지 확인하고, PortOne 관리자 화면에서 이 상점의 테스트 채널을 삭제한 뒤, 테스트 결제 내역에서 그 결제를 찾아 예약을 고객과 다시 확인하세요.'**
  String get oActTestChannel;

  /// No description provided for @cSetupAwsAuto.
  ///
  /// In ko, this message translates to:
  /// **'AWS S3 (자동)'**
  String get cSetupAwsAuto;

  /// No description provided for @cSetupNoInstanceRole.
  ///
  /// In ko, this message translates to:
  /// **'서버 역할로 AWS 저장소에 접속하지 못했어요. AWS 템플릿으로 만든 서버인지, AWS 관리자가 launch.sh --admin 을 한 번 다시 실행했는지 확인하세요.'**
  String get cSetupNoInstanceRole;

  /// No description provided for @srTitle.
  ///
  /// In ko, this message translates to:
  /// **'복구'**
  String get srTitle;

  /// No description provided for @srRollbackBody.
  ///
  /// In ko, this message translates to:
  /// **'업데이트 뒤에 문제가 생기면 바로 전 버전으로 돌아가요. 먼저 백업하고, 데이터는 그대로예요. 토스 결과를 기다리는 정산이 있으면 되돌리지 않아요. 되돌린 뒤에는 새 버전이 나올 때까지 자동 업데이트가 그 버전을 다시 올리지 않아요. 사장님 코드와 서버 승인 코드가 필요해요.'**
  String get srRollbackBody;

  /// No description provided for @srRollbackButton.
  ///
  /// In ko, this message translates to:
  /// **'이전 버전으로 되돌리기'**
  String get srRollbackButton;

  /// No description provided for @srRollbackConfirm.
  ///
  /// In ko, this message translates to:
  /// **'이전 버전으로 되돌릴까요? 몇 분 동안 서비스가 다시 시작돼요.'**
  String get srRollbackConfirm;

  /// No description provided for @srRunning.
  ///
  /// In ko, this message translates to:
  /// **'진행 중이에요. 이 화면을 닫아도 서버에서 계속돼요.'**
  String get srRunning;

  /// No description provided for @srRollbackDone.
  ///
  /// In ko, this message translates to:
  /// **'이전 버전으로 되돌렸어요. 새 버전이 나올 때까지 자동 업데이트는 이 버전을 지켜요.'**
  String get srRollbackDone;

  /// No description provided for @srApprovalCancelled.
  ///
  /// In ko, this message translates to:
  /// **'서버 승인 코드를 넣지 않아서 되돌리지 않았어요. 기다리던 작업은 10분 뒤에 저절로 취소돼요.'**
  String get srApprovalCancelled;

  /// No description provided for @srApprovalNoSummary.
  ///
  /// In ko, this message translates to:
  /// **'서버가 보낸 요약이 되돌리기가 아니어서 승인 코드를 보내지 않았어요. 아래 최근 작업을 확인해 주세요.'**
  String get srApprovalNoSummary;

  /// No description provided for @srStillRunning.
  ///
  /// In ko, this message translates to:
  /// **'아직 진행 중이에요. 결과는 아래 최근 작업에서 보세요.'**
  String get srStillRunning;

  /// No description provided for @srOldTools.
  ///
  /// In ko, this message translates to:
  /// **'서버의 관리 도구가 예전 버전이라 이 작업을 몰라요. 설치 줄을 한 번 다시 실행하세요 (안내서 10 C-5).'**
  String get srOldTools;

  /// No description provided for @srFailed.
  ///
  /// In ko, this message translates to:
  /// **'되돌리지 못했어요: {reason}'**
  String srFailed(String reason);

  /// No description provided for @srKeysTitle.
  ///
  /// In ko, this message translates to:
  /// **'비밀 키 사본 내려받기'**
  String get srKeysTitle;

  /// No description provided for @srKeysBody.
  ///
  /// In ko, this message translates to:
  /// **'서버를 잃어도 외부 백업을 풀 수 있게, 서버의 비밀 키를 비밀번호로 잠근 파일을 내려받아요. 파일과 비밀번호는 서버 밖에 따로 보관하세요. 만든 파일은 한 번만 내려받을 수 있어요.'**
  String get srKeysBody;

  /// No description provided for @srKeysPass.
  ///
  /// In ko, this message translates to:
  /// **'잠금 비밀번호 (12자 이상)'**
  String get srKeysPass;

  /// No description provided for @srKeysPassAgain.
  ///
  /// In ko, this message translates to:
  /// **'잠금 비밀번호 한 번 더'**
  String get srKeysPassAgain;

  /// No description provided for @srKeysPassShort.
  ///
  /// In ko, this message translates to:
  /// **'12자 이상 입력하세요'**
  String get srKeysPassShort;

  /// No description provided for @srKeysPassMismatch.
  ///
  /// In ko, this message translates to:
  /// **'두 비밀번호가 달라요'**
  String get srKeysPassMismatch;

  /// No description provided for @srKeysButton.
  ///
  /// In ko, this message translates to:
  /// **'만들고 내려받기'**
  String get srKeysButton;

  /// No description provided for @srKeysRunning.
  ///
  /// In ko, this message translates to:
  /// **'비밀 키 사본을 만들고 있어요'**
  String get srKeysRunning;

  /// No description provided for @srKeysDone.
  ///
  /// In ko, this message translates to:
  /// **'서버 밖에 보관했다고 기록했어요.'**
  String get srKeysDone;

  /// No description provided for @srKeysKept.
  ///
  /// In ko, this message translates to:
  /// **'서버 밖에 보관했어요'**
  String get srKeysKept;

  /// No description provided for @srKeysKeptConfirm.
  ///
  /// In ko, this message translates to:
  /// **'내려받은 파일을 USB 나 비밀번호 관리자처럼 서버 밖에 옮겨 두었고, 비밀번호도 따로 적어 두었나요? 그래야 서버를 잃어도 백업을 풀 수 있어요.'**
  String get srKeysKeptConfirm;

  /// No description provided for @srKeysNotKept.
  ///
  /// In ko, this message translates to:
  /// **'내려받았어요. 서버 밖 보관은 아직 기록하지 않았어요: 옮겨 둔 뒤 사본을 다시 만들어 확인해 주세요.'**
  String get srKeysNotKept;

  /// No description provided for @srKeysSaveFailed.
  ///
  /// In ko, this message translates to:
  /// **'파일을 저장하지 못했어요. 사본을 다시 만들어 주세요.'**
  String get srKeysSaveFailed;

  /// No description provided for @srKeysFailed.
  ///
  /// In ko, this message translates to:
  /// **'사본을 만들지 못했어요: {reason}'**
  String srKeysFailed(String reason);

  /// No description provided for @srKindRollback.
  ///
  /// In ko, this message translates to:
  /// **'이전 버전으로 되돌리기'**
  String get srKindRollback;

  /// No description provided for @srKindKeysBackup.
  ///
  /// In ko, this message translates to:
  /// **'비밀 키 사본'**
  String get srKindKeysBackup;

  /// No description provided for @srKindKeysConfirm.
  ///
  /// In ko, this message translates to:
  /// **'비밀 키 사본 보관 기록'**
  String get srKindKeysConfirm;

  /// No description provided for @ntNavLabel.
  ///
  /// In ko, this message translates to:
  /// **'알림 문구'**
  String get ntNavLabel;

  /// No description provided for @ntIntro.
  ///
  /// In ko, this message translates to:
  /// **'고객과 청소팀이 앱 알림과 알림함에서 보는 문구를 바꿀 수 있어요. 비워 두면 기본 문구를 써요.'**
  String get ntIntro;

  /// No description provided for @ntLangKo.
  ///
  /// In ko, this message translates to:
  /// **'한국어'**
  String get ntLangKo;

  /// No description provided for @ntLangEn.
  ///
  /// In ko, this message translates to:
  /// **'영어'**
  String get ntLangEn;

  /// No description provided for @ntBuiltIn.
  ///
  /// In ko, this message translates to:
  /// **'기본 문구'**
  String get ntBuiltIn;

  /// No description provided for @ntUsingCustom.
  ///
  /// In ko, this message translates to:
  /// **'직접 고친 문구를 쓰고 있어요'**
  String get ntUsingCustom;

  /// No description provided for @ntUsingBuiltIn.
  ///
  /// In ko, this message translates to:
  /// **'기본 문구를 쓰고 있어요'**
  String get ntUsingBuiltIn;

  /// No description provided for @ntVars.
  ///
  /// In ko, this message translates to:
  /// **'넣을 수 있는 값: {names}'**
  String ntVars(String names);

  /// No description provided for @ntTitleField.
  ///
  /// In ko, this message translates to:
  /// **'제목'**
  String get ntTitleField;

  /// No description provided for @ntBodyField.
  ///
  /// In ko, this message translates to:
  /// **'내용'**
  String get ntBodyField;

  /// No description provided for @ntPreview.
  ///
  /// In ko, this message translates to:
  /// **'미리 보기'**
  String get ntPreview;

  /// No description provided for @ntPreviewResult.
  ///
  /// In ko, this message translates to:
  /// **'이렇게 보여요'**
  String get ntPreviewResult;

  /// No description provided for @ntSave.
  ///
  /// In ko, this message translates to:
  /// **'저장'**
  String get ntSave;

  /// No description provided for @ntRestore.
  ///
  /// In ko, this message translates to:
  /// **'기본 문구로 되돌리기'**
  String get ntRestore;

  /// No description provided for @ntRestored.
  ///
  /// In ko, this message translates to:
  /// **'기본 문구로 되돌렸어요'**
  String get ntRestored;

  /// No description provided for @ntErrVar.
  ///
  /// In ko, this message translates to:
  /// **'허용되지 않은 값이 들어 있어요. 중괄호 안에는 위에 적힌 값만 넣어 주세요.'**
  String get ntErrVar;

  /// No description provided for @ntErrBraces.
  ///
  /// In ko, this message translates to:
  /// **'중괄호가 짝이 맞지 않아요.'**
  String get ntErrBraces;

  /// No description provided for @ntErrEmpty.
  ///
  /// In ko, this message translates to:
  /// **'제목과 내용을 모두 입력해 주세요.'**
  String get ntErrEmpty;

  /// No description provided for @ntErrLong.
  ///
  /// In ko, this message translates to:
  /// **'글자 수가 너무 많아요. 제목은 40자, 내용은 120자까지예요.'**
  String get ntErrLong;

  /// No description provided for @ntErrChars.
  ///
  /// In ko, this message translates to:
  /// **'줄바꿈이나 조절 문자는 넣을 수 없어요.'**
  String get ntErrChars;

  /// No description provided for @unit_mattress.
  ///
  /// In ko, this message translates to:
  /// **'매트리스'**
  String get unit_mattress;

  /// No description provided for @unitShort_mattress.
  ///
  /// In ko, this message translates to:
  /// **'매트리스'**
  String get unitShort_mattress;

  /// No description provided for @svc_whole_home.
  ///
  /// In ko, this message translates to:
  /// **'집 전체 청소'**
  String get svc_whole_home;

  /// No description provided for @svcShort_whole_home.
  ///
  /// In ko, this message translates to:
  /// **'집 전체'**
  String get svcShort_whole_home;

  /// No description provided for @svcShort_window.
  ///
  /// In ko, this message translates to:
  /// **'창문'**
  String get svcShort_window;

  /// No description provided for @svcShort_disinfection.
  ///
  /// In ko, this message translates to:
  /// **'방역·소독'**
  String get svcShort_disinfection;

  /// No description provided for @svcNote_studio_limit.
  ///
  /// In ko, this message translates to:
  /// **'※ 10평을 넘는 집은 원룸 청소를 예약할 수 없어요. 상담으로 맞는 서비스를 안내해 드려요.'**
  String get svcNote_studio_limit;

  /// No description provided for @cOps.
  ///
  /// In ko, this message translates to:
  /// **'시스템 상태'**
  String get cOps;

  /// No description provided for @oLevelGreen.
  ///
  /// In ko, this message translates to:
  /// **'정상'**
  String get oLevelGreen;

  /// No description provided for @oLevelYellow.
  ///
  /// In ko, this message translates to:
  /// **'확인 필요'**
  String get oLevelYellow;

  /// No description provided for @oLevelRed.
  ///
  /// In ko, this message translates to:
  /// **'조치 필요'**
  String get oLevelRed;

  /// No description provided for @oOverall.
  ///
  /// In ko, this message translates to:
  /// **'서버 상태'**
  String get oOverall;

  /// No description provided for @oRefresh.
  ///
  /// In ko, this message translates to:
  /// **'새로고침'**
  String get oRefresh;

  /// No description provided for @oVersion.
  ///
  /// In ko, this message translates to:
  /// **'버전'**
  String get oVersion;

  /// No description provided for @oUptime.
  ///
  /// In ko, this message translates to:
  /// **'가동 시간'**
  String get oUptime;

  /// No description provided for @oUptimeValue.
  ///
  /// In ko, this message translates to:
  /// **'{hours}시간 {minutes}분'**
  String oUptimeValue(String hours, String minutes);

  /// No description provided for @oChecks.
  ///
  /// In ko, this message translates to:
  /// **'점검 항목'**
  String get oChecks;

  /// No description provided for @oCheckDb.
  ///
  /// In ko, this message translates to:
  /// **'데이터베이스'**
  String get oCheckDb;

  /// No description provided for @oCheckDbValue.
  ///
  /// In ko, this message translates to:
  /// **'응답 {ms}ms · 용량 {mb}MB'**
  String oCheckDbValue(String ms, String mb);

  /// No description provided for @oCheckDisk.
  ///
  /// In ko, this message translates to:
  /// **'서버 디스크'**
  String get oCheckDisk;

  /// No description provided for @oCheckDiskValue.
  ///
  /// In ko, this message translates to:
  /// **'여유 {pct}%'**
  String oCheckDiskValue(String pct);

  /// No description provided for @oCheckBackup.
  ///
  /// In ko, this message translates to:
  /// **'자동 백업'**
  String get oCheckBackup;

  /// No description provided for @oCheckBackupValue.
  ///
  /// In ko, this message translates to:
  /// **'마지막 백업 {hours}시간 전'**
  String oCheckBackupValue(String hours);

  /// No description provided for @oCheckBackupNone.
  ///
  /// In ko, this message translates to:
  /// **'백업 기록이 없어요'**
  String get oCheckBackupNone;

  /// No description provided for @oCheckErrors.
  ///
  /// In ko, this message translates to:
  /// **'서버 오류 (24시간)'**
  String get oCheckErrors;

  /// No description provided for @oCheckErrorsValue.
  ///
  /// In ko, this message translates to:
  /// **'{count}건'**
  String oCheckErrorsValue(String count);

  /// No description provided for @oCheckPayments.
  ///
  /// In ko, this message translates to:
  /// **'결제 확인 필요'**
  String get oCheckPayments;

  /// No description provided for @oCheckPaymentsValue.
  ///
  /// In ko, this message translates to:
  /// **'{count}건 (24시간)'**
  String oCheckPaymentsValue(String count);

  /// No description provided for @oCheckWebhook.
  ///
  /// In ko, this message translates to:
  /// **'결제 알림 (웹훅)'**
  String get oCheckWebhook;

  /// No description provided for @oCheckWebhookValue.
  ///
  /// In ko, this message translates to:
  /// **'서명 실패 {count}건 (24시간)'**
  String oCheckWebhookValue(String count);

  /// No description provided for @oIntegrations.
  ///
  /// In ko, this message translates to:
  /// **'외부 서비스'**
  String get oIntegrations;

  /// No description provided for @oIntNotSet.
  ///
  /// In ko, this message translates to:
  /// **'설정 안 됨'**
  String get oIntNotSet;

  /// No description provided for @oIntLastOk.
  ///
  /// In ko, this message translates to:
  /// **'마지막 성공 {at}'**
  String oIntLastOk(String at);

  /// No description provided for @oIntLastFail.
  ///
  /// In ko, this message translates to:
  /// **'마지막 실패 {at} ({code})'**
  String oIntLastFail(String at, String code);

  /// No description provided for @oIntNever.
  ///
  /// In ko, this message translates to:
  /// **'아직 사용 기록이 없어요'**
  String get oIntNever;

  /// No description provided for @oActDb.
  ///
  /// In ko, this message translates to:
  /// **'데이터베이스에 연결하지 못했어요. 계속되면 개발사에 연락해 서버 상태를 확인해 달라고 하세요.'**
  String get oActDb;

  /// No description provided for @oActDisk.
  ///
  /// In ko, this message translates to:
  /// **'디스크 여유 공간이 10% 아래예요. 오래된 백업 파일을 지우거나 서버 디스크를 늘려 주세요.'**
  String get oActDisk;

  /// No description provided for @oActBackup.
  ///
  /// In ko, this message translates to:
  /// **'자동 백업이 오래됐어요. 개발사에 백업 확인을 요청하세요. 외부 백업을 켜 두었다면 설정 > 외부 백업 (S3 호환)에서 연결 상태를 확인하세요.'**
  String get oActBackup;

  /// No description provided for @oActErrors.
  ///
  /// In ko, this message translates to:
  /// **'서버 오류가 많아요. 반복되면 오류 내용을 개발사에 전달하세요.'**
  String get oActErrors;

  /// No description provided for @oActPayments.
  ///
  /// In ko, this message translates to:
  /// **'결제는 됐지만 자동 처리가 안 됐을 수 있어요. PortOne 또는 토스페이먼츠 관리자 화면에서 해당 결제를 확인하고 필요하면 직접 환불하세요.'**
  String get oActPayments;

  /// No description provided for @oActWebhook.
  ///
  /// In ko, this message translates to:
  /// **'결제 알림의 서명 검사가 실패했어요. PortOne은 설정 > 결제 (PortOne)의 웹훅 시크릿, 토스페이먼츠는 설정 > 결제 (토스페이먼츠)의 보안 키를 다시 넣어 주세요.'**
  String get oActWebhook;

  /// No description provided for @oActIntegration.
  ///
  /// In ko, this message translates to:
  /// **'연동이 실패하고 있어요. 설정 화면에서 키를 다시 확인하고 [연결 확인] 을 누르세요.'**
  String get oActIntegration;

  /// No description provided for @oActNotSet.
  ///
  /// In ko, this message translates to:
  /// **'아직 설정되지 않았어요. 설정 화면에서 키를 입력하세요.'**
  String get oActNotSet;

  /// No description provided for @oAlerts.
  ///
  /// In ko, this message translates to:
  /// **'알림 설정'**
  String get oAlerts;

  /// No description provided for @oAlertsHint.
  ///
  /// In ko, this message translates to:
  /// **'문제가 생기면 상담함과 사장님 휴대폰(문자)으로 알려 드려요. 같은 문제는 6시간에 한 번만 보내요.'**
  String get oAlertsHint;

  /// No description provided for @oRuleSms.
  ///
  /// In ko, this message translates to:
  /// **'문자(SMS) 발송 실패'**
  String get oRuleSms;

  /// No description provided for @oRulePush.
  ///
  /// In ko, this message translates to:
  /// **'앱 알림(푸시) 실패'**
  String get oRulePush;

  /// No description provided for @oRulePayment.
  ///
  /// In ko, this message translates to:
  /// **'결제 연동 실패'**
  String get oRulePayment;

  /// No description provided for @oRuleStuck.
  ///
  /// In ko, this message translates to:
  /// **'결제 자동 처리 실패'**
  String get oRuleStuck;

  /// No description provided for @oRuleMismatch.
  ///
  /// In ko, this message translates to:
  /// **'결제사(PortOne/토스페이먼츠) 내역 불일치'**
  String get oRuleMismatch;

  /// No description provided for @oRuleSocial.
  ///
  /// In ko, this message translates to:
  /// **'소셜 로그인 실패'**
  String get oRuleSocial;

  /// No description provided for @oRuleBackup.
  ///
  /// In ko, this message translates to:
  /// **'자동 백업 누락'**
  String get oRuleBackup;

  /// No description provided for @oRuleBackupPhotos.
  ///
  /// In ko, this message translates to:
  /// **'사진 외부 백업 실패'**
  String get oRuleBackupPhotos;

  /// No description provided for @oRuleBackupOffsite.
  ///
  /// In ko, this message translates to:
  /// **'데이터베이스 외부 백업 실패'**
  String get oRuleBackupOffsite;

  /// No description provided for @oRuleBackupOffsiteNotConfigured.
  ///
  /// In ko, this message translates to:
  /// **'외부 백업 미설정'**
  String get oRuleBackupOffsiteNotConfigured;

  /// No description provided for @oRuleDisk.
  ///
  /// In ko, this message translates to:
  /// **'디스크 부족'**
  String get oRuleDisk;

  /// No description provided for @oRuleOtp.
  ///
  /// In ko, this message translates to:
  /// **'인증 번호 발송이 평소보다 많음(문자 비용)'**
  String get oRuleOtp;

  /// No description provided for @oRuleAuth.
  ///
  /// In ko, this message translates to:
  /// **'계정 보안 이상(로그인 잠금 등)'**
  String get oRuleAuth;

  /// No description provided for @oRuleUnassigned.
  ///
  /// In ko, this message translates to:
  /// **'기사님 미배정 예약 (오래 방치)'**
  String get oRuleUnassigned;

  /// No description provided for @oRuleSameDayCancel.
  ///
  /// In ko, this message translates to:
  /// **'당일 취소가 많음'**
  String get oRuleSameDayCancel;

  /// No description provided for @oRuleTaxDeadline.
  ///
  /// In ko, this message translates to:
  /// **'부가가치세 신고 기한 임박'**
  String get oRuleTaxDeadline;

  /// No description provided for @oRulePayoutUnconfirmed.
  ///
  /// In ko, this message translates to:
  /// **'토스 정산 송금 결과 확인 안 됨 (30분 이상)'**
  String get oRulePayoutUnconfirmed;

  /// No description provided for @oQuietHours.
  ///
  /// In ko, this message translates to:
  /// **'조용한 시간'**
  String get oQuietHours;

  /// No description provided for @oQuietFrom.
  ///
  /// In ko, this message translates to:
  /// **'시작'**
  String get oQuietFrom;

  /// No description provided for @oQuietTo.
  ///
  /// In ko, this message translates to:
  /// **'끝'**
  String get oQuietTo;

  /// No description provided for @oHour.
  ///
  /// In ko, this message translates to:
  /// **'{hour}시'**
  String oHour(String hour);

  /// No description provided for @oQuietHint.
  ///
  /// In ko, this message translates to:
  /// **'이 시간에는 알림을 보내지 않고, 끝난 뒤에 한 번 알려 드려요.'**
  String get oQuietHint;

  /// No description provided for @oAlertPhone.
  ///
  /// In ko, this message translates to:
  /// **'알림 받을 휴대폰'**
  String get oAlertPhone;

  /// No description provided for @oAlertPhoneHint.
  ///
  /// In ko, this message translates to:
  /// **'비워 두면 사업자 정보의 고객센터 번호로 보내요.'**
  String get oAlertPhoneHint;

  /// No description provided for @oSave.
  ///
  /// In ko, this message translates to:
  /// **'저장'**
  String get oSave;

  /// No description provided for @oSaved.
  ///
  /// In ko, this message translates to:
  /// **'알림 설정을 저장했어요'**
  String get oSaved;

  /// No description provided for @oSaveFailed.
  ///
  /// In ko, this message translates to:
  /// **'저장하지 못했어요. 입력값을 확인해 주세요.'**
  String get oSaveFailed;

  /// No description provided for @oLoadFailed.
  ///
  /// In ko, this message translates to:
  /// **'상태를 불러오지 못했어요'**
  String get oLoadFailed;

  /// No description provided for @oBackupOffsite.
  ///
  /// In ko, this message translates to:
  /// **'외부 백업 (S3)'**
  String get oBackupOffsite;

  /// No description provided for @oBackupOffsiteOff.
  ///
  /// In ko, this message translates to:
  /// **'꺼져 있어요. 설정 > 외부 백업 에서 켤 수 있어요.'**
  String get oBackupOffsiteOff;

  /// No description provided for @oLastBackup.
  ///
  /// In ko, this message translates to:
  /// **'마지막 백업'**
  String get oLastBackup;

  /// No description provided for @oDiskFree.
  ///
  /// In ko, this message translates to:
  /// **'여유 공간'**
  String get oDiskFree;

  /// No description provided for @oNoData.
  ///
  /// In ko, this message translates to:
  /// **'아직 데이터가 없어요'**
  String get oNoData;

  /// No description provided for @cIntBackup.
  ///
  /// In ko, this message translates to:
  /// **'외부 백업 (S3 호환)'**
  String get cIntBackup;

  /// No description provided for @cIntBackupPhotos.
  ///
  /// In ko, this message translates to:
  /// **'사진 외부 백업 (S3 호환)'**
  String get cIntBackupPhotos;

  /// No description provided for @oJobs.
  ///
  /// In ko, this message translates to:
  /// **'백그라운드 작업'**
  String get oJobs;

  /// No description provided for @oJobLastOk.
  ///
  /// In ko, this message translates to:
  /// **'마지막 성공 {time}'**
  String oJobLastOk(String time);

  /// No description provided for @oJobNever.
  ///
  /// In ko, this message translates to:
  /// **'아직 성공한 적 없음'**
  String get oJobNever;

  /// No description provided for @oJobStalled.
  ///
  /// In ko, this message translates to:
  /// **'멈춤'**
  String get oJobStalled;

  /// No description provided for @oJobErrors.
  ///
  /// In ko, this message translates to:
  /// **'오류 {count}회'**
  String oJobErrors(String count);

  /// No description provided for @oJobDeadLetters.
  ///
  /// In ko, this message translates to:
  /// **'발송 실패 {count}건 (재시도 끝)'**
  String oJobDeadLetters(String count);

  /// No description provided for @oJob_settings_refresh.
  ///
  /// In ko, this message translates to:
  /// **'설정 새로고침'**
  String get oJob_settings_refresh;

  /// No description provided for @oJob_reconciler.
  ///
  /// In ko, this message translates to:
  /// **'결제 대사'**
  String get oJob_reconciler;

  /// No description provided for @oJob_ops_alerts.
  ///
  /// In ko, this message translates to:
  /// **'운영 알림'**
  String get oJob_ops_alerts;

  /// No description provided for @oJob_payout_sync.
  ///
  /// In ko, this message translates to:
  /// **'지급 상태 동기화'**
  String get oJob_payout_sync;

  /// No description provided for @oJob_retention.
  ///
  /// In ko, this message translates to:
  /// **'보관 기간 정리'**
  String get oJob_retention;

  /// No description provided for @oJob_noshow.
  ///
  /// In ko, this message translates to:
  /// **'미도착 확인'**
  String get oJob_noshow;

  /// No description provided for @oJob_points.
  ///
  /// In ko, this message translates to:
  /// **'포인트 만료'**
  String get oJob_points;

  /// No description provided for @oJob_marketing.
  ///
  /// In ko, this message translates to:
  /// **'마케팅 발송'**
  String get oJob_marketing;

  /// No description provided for @oJob_quality.
  ///
  /// In ko, this message translates to:
  /// **'품질 점수'**
  String get oJob_quality;

  /// No description provided for @oJob_waitlist.
  ///
  /// In ko, this message translates to:
  /// **'대기 예약'**
  String get oJob_waitlist;

  /// No description provided for @oJob_subscription_engine.
  ///
  /// In ko, this message translates to:
  /// **'정기 청소'**
  String get oJob_subscription_engine;

  /// No description provided for @oJob_notify_outbox.
  ///
  /// In ko, this message translates to:
  /// **'알림 발송함'**
  String get oJob_notify_outbox;

  /// No description provided for @oFlowTitle.
  ///
  /// In ko, this message translates to:
  /// **'예약 흐름 (최근 30일)'**
  String get oFlowTitle;

  /// No description provided for @oFlowUnavailable.
  ///
  /// In ko, this message translates to:
  /// **'흐름 지표를 지금 불러올 수 없어요'**
  String get oFlowUnavailable;

  /// No description provided for @oFlowAssign.
  ///
  /// In ko, this message translates to:
  /// **'기사님 배정까지 걸린 시간 (중앙값)'**
  String get oFlowAssign;

  /// No description provided for @oFlowAssignValue.
  ///
  /// In ko, this message translates to:
  /// **'{hours}시간'**
  String oFlowAssignValue(String hours);

  /// No description provided for @oFlowNoAssignYet.
  ///
  /// In ko, this message translates to:
  /// **'배정된 예약이 아직 없어요'**
  String get oFlowNoAssignYet;

  /// No description provided for @oFlowUnassigned.
  ///
  /// In ko, this message translates to:
  /// **'24시간 넘게 기사님이 없는 예약'**
  String get oFlowUnassigned;

  /// No description provided for @oFlowUnassignedValue.
  ///
  /// In ko, this message translates to:
  /// **'{count}건'**
  String oFlowUnassignedValue(String count);

  /// No description provided for @oFlowSameDay.
  ///
  /// In ko, this message translates to:
  /// **'오늘 당일 취소'**
  String get oFlowSameDay;

  /// No description provided for @oFlowSameDayValue.
  ///
  /// In ko, this message translates to:
  /// **'{cancelled}건 / 오늘 예약 {booked}건'**
  String oFlowSameDayValue(String cancelled, String booked);

  /// No description provided for @oFlowNoShow.
  ///
  /// In ko, this message translates to:
  /// **'서비스별 미도착(노쇼) 비율'**
  String get oFlowNoShow;

  /// No description provided for @oFlowNoShowValue.
  ///
  /// In ko, this message translates to:
  /// **'{noShows}건 / {bookings}건 ({pct}%)'**
  String oFlowNoShowValue(String noShows, String bookings, String pct);

  /// No description provided for @oFlowNoBookings.
  ///
  /// In ko, this message translates to:
  /// **'예약이 없어요'**
  String get oFlowNoBookings;

  /// No description provided for @hjTitle.
  ///
  /// In ko, this message translates to:
  /// **'서버 업데이트'**
  String get hjTitle;

  /// No description provided for @hjBody.
  ///
  /// In ko, this message translates to:
  /// **'새 버전을 받아 설치해요. 설치하는 동안 잠깐 접속이 끊길 수 있어요. 실패하면 이전 버전으로 자동으로 되돌아가요.'**
  String get hjBody;

  /// No description provided for @hjUpdateNow.
  ///
  /// In ko, this message translates to:
  /// **'지금 업데이트'**
  String get hjUpdateNow;

  /// No description provided for @hjQueued.
  ///
  /// In ko, this message translates to:
  /// **'업데이트를 시작했어요. 아래에서 진행 상황을 볼 수 있어요'**
  String get hjQueued;

  /// No description provided for @hjRecent.
  ///
  /// In ko, this message translates to:
  /// **'최근 서버 작업'**
  String get hjRecent;

  /// No description provided for @hjKindUpdate.
  ///
  /// In ko, this message translates to:
  /// **'업데이트'**
  String get hjKindUpdate;

  /// No description provided for @hjStateQueued.
  ///
  /// In ko, this message translates to:
  /// **'대기 중'**
  String get hjStateQueued;

  /// No description provided for @hjStateUnclaimed.
  ///
  /// In ko, this message translates to:
  /// **'서버 작업 실행기가 가져가지 않았어요'**
  String get hjStateUnclaimed;

  /// No description provided for @hjAgentSilent.
  ///
  /// In ko, this message translates to:
  /// **'서버 작업 실행기가 몇 분째 이 작업을 가져가지 않아요. 다른 작업(백업 등)이 끝나기를 기다리는 중이거나 실행기가 멈췄을 수 있어요. 결과는 아래 최근 서버 작업에서 보세요.'**
  String get hjAgentSilent;

  /// No description provided for @hjStateRunning.
  ///
  /// In ko, this message translates to:
  /// **'진행 중'**
  String get hjStateRunning;

  /// No description provided for @hjStateOk.
  ///
  /// In ko, this message translates to:
  /// **'완료'**
  String get hjStateOk;

  /// No description provided for @hjStateFailed.
  ///
  /// In ko, this message translates to:
  /// **'실패'**
  String get hjStateFailed;

  /// No description provided for @hjStateRolledBack.
  ///
  /// In ko, this message translates to:
  /// **'실패해서 이전 버전으로 되돌렸어요'**
  String get hjStateRolledBack;

  /// No description provided for @hjStateCheck.
  ///
  /// In ko, this message translates to:
  /// **'확인이 필요해요'**
  String get hjStateCheck;

  /// No description provided for @hjEmpty.
  ///
  /// In ko, this message translates to:
  /// **'아직 서버 작업이 없어요'**
  String get hjEmpty;

  /// No description provided for @err_owner_exists.
  ///
  /// In ko, this message translates to:
  /// **'이미 소유자가 있어요'**
  String get err_owner_exists;

  /// No description provided for @err_second_factor_required.
  ///
  /// In ko, this message translates to:
  /// **'2단계 인증과 복구 코드 저장을 먼저 마쳐 주세요'**
  String get err_second_factor_required;

  /// No description provided for @err_recovery_unconfirmed.
  ///
  /// In ko, this message translates to:
  /// **'복구 코드 저장 확인이 아직이에요. 내 계정에서 \'복구 코드를 종이에 적어 보관했어요\'를 눌러 코드 한 개를 입력해 주세요'**
  String get err_recovery_unconfirmed;

  /// No description provided for @err_owner_transfer_self.
  ///
  /// In ko, this message translates to:
  /// **'자기 자신에게는 소유자를 넘길 수 없어요'**
  String get err_owner_transfer_self;

  /// No description provided for @err_owner_target_invalid.
  ///
  /// In ko, this message translates to:
  /// **'넘겨받을 사람은 사용 중인 관리자여야 해요'**
  String get err_owner_target_invalid;

  /// No description provided for @err_wrong_password.
  ///
  /// In ko, this message translates to:
  /// **'현재 비밀번호가 맞지 않아요'**
  String get err_wrong_password;

  /// No description provided for @err_mfa_not_enabled.
  ///
  /// In ko, this message translates to:
  /// **'2단계 인증을 먼저 설정해 주세요'**
  String get err_mfa_not_enabled;

  /// No description provided for @err_reset_code_invalid.
  ///
  /// In ko, this message translates to:
  /// **'초기화 코드가 맞지 않거나 만료됐어요'**
  String get err_reset_code_invalid;

  /// No description provided for @err_sms_failed.
  ///
  /// In ko, this message translates to:
  /// **'문자를 보내지 못해 번호를 바꾸지 않았어요. 잠시 후 다시 해 주세요'**
  String get err_sms_failed;

  /// No description provided for @oaTitle.
  ///
  /// In ko, this message translates to:
  /// **'내 계정'**
  String get oaTitle;

  /// No description provided for @oaOwnerBadge.
  ///
  /// In ko, this message translates to:
  /// **'소유자'**
  String get oaOwnerBadge;

  /// No description provided for @oaNotOwner.
  ///
  /// In ko, this message translates to:
  /// **'소유자만 계정 보안과 서버 설정을 바꿀 수 있어요.'**
  String get oaNotOwner;

  /// No description provided for @oaClaimTitle.
  ///
  /// In ko, this message translates to:
  /// **'소유자 지정'**
  String get oaClaimTitle;

  /// No description provided for @oaClaimBody.
  ///
  /// In ko, this message translates to:
  /// **'지금은 소유자가 없어요. 본인이 소유자가 되면 계정 보안과 서버 설정을 관리할 수 있어요.'**
  String get oaClaimBody;

  /// No description provided for @oaClaim.
  ///
  /// In ko, this message translates to:
  /// **'내가 소유자 되기'**
  String get oaClaim;

  /// No description provided for @oaClaimDone.
  ///
  /// In ko, this message translates to:
  /// **'이제 소유자예요'**
  String get oaClaimDone;

  /// No description provided for @oaTwoFactorHint.
  ///
  /// In ko, this message translates to:
  /// **'2단계 인증 설정과 복구 코드 저장을 마쳐야 소유자 기능을 쓸 수 있어요.'**
  String get oaTwoFactorHint;

  /// No description provided for @oaConfirmCodes.
  ///
  /// In ko, this message translates to:
  /// **'복구 코드를 종이에 적어 보관했어요'**
  String get oaConfirmCodes;

  /// No description provided for @oaCodesConfirmed.
  ///
  /// In ko, this message translates to:
  /// **'복구 코드 저장을 확인했어요'**
  String get oaCodesConfirmed;

  /// No description provided for @oaAlertPhone.
  ///
  /// In ko, this message translates to:
  /// **'알림 받을 휴대폰'**
  String get oaAlertPhone;

  /// No description provided for @oaAlertPhoneNone.
  ///
  /// In ko, this message translates to:
  /// **'아직 없어요. 등록하면 중요한 알림을 문자로 받아요.'**
  String get oaAlertPhoneNone;

  /// No description provided for @oaChangePhone.
  ///
  /// In ko, this message translates to:
  /// **'번호 바꾸기'**
  String get oaChangePhone;

  /// No description provided for @oaPhoneHint.
  ///
  /// In ko, this message translates to:
  /// **'010으로 시작하는 휴대폰 번호'**
  String get oaPhoneHint;

  /// No description provided for @oaPhoneNote.
  ///
  /// In ko, this message translates to:
  /// **'바꾸면 지금 번호로 변경 안내 문자가 가요.'**
  String get oaPhoneNote;

  /// No description provided for @oaPhoneSaved.
  ///
  /// In ko, this message translates to:
  /// **'알림 번호를 바꿨어요'**
  String get oaPhoneSaved;

  /// No description provided for @oaPassword.
  ///
  /// In ko, this message translates to:
  /// **'비밀번호 바꾸기'**
  String get oaPassword;

  /// No description provided for @oaPasswordNote.
  ///
  /// In ko, this message translates to:
  /// **'바꾸면 모든 기기에서 로그아웃돼요. 새 비밀번호로 다시 로그인해 주세요.'**
  String get oaPasswordNote;

  /// No description provided for @oaCurrentPassword.
  ///
  /// In ko, this message translates to:
  /// **'현재 비밀번호'**
  String get oaCurrentPassword;

  /// No description provided for @oaNewPassword.
  ///
  /// In ko, this message translates to:
  /// **'새 비밀번호'**
  String get oaNewPassword;

  /// No description provided for @oaPasswordChanged.
  ///
  /// In ko, this message translates to:
  /// **'비밀번호를 바꿨어요. 다시 로그인해 주세요.'**
  String get oaPasswordChanged;

  /// No description provided for @oaSignOutAll.
  ///
  /// In ko, this message translates to:
  /// **'모든 기기에서 로그아웃'**
  String get oaSignOutAll;

  /// No description provided for @oaSignOutAllBody.
  ///
  /// In ko, this message translates to:
  /// **'이 기기를 포함해 모든 기기에서 로그아웃돼요. 되돌릴 수 없어요.'**
  String get oaSignOutAllBody;

  /// No description provided for @oaSessions.
  ///
  /// In ko, this message translates to:
  /// **'로그인된 기기 수'**
  String get oaSessions;

  /// No description provided for @oaRecoveryCodes.
  ///
  /// In ko, this message translates to:
  /// **'복구 코드 다시 만들기'**
  String get oaRecoveryCodes;

  /// No description provided for @oaRecoveryBody.
  ///
  /// In ko, this message translates to:
  /// **'기존 복구 코드는 모두 쓸 수 없게 돼요. 새 코드를 종이에 적어 안전한 곳에 보관하세요.'**
  String get oaRecoveryBody;

  /// No description provided for @oaRecoveryShown.
  ///
  /// In ko, this message translates to:
  /// **'새 복구 코드'**
  String get oaRecoveryShown;

  /// No description provided for @oaTransfer.
  ///
  /// In ko, this message translates to:
  /// **'소유자 넘기기'**
  String get oaTransfer;

  /// No description provided for @oaTransferBody.
  ///
  /// In ko, this message translates to:
  /// **'넘겨받을 관리자가 본인 인증 번호도 입력해야 해요. 넘기면 이 계정은 소유자 기능을 잃어요.'**
  String get oaTransferBody;

  /// No description provided for @oaTransferTarget.
  ///
  /// In ko, this message translates to:
  /// **'넘겨받을 관리자'**
  String get oaTransferTarget;

  /// No description provided for @oaTransferCode.
  ///
  /// In ko, this message translates to:
  /// **'넘겨받을 사람의 인증 번호'**
  String get oaTransferCode;

  /// No description provided for @oaTransferNone.
  ///
  /// In ko, this message translates to:
  /// **'넘겨받을 수 있는 다른 관리자가 없어요'**
  String get oaTransferNone;

  /// No description provided for @oaTransferDone.
  ///
  /// In ko, this message translates to:
  /// **'소유자를 넘겼어요. 이 계정은 더 이상 소유자 기능을 쓸 수 없어요.'**
  String get oaTransferDone;

  /// No description provided for @oaTotpTitle.
  ///
  /// In ko, this message translates to:
  /// **'인증 번호 입력'**
  String get oaTotpTitle;

  /// No description provided for @oaTotpBody.
  ///
  /// In ko, this message translates to:
  /// **'인증 앱에 보이는 6자리 번호를 입력하세요. 번호는 한 번만 쓸 수 있어요.'**
  String get oaTotpBody;

  /// No description provided for @oaTotpLabel.
  ///
  /// In ko, this message translates to:
  /// **'인증 번호 6자리'**
  String get oaTotpLabel;

  /// No description provided for @oaTotpInvalid.
  ///
  /// In ko, this message translates to:
  /// **'숫자 6자리를 입력해 주세요'**
  String get oaTotpInvalid;

  /// No description provided for @oaContinue.
  ///
  /// In ko, this message translates to:
  /// **'계속'**
  String get oaContinue;

  /// No description provided for @oaCancel.
  ///
  /// In ko, this message translates to:
  /// **'취소'**
  String get oaCancel;

  /// No description provided for @oaSignInAgain.
  ///
  /// In ko, this message translates to:
  /// **'다시 로그인해 주세요'**
  String get oaSignInAgain;

  /// No description provided for @oaRecoveryTypeTitle.
  ///
  /// In ko, this message translates to:
  /// **'저장 확인'**
  String get oaRecoveryTypeTitle;

  /// No description provided for @oaRecoveryTypeBody.
  ///
  /// In ko, this message translates to:
  /// **'저장을 확인하려고 방금 보신 복구 코드 한 개를 입력해 주세요.'**
  String get oaRecoveryTypeBody;

  /// No description provided for @oaRecoveryTypeLabel.
  ///
  /// In ko, this message translates to:
  /// **'복구 코드 한 개'**
  String get oaRecoveryTypeLabel;

  /// No description provided for @err_recovery_code_invalid.
  ///
  /// In ko, this message translates to:
  /// **'입력한 코드가 방금 받은 복구 코드와 맞지 않아요'**
  String get err_recovery_code_invalid;

  /// No description provided for @err_totp_invalid.
  ///
  /// In ko, this message translates to:
  /// **'인증 번호가 맞지 않아요. 앱에 보이는 6자리 번호를 입력해 주세요'**
  String get err_totp_invalid;

  /// No description provided for @err_totp_required.
  ///
  /// In ko, this message translates to:
  /// **'인증 번호를 입력해 주세요'**
  String get err_totp_required;

  /// No description provided for @err_totp_reused.
  ///
  /// In ko, this message translates to:
  /// **'이 인증 번호는 이미 썼어요. 30초쯤 뒤 새로 나온 번호를 입력해 주세요'**
  String get err_totp_reused;

  /// No description provided for @err_owner_cannot_deactivate.
  ///
  /// In ko, this message translates to:
  /// **'소유자 계정은 끌 수 없어요. 먼저 소유자를 다른 관리자에게 넘겨 주세요'**
  String get err_owner_cannot_deactivate;

  /// No description provided for @pTabJobs.
  ///
  /// In ko, this message translates to:
  /// **'일감'**
  String get pTabJobs;

  /// No description provided for @pTabQuotes.
  ///
  /// In ko, this message translates to:
  /// **'내 견적'**
  String get pTabQuotes;

  /// No description provided for @pTabSchedule.
  ///
  /// In ko, this message translates to:
  /// **'일정'**
  String get pTabSchedule;

  /// No description provided for @pIntroTitle.
  ///
  /// In ko, this message translates to:
  /// **'청소 전문가를 위한\n일감 · 일정 · 정산'**
  String get pIntroTitle;

  /// No description provided for @pIntroBody.
  ///
  /// In ko, this message translates to:
  /// **'원하는 지역과 시간에만 일하고, 매주 정산 받으세요'**
  String get pIntroBody;

  /// No description provided for @pOnbTitle.
  ///
  /// In ko, this message translates to:
  /// **'파트너 정보를 알려주세요'**
  String get pOnbTitle;

  /// No description provided for @pOnbName.
  ///
  /// In ko, this message translates to:
  /// **'대표자 이름'**
  String get pOnbName;

  /// No description provided for @pOnbTeam.
  ///
  /// In ko, this message translates to:
  /// **'팀 이름'**
  String get pOnbTeam;

  /// No description provided for @pOnbServices.
  ///
  /// In ko, this message translates to:
  /// **'할 수 있는 서비스'**
  String get pOnbServices;

  /// No description provided for @pOnbAreas.
  ///
  /// In ko, this message translates to:
  /// **'활동 지역'**
  String get pOnbAreas;

  /// No description provided for @pOnbDone.
  ///
  /// In ko, this message translates to:
  /// **'가입 신청'**
  String get pOnbDone;

  /// No description provided for @pPendingTitle.
  ///
  /// In ko, this message translates to:
  /// **'승인을 기다리고 있어요'**
  String get pPendingTitle;

  /// No description provided for @pPendingBody.
  ///
  /// In ko, this message translates to:
  /// **'운영팀이 확인 후 승인하면 알림을 보내드려요. 그동안 정산 계좌를 등록해 주세요.'**
  String get pPendingBody;

  /// No description provided for @pSuspended.
  ///
  /// In ko, this message translates to:
  /// **'계정이 일시 중지됐어요. 운영팀에 문의해 주세요.'**
  String get pSuspended;

  /// No description provided for @pDirect.
  ///
  /// In ko, this message translates to:
  /// **'바로 예약'**
  String get pDirect;

  /// No description provided for @pQuoteReq.
  ///
  /// In ko, this message translates to:
  /// **'견적 요청'**
  String get pQuoteReq;

  /// No description provided for @pShowClosed.
  ///
  /// In ko, this message translates to:
  /// **'마감된 일감도 보기'**
  String get pShowClosed;

  /// No description provided for @pSortNewest.
  ///
  /// In ko, this message translates to:
  /// **'최신 요청순'**
  String get pSortNewest;

  /// No description provided for @pSortVisit.
  ///
  /// In ko, this message translates to:
  /// **'가까운 방문일순'**
  String get pSortVisit;

  /// No description provided for @pSortAmount.
  ///
  /// In ko, this message translates to:
  /// **'금액 높은순'**
  String get pSortAmount;

  /// No description provided for @pNoJobs.
  ///
  /// In ko, this message translates to:
  /// **'지금 맞는 일감이 없어요'**
  String get pNoJobs;

  /// No description provided for @pNoJobsBody.
  ///
  /// In ko, this message translates to:
  /// **'서비스·지역·근무 시간을 넓히면 더 많은 일감을 볼 수 있어요'**
  String get pNoJobsBody;

  /// No description provided for @pPayout.
  ///
  /// In ko, this message translates to:
  /// **'예상 정산'**
  String get pPayout;

  /// No description provided for @pCustomerEstimate.
  ///
  /// In ko, this message translates to:
  /// **'고객 예상가'**
  String get pCustomerEstimate;

  /// No description provided for @pHomeOneTwo.
  ///
  /// In ko, this message translates to:
  /// **'원룸·투룸'**
  String get pHomeOneTwo;

  /// No description provided for @pHomeApartment.
  ///
  /// In ko, this message translates to:
  /// **'아파트'**
  String get pHomeApartment;

  /// No description provided for @pHomeVillaHouse.
  ///
  /// In ko, this message translates to:
  /// **'빌라·주택'**
  String get pHomeVillaHouse;

  /// No description provided for @pCountsTitle.
  ///
  /// In ko, this message translates to:
  /// **'수량'**
  String get pCountsTitle;

  /// No description provided for @pUnitWall.
  ///
  /// In ko, this message translates to:
  /// **'벽걸이'**
  String get pUnitWall;

  /// No description provided for @pUnitStand.
  ///
  /// In ko, this message translates to:
  /// **'스탠드'**
  String get pUnitStand;

  /// No description provided for @pUnitTwoInOne.
  ///
  /// In ko, this message translates to:
  /// **'2in1'**
  String get pUnitTwoInOne;

  /// No description provided for @pUnitCeiling.
  ///
  /// In ko, this message translates to:
  /// **'천장형'**
  String get pUnitCeiling;

  /// No description provided for @pUnitSeat12.
  ///
  /// In ko, this message translates to:
  /// **'1~2인용'**
  String get pUnitSeat12;

  /// No description provided for @pUnitSeat3.
  ///
  /// In ko, this message translates to:
  /// **'3인용'**
  String get pUnitSeat3;

  /// No description provided for @pUnitSeat4Plus.
  ///
  /// In ko, this message translates to:
  /// **'4인용 이상'**
  String get pUnitSeat4Plus;

  /// No description provided for @pUnitLShape.
  ///
  /// In ko, this message translates to:
  /// **'L자'**
  String get pUnitLShape;

  /// No description provided for @pUnitMattress.
  ///
  /// In ko, this message translates to:
  /// **'매트리스'**
  String get pUnitMattress;

  /// No description provided for @pUnitWindowSmall.
  ///
  /// In ko, this message translates to:
  /// **'작은 창'**
  String get pUnitWindowSmall;

  /// No description provided for @pUnitWindowLarge.
  ///
  /// In ko, this message translates to:
  /// **'큰 창'**
  String get pUnitWindowLarge;

  /// No description provided for @pUnitPest.
  ///
  /// In ko, this message translates to:
  /// **'해충 방제'**
  String get pUnitPest;

  /// No description provided for @pUnitMiteBedbug.
  ///
  /// In ko, this message translates to:
  /// **'진드기·베드버그'**
  String get pUnitMiteBedbug;

  /// No description provided for @pUnitSanitize.
  ///
  /// In ko, this message translates to:
  /// **'살균'**
  String get pUnitSanitize;

  /// No description provided for @pUnitSickHouse.
  ///
  /// In ko, this message translates to:
  /// **'새집 증후군'**
  String get pUnitSickHouse;

  /// No description provided for @pLogoutConfirm.
  ///
  /// In ko, this message translates to:
  /// **'로그아웃할까요?'**
  String get pLogoutConfirm;

  /// No description provided for @pLogoutBody.
  ///
  /// In ko, this message translates to:
  /// **'다시 로그인하면 일감과 일정을 그대로 볼 수 있어요.'**
  String get pLogoutBody;

  /// No description provided for @pNew.
  ///
  /// In ko, this message translates to:
  /// **'NEW'**
  String get pNew;

  /// No description provided for @pClosed.
  ///
  /// In ko, this message translates to:
  /// **'마감'**
  String get pClosed;

  /// No description provided for @pPrivacyNote.
  ///
  /// In ko, this message translates to:
  /// **'정확한 주소와 고객 정보는 수락 후에 보여요'**
  String get pPrivacyNote;

  /// No description provided for @pAccept.
  ///
  /// In ko, this message translates to:
  /// **'수락하기'**
  String get pAccept;

  /// No description provided for @pAcceptConfirm.
  ///
  /// In ko, this message translates to:
  /// **'이 일감을 수락할까요?'**
  String get pAcceptConfirm;

  /// No description provided for @pAcceptBody.
  ///
  /// In ko, this message translates to:
  /// **'수락하면 일정에 추가되고 고객에게 팀 배정 알림이 가요. 방문 2일 전부터는 취소가 어려워요.'**
  String get pAcceptBody;

  /// No description provided for @pAccepted.
  ///
  /// In ko, this message translates to:
  /// **'일감을 수락했어요'**
  String get pAccepted;

  /// No description provided for @pSendQuote.
  ///
  /// In ko, this message translates to:
  /// **'견적 보내기'**
  String get pSendQuote;

  /// No description provided for @pQuotePrice.
  ///
  /// In ko, this message translates to:
  /// **'고객 결제 금액'**
  String get pQuotePrice;

  /// No description provided for @pQuoteNote.
  ///
  /// In ko, this message translates to:
  /// **'상담팀에 전할 메모'**
  String get pQuoteNote;

  /// No description provided for @pQuoteSent.
  ///
  /// In ko, this message translates to:
  /// **'견적을 보냈어요'**
  String get pQuoteSent;

  /// No description provided for @pFee.
  ///
  /// In ko, this message translates to:
  /// **'수수료 {rate}%'**
  String pFee(String rate);

  /// No description provided for @pYouGet.
  ///
  /// In ko, this message translates to:
  /// **'받을 금액'**
  String get pYouGet;

  /// No description provided for @pQuoteAll.
  ///
  /// In ko, this message translates to:
  /// **'전체'**
  String get pQuoteAll;

  /// No description provided for @pQ_waiting.
  ///
  /// In ko, this message translates to:
  /// **'대기'**
  String get pQ_waiting;

  /// No description provided for @pQ_selected.
  ///
  /// In ko, this message translates to:
  /// **'선택됨'**
  String get pQ_selected;

  /// No description provided for @pQ_rejected.
  ///
  /// In ko, this message translates to:
  /// **'미선택'**
  String get pQ_rejected;

  /// No description provided for @pQ_closed.
  ///
  /// In ko, this message translates to:
  /// **'종료'**
  String get pQ_closed;

  /// No description provided for @pUnseenOnly.
  ///
  /// In ko, this message translates to:
  /// **'새 결과만'**
  String get pUnseenOnly;

  /// No description provided for @pNoQuotes.
  ///
  /// In ko, this message translates to:
  /// **'보낸 견적이 없어요'**
  String get pNoQuotes;

  /// No description provided for @pMyQuote.
  ///
  /// In ko, this message translates to:
  /// **'내 견적'**
  String get pMyQuote;

  /// No description provided for @pWithdraw.
  ///
  /// In ko, this message translates to:
  /// **'견적 철회'**
  String get pWithdraw;

  /// No description provided for @pWithdrawn.
  ///
  /// In ko, this message translates to:
  /// **'견적을 철회했어요'**
  String get pWithdrawn;

  /// No description provided for @pOnlyMine.
  ///
  /// In ko, this message translates to:
  /// **'내 일정만'**
  String get pOnlyMine;

  /// No description provided for @pJobsCount.
  ///
  /// In ko, this message translates to:
  /// **'{n}건'**
  String pJobsCount(String n);

  /// No description provided for @pNoSchedule.
  ///
  /// In ko, this message translates to:
  /// **'이 날은 일정이 없어요'**
  String get pNoSchedule;

  /// No description provided for @pCancelledBanner.
  ///
  /// In ko, this message translates to:
  /// **'고객이 취소한 일감이에요. 완료 처리할 수 없어요.'**
  String get pCancelledBanner;

  /// No description provided for @pRescheduleBanner.
  ///
  /// In ko, this message translates to:
  /// **'일정 변경 요청: {from} → {to}'**
  String pRescheduleBanner(String from, String to);

  /// No description provided for @pRescheduleOk.
  ///
  /// In ko, this message translates to:
  /// **'가능해요'**
  String get pRescheduleOk;

  /// No description provided for @pRescheduleNo.
  ///
  /// In ko, this message translates to:
  /// **'어려워요'**
  String get pRescheduleNo;

  /// No description provided for @pCustomer.
  ///
  /// In ko, this message translates to:
  /// **'고객'**
  String get pCustomer;

  /// No description provided for @pCall.
  ///
  /// In ko, this message translates to:
  /// **'안심번호로 전화'**
  String get pCall;

  /// No description provided for @pCallSoon.
  ///
  /// In ko, this message translates to:
  /// **'안심번호 연결은 서비스 개시 시 활성화돼요'**
  String get pCallSoon;

  /// No description provided for @pQuietHours.
  ///
  /// In ko, this message translates to:
  /// **'20시 이후에는 전화하지 말아 주세요'**
  String get pQuietHours;

  /// No description provided for @pAssignee.
  ///
  /// In ko, this message translates to:
  /// **'담당자'**
  String get pAssignee;

  /// No description provided for @pChangeAssignee.
  ///
  /// In ko, this message translates to:
  /// **'담당자 변경'**
  String get pChangeAssignee;

  /// No description provided for @pCustomerRequests.
  ///
  /// In ko, this message translates to:
  /// **'고객 요청사항'**
  String get pCustomerRequests;

  /// No description provided for @pHousehold.
  ///
  /// In ko, this message translates to:
  /// **'가구 정보'**
  String get pHousehold;

  /// No description provided for @pPets.
  ///
  /// In ko, this message translates to:
  /// **'반려동물'**
  String get pPets;

  /// No description provided for @pPetDog.
  ///
  /// In ko, this message translates to:
  /// **'강아지'**
  String get pPetDog;

  /// No description provided for @pPetCat.
  ///
  /// In ko, this message translates to:
  /// **'고양이'**
  String get pPetCat;

  /// No description provided for @pPetBird.
  ///
  /// In ko, this message translates to:
  /// **'새'**
  String get pPetBird;

  /// No description provided for @pPetFish.
  ///
  /// In ko, this message translates to:
  /// **'물고기'**
  String get pPetFish;

  /// No description provided for @pPetOther.
  ///
  /// In ko, this message translates to:
  /// **'기타 동물'**
  String get pPetOther;

  /// No description provided for @pAllergies.
  ///
  /// In ko, this message translates to:
  /// **'알레르기·민감 사항'**
  String get pAllergies;

  /// No description provided for @pPreferredProducts.
  ///
  /// In ko, this message translates to:
  /// **'선호 제품'**
  String get pPreferredProducts;

  /// No description provided for @pParking.
  ///
  /// In ko, this message translates to:
  /// **'주차'**
  String get pParking;

  /// No description provided for @pFloor.
  ///
  /// In ko, this message translates to:
  /// **'{floor}층'**
  String pFloor(String floor);

  /// No description provided for @pElevatorYes.
  ///
  /// In ko, this message translates to:
  /// **'엘리베이터 있음'**
  String get pElevatorYes;

  /// No description provided for @pElevatorNo.
  ///
  /// In ko, this message translates to:
  /// **'엘리베이터 없음'**
  String get pElevatorNo;

  /// No description provided for @pTeamMemo.
  ///
  /// In ko, this message translates to:
  /// **'팀 메모 (고객에게 보이지 않아요)'**
  String get pTeamMemo;

  /// No description provided for @pMemoSaved.
  ///
  /// In ko, this message translates to:
  /// **'메모를 저장했어요'**
  String get pMemoSaved;

  /// No description provided for @pPayoutBreakdown.
  ///
  /// In ko, this message translates to:
  /// **'정산 내역'**
  String get pPayoutBreakdown;

  /// No description provided for @pAfterBalance.
  ///
  /// In ko, this message translates to:
  /// **'고객 잔금 결제 후 정산돼요'**
  String get pAfterBalance;

  /// No description provided for @pChatOps.
  ///
  /// In ko, this message translates to:
  /// **'운영팀과 채팅'**
  String get pChatOps;

  /// No description provided for @pComplete.
  ///
  /// In ko, this message translates to:
  /// **'작업 완료 체크'**
  String get pComplete;

  /// No description provided for @pBeforePhotos.
  ///
  /// In ko, this message translates to:
  /// **'청소 전 사진'**
  String get pBeforePhotos;

  /// No description provided for @pAfterPhotos.
  ///
  /// In ko, this message translates to:
  /// **'청소 후 사진'**
  String get pAfterPhotos;

  /// No description provided for @pAddPhoto.
  ///
  /// In ko, this message translates to:
  /// **'사진 추가'**
  String get pAddPhoto;

  /// No description provided for @pChecklist.
  ///
  /// In ko, this message translates to:
  /// **'확인 항목'**
  String get pChecklist;

  /// No description provided for @pCheckInReasonTitle.
  ///
  /// In ko, this message translates to:
  /// **'도착 기록 없이 완료하는 이유'**
  String get pCheckInReasonTitle;

  /// No description provided for @pCheckInReasonHint.
  ///
  /// In ko, this message translates to:
  /// **'예: 앱에서 도착을 누르지 못했어요 (전화로 확인)'**
  String get pCheckInReasonHint;

  /// No description provided for @pCheck1.
  ///
  /// In ko, this message translates to:
  /// **'요청한 모든 공간을 청소했어요'**
  String get pCheck1;

  /// No description provided for @pCheck2.
  ///
  /// In ko, this message translates to:
  /// **'쓰레기를 정리하고 도구를 회수했어요'**
  String get pCheck2;

  /// No description provided for @pCheck3.
  ///
  /// In ko, this message translates to:
  /// **'창문·전기·수도를 확인했어요'**
  String get pCheck3;

  /// No description provided for @pCheck4.
  ///
  /// In ko, this message translates to:
  /// **'고객 요청사항을 반영했어요'**
  String get pCheck4;

  /// No description provided for @pCompleteCta.
  ///
  /// In ko, this message translates to:
  /// **'완료 처리'**
  String get pCompleteCta;

  /// No description provided for @pCompleteNeed.
  ///
  /// In ko, this message translates to:
  /// **'사진을 각 1장 이상 올리고 모든 항목을 체크해 주세요'**
  String get pCompleteNeed;

  /// No description provided for @pCompleted.
  ///
  /// In ko, this message translates to:
  /// **'수고하셨어요!'**
  String get pCompleted;

  /// No description provided for @pPayoutOn.
  ///
  /// In ko, this message translates to:
  /// **'{date}에 {amount} 정산 예정'**
  String pPayoutOn(String date, String amount);

  /// No description provided for @pPayoutWaiting.
  ///
  /// In ko, this message translates to:
  /// **'고객 잔금 결제 후 정산일이 정해져요'**
  String get pPayoutWaiting;

  /// No description provided for @pPendingPayout.
  ///
  /// In ko, this message translates to:
  /// **'정산 예정 금액'**
  String get pPendingPayout;

  /// No description provided for @pSettlements.
  ///
  /// In ko, this message translates to:
  /// **'정산 내역'**
  String get pSettlements;

  /// No description provided for @pS_waiting_balance.
  ///
  /// In ko, this message translates to:
  /// **'잔금 대기'**
  String get pS_waiting_balance;

  /// No description provided for @pS_pending.
  ///
  /// In ko, this message translates to:
  /// **'정산 예정'**
  String get pS_pending;

  /// No description provided for @pS_paid.
  ///
  /// In ko, this message translates to:
  /// **'지급 완료'**
  String get pS_paid;

  /// No description provided for @pS_held.
  ///
  /// In ko, this message translates to:
  /// **'보류'**
  String get pS_held;

  /// No description provided for @pReviews.
  ///
  /// In ko, this message translates to:
  /// **'고객 리뷰'**
  String get pReviews;

  /// No description provided for @pNoReviews.
  ///
  /// In ko, this message translates to:
  /// **'아직 리뷰가 없어요'**
  String get pNoReviews;

  /// No description provided for @pReplyLater.
  ///
  /// In ko, this message translates to:
  /// **'답글 기능은 곧 열려요'**
  String get pReplyLater;

  /// No description provided for @pServicesAreas.
  ///
  /// In ko, this message translates to:
  /// **'서비스 · 지역'**
  String get pServicesAreas;

  /// No description provided for @pPayoutAccount.
  ///
  /// In ko, this message translates to:
  /// **'정산 계좌'**
  String get pPayoutAccount;

  /// No description provided for @pBank.
  ///
  /// In ko, this message translates to:
  /// **'은행'**
  String get pBank;

  /// No description provided for @pAccountNumber.
  ///
  /// In ko, this message translates to:
  /// **'계좌번호'**
  String get pAccountNumber;

  /// No description provided for @pHolder.
  ///
  /// In ko, this message translates to:
  /// **'예금주'**
  String get pHolder;

  /// No description provided for @pVerified.
  ///
  /// In ko, this message translates to:
  /// **'확인 완료'**
  String get pVerified;

  /// No description provided for @pUnverified.
  ///
  /// In ko, this message translates to:
  /// **'확인 중'**
  String get pUnverified;

  /// No description provided for @pAccountSaved.
  ///
  /// In ko, this message translates to:
  /// **'계좌를 저장했어요. 변경 시 다시 확인돼요.'**
  String get pAccountSaved;

  /// No description provided for @pWorkSchedule.
  ///
  /// In ko, this message translates to:
  /// **'근무 일정'**
  String get pWorkSchedule;

  /// No description provided for @pWeekdays.
  ///
  /// In ko, this message translates to:
  /// **'근무 요일'**
  String get pWeekdays;

  /// No description provided for @pDayParts.
  ///
  /// In ko, this message translates to:
  /// **'근무 시간대'**
  String get pDayParts;

  /// No description provided for @pDaysOff.
  ///
  /// In ko, this message translates to:
  /// **'쉬는 날'**
  String get pDaysOff;

  /// No description provided for @pAddDayOff.
  ///
  /// In ko, this message translates to:
  /// **'쉬는 날 추가'**
  String get pAddDayOff;

  /// No description provided for @pSaved.
  ///
  /// In ko, this message translates to:
  /// **'저장했어요'**
  String get pSaved;

  /// No description provided for @pTeam.
  ///
  /// In ko, this message translates to:
  /// **'팀원'**
  String get pTeam;

  /// No description provided for @pOwner.
  ///
  /// In ko, this message translates to:
  /// **'대표'**
  String get pOwner;

  /// No description provided for @pInvited.
  ///
  /// In ko, this message translates to:
  /// **'초대됨'**
  String get pInvited;

  /// No description provided for @pInvite.
  ///
  /// In ko, this message translates to:
  /// **'팀원 초대'**
  String get pInvite;

  /// No description provided for @pInviteSent.
  ///
  /// In ko, this message translates to:
  /// **'초대 문자를 보냈어요'**
  String get pInviteSent;

  /// No description provided for @pRemove.
  ///
  /// In ko, this message translates to:
  /// **'내보내기'**
  String get pRemove;

  /// No description provided for @pNotifications.
  ///
  /// In ko, this message translates to:
  /// **'알림 설정'**
  String get pNotifications;

  /// No description provided for @pNotifyDirect.
  ///
  /// In ko, this message translates to:
  /// **'새 바로 예약 일감'**
  String get pNotifyDirect;

  /// No description provided for @pNotifyQuotes.
  ///
  /// In ko, this message translates to:
  /// **'견적 요청 · 결과'**
  String get pNotifyQuotes;

  /// No description provided for @pNotifyChat.
  ///
  /// In ko, this message translates to:
  /// **'운영팀 메시지'**
  String get pNotifyChat;

  /// No description provided for @pQuietNight.
  ///
  /// In ko, this message translates to:
  /// **'야간 방해 금지 (22–08시)'**
  String get pQuietNight;

  /// No description provided for @pNewInquiry.
  ///
  /// In ko, this message translates to:
  /// **'새 문의'**
  String get pNewInquiry;

  /// No description provided for @pTopic_settlement.
  ///
  /// In ko, this message translates to:
  /// **'정산'**
  String get pTopic_settlement;

  /// No description provided for @pTopic_reschedule.
  ///
  /// In ko, this message translates to:
  /// **'일정 변경 · 취소'**
  String get pTopic_reschedule;

  /// No description provided for @pTopic_app.
  ///
  /// In ko, this message translates to:
  /// **'앱 사용'**
  String get pTopic_app;

  /// No description provided for @pOpsTeam.
  ///
  /// In ko, this message translates to:
  /// **'운영팀'**
  String get pOpsTeam;

  /// No description provided for @pViewJob.
  ///
  /// In ko, this message translates to:
  /// **'일감 보기'**
  String get pViewJob;

  /// No description provided for @pBookingNo.
  ///
  /// In ko, this message translates to:
  /// **'예약번호 {n}'**
  String pBookingNo(String n);

  /// No description provided for @pSize.
  ///
  /// In ko, this message translates to:
  /// **'면적'**
  String get pSize;

  /// No description provided for @pSchedule.
  ///
  /// In ko, this message translates to:
  /// **'일정'**
  String get pSchedule;

  /// No description provided for @pSpace.
  ///
  /// In ko, this message translates to:
  /// **'공간 정보'**
  String get pSpace;

  /// No description provided for @pNavigate.
  ///
  /// In ko, this message translates to:
  /// **'길찾기'**
  String get pNavigate;

  /// No description provided for @pNavHint.
  ///
  /// In ko, this message translates to:
  /// **'방문 주소를 지도 앱에서 열어요. 앱이 없으면 웹 지도가 열려요.'**
  String get pNavHint;

  /// No description provided for @pOfflineSaved.
  ///
  /// In ko, this message translates to:
  /// **'신호가 없어요. 저장해 두고 연결되면 자동으로 보낼게요.'**
  String get pOfflineSaved;

  /// No description provided for @pPhotoRetry.
  ///
  /// In ko, this message translates to:
  /// **'다시 올리기'**
  String get pPhotoRetry;

  /// No description provided for @pPhotoWaiting.
  ///
  /// In ko, this message translates to:
  /// **'올리지 못한 사진은 신호가 돌아오면 자동으로 올라가요.'**
  String get pPhotoWaiting;

  /// No description provided for @pUploadedCount.
  ///
  /// In ko, this message translates to:
  /// **'{total}장 중 {done}장 업로드됨'**
  String pUploadedCount(String total, String done);

  /// No description provided for @payConfirmingTitle.
  ///
  /// In ko, this message translates to:
  /// **'결제 확인 중'**
  String get payConfirmingTitle;

  /// No description provided for @payConfirmingBody.
  ///
  /// In ko, this message translates to:
  /// **'결제가 카드사에 접수되어 확인하고 있어요. 다시 결제하지 마세요. 이 화면을 나가도 확인이 끝나면 예약 내역에 표시돼요.'**
  String get payConfirmingBody;

  /// No description provided for @apPgPickMethod.
  ///
  /// In ko, this message translates to:
  /// **'결제 수단을 골라 주세요'**
  String get apPgPickMethod;

  /// No description provided for @apPgConfirmTitle.
  ///
  /// In ko, this message translates to:
  /// **'결제 내용 확인'**
  String get apPgConfirmTitle;

  /// No description provided for @apPgConfirmBtn.
  ///
  /// In ko, this message translates to:
  /// **'결제 확인'**
  String get apPgConfirmBtn;

  /// No description provided for @apPgProcessing.
  ///
  /// In ko, this message translates to:
  /// **'결제를 처리하고 있어요'**
  String get apPgProcessing;

  /// No description provided for @apPgDoneTitle.
  ///
  /// In ko, this message translates to:
  /// **'결제가 완료됐어요'**
  String get apPgDoneTitle;

  /// No description provided for @apPgReceiptTitle.
  ///
  /// In ko, this message translates to:
  /// **'전자 영수증'**
  String get apPgReceiptTitle;

  /// No description provided for @apPgReceiptApproval.
  ///
  /// In ko, this message translates to:
  /// **'승인번호'**
  String get apPgReceiptApproval;

  /// No description provided for @apPgReceiptMethod.
  ///
  /// In ko, this message translates to:
  /// **'결제 수단'**
  String get apPgReceiptMethod;

  /// No description provided for @apPgReceiptAmount.
  ///
  /// In ko, this message translates to:
  /// **'결제 금액'**
  String get apPgReceiptAmount;

  /// No description provided for @apPgReceiptDone.
  ///
  /// In ko, this message translates to:
  /// **'확인'**
  String get apPgReceiptDone;

  /// No description provided for @apPgVaIssued.
  ///
  /// In ko, this message translates to:
  /// **'가상계좌가 발급됐어요 (테스트 계좌)'**
  String get apPgVaIssued;

  /// No description provided for @apPgTestBadge.
  ///
  /// In ko, this message translates to:
  /// **'테스트 결제'**
  String get apPgTestBadge;

  /// No description provided for @cIntPayout.
  ///
  /// In ko, this message translates to:
  /// **'파트너 지급'**
  String get cIntPayout;

  /// No description provided for @poTabSettlements.
  ///
  /// In ko, this message translates to:
  /// **'정산'**
  String get poTabSettlements;

  /// No description provided for @poTabPayouts.
  ///
  /// In ko, this message translates to:
  /// **'지급 내역'**
  String get poTabPayouts;

  /// No description provided for @poState_requested.
  ///
  /// In ko, this message translates to:
  /// **'요청됨'**
  String get poState_requested;

  /// No description provided for @poState_sent.
  ///
  /// In ko, this message translates to:
  /// **'전송됨'**
  String get poState_sent;

  /// No description provided for @poState_paid.
  ///
  /// In ko, this message translates to:
  /// **'지급 완료'**
  String get poState_paid;

  /// No description provided for @poState_failed.
  ///
  /// In ko, this message translates to:
  /// **'실패'**
  String get poState_failed;

  /// No description provided for @poProviderManual.
  ///
  /// In ko, this message translates to:
  /// **'직접 이체'**
  String get poProviderManual;

  /// No description provided for @poProviderToss.
  ///
  /// In ko, this message translates to:
  /// **'토스 지급대행'**
  String get poProviderToss;

  /// No description provided for @poShowAccount.
  ///
  /// In ko, this message translates to:
  /// **'계좌 보기'**
  String get poShowAccount;

  /// No description provided for @poAccountTitle.
  ///
  /// In ko, this message translates to:
  /// **'이체 정보'**
  String get poAccountTitle;

  /// No description provided for @poAccountBody.
  ///
  /// In ko, this message translates to:
  /// **'{holder} · {bank} · {account}\n{amount}원을 위 계좌로 보낸 뒤 확인을 눌러 주세요.'**
  String poAccountBody(
    String holder,
    String bank,
    String account,
    String amount,
  );

  /// No description provided for @poConfirmPaid.
  ///
  /// In ko, this message translates to:
  /// **'이체 완료로 표시'**
  String get poConfirmPaid;

  /// No description provided for @poMarkFailed.
  ///
  /// In ko, this message translates to:
  /// **'실패로 표시'**
  String get poMarkFailed;

  /// No description provided for @poReasonTitle.
  ///
  /// In ko, this message translates to:
  /// **'실패 사유'**
  String get poReasonTitle;

  /// No description provided for @poReasonHint.
  ///
  /// In ko, this message translates to:
  /// **'예: 계좌 오류, 이체 취소'**
  String get poReasonHint;

  /// No description provided for @poSend.
  ///
  /// In ko, this message translates to:
  /// **'토스로 지급 요청'**
  String get poSend;

  /// No description provided for @poSync.
  ///
  /// In ko, this message translates to:
  /// **'상태 확인'**
  String get poSync;

  /// No description provided for @poRetry.
  ///
  /// In ko, this message translates to:
  /// **'다시 시도'**
  String get poRetry;

  /// No description provided for @poNoPayouts.
  ///
  /// In ko, this message translates to:
  /// **'지급 내역이 없어요'**
  String get poNoPayouts;

  /// No description provided for @poRequestedToast.
  ///
  /// In ko, this message translates to:
  /// **'지급 요청 {n}건을 만들었어요'**
  String poRequestedToast(String n);

  /// No description provided for @poReasonRequired.
  ///
  /// In ko, this message translates to:
  /// **'사유를 입력해 주세요'**
  String get poReasonRequired;

  /// No description provided for @poRevealNote.
  ///
  /// In ko, this message translates to:
  /// **'계좌 정보는 조회 기록에 남아요'**
  String get poRevealNote;

  /// No description provided for @poSellerAction.
  ///
  /// In ko, this message translates to:
  /// **'판매자 등록'**
  String get poSellerAction;

  /// No description provided for @poSellerTitle.
  ///
  /// In ko, this message translates to:
  /// **'토스 판매자 등록'**
  String get poSellerTitle;

  /// No description provided for @poSellerHint.
  ///
  /// In ko, this message translates to:
  /// **'이 파트너의 확인된 정산 계좌로 등록해요. 사업자 정보만 입력해 주세요.'**
  String get poSellerHint;

  /// No description provided for @poSellerIndividual.
  ///
  /// In ko, this message translates to:
  /// **'개인'**
  String get poSellerIndividual;

  /// No description provided for @poSellerCompany.
  ///
  /// In ko, this message translates to:
  /// **'사업자'**
  String get poSellerCompany;

  /// No description provided for @poSellerName.
  ///
  /// In ko, this message translates to:
  /// **'이름'**
  String get poSellerName;

  /// No description provided for @poSellerRepresentative.
  ///
  /// In ko, this message translates to:
  /// **'대표자명'**
  String get poSellerRepresentative;

  /// No description provided for @poSellerRegNo.
  ///
  /// In ko, this message translates to:
  /// **'사업자등록번호 (숫자 10자리)'**
  String get poSellerRegNo;

  /// No description provided for @poSellerEmail.
  ///
  /// In ko, this message translates to:
  /// **'정산 이메일'**
  String get poSellerEmail;

  /// No description provided for @poSellerPhone.
  ///
  /// In ko, this message translates to:
  /// **'연락처'**
  String get poSellerPhone;

  /// No description provided for @poSellerSubmit.
  ///
  /// In ko, this message translates to:
  /// **'등록하기'**
  String get poSellerSubmit;

  /// No description provided for @poSellerDone.
  ///
  /// In ko, this message translates to:
  /// **'판매자 상태: {status}'**
  String poSellerDone(String status);

  /// No description provided for @poCheckToss.
  ///
  /// In ko, this message translates to:
  /// **'Toss에서 확인하기'**
  String get poCheckToss;

  /// No description provided for @poCheckPending.
  ///
  /// In ko, this message translates to:
  /// **'토스 기록에서 이 송금을 찾지 못했어요. 몇 분 뒤 다시 확인하거나, 토스 상점관리자를 직접 확인해 주세요.'**
  String get poCheckPending;

  /// No description provided for @poNotSent.
  ///
  /// In ko, this message translates to:
  /// **'송금되지 않았음을 확인'**
  String get poNotSent;

  /// No description provided for @poNotSentTitle.
  ///
  /// In ko, this message translates to:
  /// **'정말 송금되지 않았나요?'**
  String get poNotSentTitle;

  /// No description provided for @poNotSentBody.
  ///
  /// In ko, this message translates to:
  /// **'토스가 응답하지 않거나 기록에서 찾지 못해, 이 지급이 실제로 나갔는지 자동으로 확인할 수 없어요.\n\n토스페이먼츠 상점관리자에 로그인해 지급대행 내역에서 {name} 님, {amount} 건을 찾아 주세요.\n\n• 내역이 없거나 \'실패\' 또는 \'취소\'로 보이면 송금되지 않은 거예요. 아래에서 확인하면 이 지급이 실패로 바뀌고 다시 보낼 수 있어요. 이 지급에 묶인 예약은 다시 보낸 결과를 토스가 알려 줄 때까지 취소할 수 없어요.\n• \'요청됨\', \'처리 중\', \'완료\'로 보이면 돈이 나갔거나 나가는 중이에요. 확인하지 말고 나중에 \'Toss에서 확인하기\'를 다시 눌러 주세요.'**
  String poNotSentBody(String name, String amount);

  /// No description provided for @poNotSentWarning.
  ///
  /// In ko, this message translates to:
  /// **'잘못 확인하면 같은 정산이 파트너에게 두 번 지급될 수 있어요.'**
  String get poNotSentWarning;

  /// No description provided for @poNotSentChecked.
  ///
  /// In ko, this message translates to:
  /// **'토스 상점관리자에서 직접 확인했어요'**
  String get poNotSentChecked;

  /// No description provided for @poNotSentConfirm.
  ///
  /// In ko, this message translates to:
  /// **'송금되지 않음으로 표시'**
  String get poNotSentConfirm;

  /// No description provided for @poNotSentDone.
  ///
  /// In ko, this message translates to:
  /// **'실패로 표시했어요. 이제 다시 시도할 수 있어요.'**
  String get poNotSentDone;

  /// No description provided for @cgPeakFixedScope.
  ///
  /// In ko, this message translates to:
  /// **'정해진 가격·정기 청소에도 할증 적용'**
  String get cgPeakFixedScope;

  /// No description provided for @cgPeakFixedScopeHint.
  ///
  /// In ko, this message translates to:
  /// **'끄면 정해진 가격과 정기 청소는 기본 가격으로 예약돼요. 견적은 항상 할증을 보여줘요'**
  String get cgPeakFixedScopeHint;

  /// No description provided for @popularServices.
  ///
  /// In ko, this message translates to:
  /// **'인기 서비스'**
  String get popularServices;

  /// No description provided for @reviewsSeeAll.
  ///
  /// In ko, this message translates to:
  /// **'후기 전체 보기'**
  String get reviewsSeeAll;

  /// No description provided for @reviewsAllTitle.
  ///
  /// In ko, this message translates to:
  /// **'후기'**
  String get reviewsAllTitle;

  /// No description provided for @reviewsEmpty.
  ///
  /// In ko, this message translates to:
  /// **'아직 후기가 없어요'**
  String get reviewsEmpty;

  /// No description provided for @reviewMenu.
  ///
  /// In ko, this message translates to:
  /// **'후기 메뉴'**
  String get reviewMenu;

  /// No description provided for @oFlags.
  ///
  /// In ko, this message translates to:
  /// **'기능 스위치'**
  String get oFlags;

  /// No description provided for @oFlagBooking.
  ///
  /// In ko, this message translates to:
  /// **'예약'**
  String get oFlagBooking;

  /// No description provided for @oFlagChat.
  ///
  /// In ko, this message translates to:
  /// **'채팅'**
  String get oFlagChat;

  /// No description provided for @oFlagAi.
  ///
  /// In ko, this message translates to:
  /// **'AI 상담'**
  String get oFlagAi;

  /// No description provided for @oFlagPayments.
  ///
  /// In ko, this message translates to:
  /// **'결제'**
  String get oFlagPayments;

  /// No description provided for @oMaintenance.
  ///
  /// In ko, this message translates to:
  /// **'점검 모드'**
  String get oMaintenance;

  /// No description provided for @oMaintenanceHint.
  ///
  /// In ko, this message translates to:
  /// **'켜면 고객·파트너 앱이 점검 화면을 보여줘요. 콘솔은 계속 쓸 수 있어요.'**
  String get oMaintenanceHint;

  /// No description provided for @oMaintenanceMessage.
  ///
  /// In ko, this message translates to:
  /// **'점검 안내 문구'**
  String get oMaintenanceMessage;

  /// No description provided for @oClientErrors.
  ///
  /// In ko, this message translates to:
  /// **'앱 오류 보고'**
  String get oClientErrors;

  /// No description provided for @oClientErrorsHint.
  ///
  /// In ko, this message translates to:
  /// **'웹·Windows·콘솔에서 보고된 최근 오류예요. 개인정보는 자동으로 가려져요.'**
  String get oClientErrorsHint;

  /// No description provided for @oClientErrorsEmpty.
  ///
  /// In ko, this message translates to:
  /// **'최근 오류가 없어요'**
  String get oClientErrorsEmpty;

  /// No description provided for @oHeartbeat.
  ///
  /// In ko, this message translates to:
  /// **'업타임 하트비트'**
  String get oHeartbeat;

  /// No description provided for @oHeartbeatOn.
  ///
  /// In ko, this message translates to:
  /// **'연결됨. 서버가 살아 있으면 외부에서 알려줘요.'**
  String get oHeartbeatOn;

  /// No description provided for @oHeartbeatOff.
  ///
  /// In ko, this message translates to:
  /// **'설정 필요: 개발사에 업타임 하트비트 연결을 요청하세요.'**
  String get oHeartbeatOff;

  /// No description provided for @pvManage.
  ///
  /// In ko, this message translates to:
  /// **'동의 관리'**
  String get pvManage;

  /// No description provided for @pvOptional.
  ///
  /// In ko, this message translates to:
  /// **'선택'**
  String get pvOptional;

  /// No description provided for @pvTerms.
  ///
  /// In ko, this message translates to:
  /// **'이용약관 동의'**
  String get pvTerms;

  /// No description provided for @pvPrivacy.
  ///
  /// In ko, this message translates to:
  /// **'개인정보 수집·이용 동의'**
  String get pvPrivacy;

  /// No description provided for @pvOverseas.
  ///
  /// In ko, this message translates to:
  /// **'개인정보 국외 이전 동의'**
  String get pvOverseas;

  /// No description provided for @pvMarketing.
  ///
  /// In ko, this message translates to:
  /// **'마케팅 정보 수신 동의'**
  String get pvMarketing;

  /// No description provided for @pvMarketingHint.
  ///
  /// In ko, this message translates to:
  /// **'쿠폰과 이벤트 소식을 문자, 알림톡, 앱 푸시로 받아요. 언제든지 끌 수 있어요.'**
  String get pvMarketingHint;

  /// No description provided for @pvReconsent.
  ///
  /// In ko, this message translates to:
  /// **'개인정보 처리방침이 바뀌었어요. 다시 확인하고 동의해 주세요.'**
  String get pvReconsent;

  /// No description provided for @pvSaved.
  ///
  /// In ko, this message translates to:
  /// **'동의 내용을 저장했어요'**
  String get pvSaved;

  /// No description provided for @pvExport.
  ///
  /// In ko, this message translates to:
  /// **'내 데이터 내려받기'**
  String get pvExport;

  /// No description provided for @pvExportHint.
  ///
  /// In ko, this message translates to:
  /// **'회원님의 정보를 JSON 형식으로 보여 드려요. 복사해서 보관할 수 있어요.'**
  String get pvExportHint;

  /// No description provided for @pvCopy.
  ///
  /// In ko, this message translates to:
  /// **'복사'**
  String get pvCopy;

  /// No description provided for @pvCopied.
  ///
  /// In ko, this message translates to:
  /// **'복사했어요'**
  String get pvCopied;

  /// No description provided for @pvExportFailed.
  ///
  /// In ko, this message translates to:
  /// **'데이터를 불러오지 못했어요. 잠시 후 다시 시도해 주세요.'**
  String get pvExportFailed;

  /// No description provided for @prqTitle.
  ///
  /// In ko, this message translates to:
  /// **'탈퇴·개인정보 요청'**
  String get prqTitle;

  /// No description provided for @prqIntro.
  ///
  /// In ko, this message translates to:
  /// **'고객이 자료 사본을 받고 싶다거나 탈퇴를 원하면 전화번호로 찾아 처리하세요. 모든 처리는 기록에 남아요. 탈퇴는 되돌릴 수 없어요.'**
  String get prqIntro;

  /// No description provided for @prqPhone.
  ///
  /// In ko, this message translates to:
  /// **'고객 전화번호'**
  String get prqPhone;

  /// No description provided for @prqFind.
  ///
  /// In ko, this message translates to:
  /// **'찾기'**
  String get prqFind;

  /// No description provided for @prqNotFound.
  ///
  /// In ko, this message translates to:
  /// **'이 번호로 등록된 고객이 없어요.'**
  String get prqNotFound;

  /// No description provided for @prqBookings.
  ///
  /// In ko, this message translates to:
  /// **'예약 수'**
  String get prqBookings;

  /// No description provided for @prqExport.
  ///
  /// In ko, this message translates to:
  /// **'자료 사본 받기 (CSV)'**
  String get prqExport;

  /// No description provided for @prqExported.
  ///
  /// In ko, this message translates to:
  /// **'자료 사본을 저장했어요.'**
  String get prqExported;

  /// No description provided for @prqDelete.
  ///
  /// In ko, this message translates to:
  /// **'탈퇴 처리'**
  String get prqDelete;

  /// No description provided for @prqDeleteAdminOnly.
  ///
  /// In ko, this message translates to:
  /// **'탈퇴 처리는 관리자만 할 수 있어요.'**
  String get prqDeleteAdminOnly;

  /// No description provided for @prqDeleteAsk.
  ///
  /// In ko, this message translates to:
  /// **'고객 전화번호를 다시 입력하면 탈퇴가 처리돼요. 이름과 연락처 등 개인 정보는 지워지고, 되돌릴 수 없어요. 예약·결제 기록은 법에 따라 남아요.'**
  String get prqDeleteAsk;

  /// No description provided for @prqPhoneAgain.
  ///
  /// In ko, this message translates to:
  /// **'고객 전화번호 다시 입력'**
  String get prqPhoneAgain;

  /// No description provided for @prqPhoneMismatch.
  ///
  /// In ko, this message translates to:
  /// **'전화번호가 맞지 않아요.'**
  String get prqPhoneMismatch;

  /// No description provided for @prqDeleteDone.
  ///
  /// In ko, this message translates to:
  /// **'탈퇴 처리가 끝났어요.'**
  String get prqDeleteDone;

  /// No description provided for @prqFailed.
  ///
  /// In ko, this message translates to:
  /// **'처리하지 못했어요. 잠시 후 다시 시도해 주세요.'**
  String get prqFailed;

  /// No description provided for @prqLog.
  ///
  /// In ko, this message translates to:
  /// **'처리 기록'**
  String get prqLog;

  /// No description provided for @prqLogEmpty.
  ///
  /// In ko, this message translates to:
  /// **'아직 처리한 요청이 없어요.'**
  String get prqLogEmpty;

  /// No description provided for @prqKindExport.
  ///
  /// In ko, this message translates to:
  /// **'자료 사본'**
  String get prqKindExport;

  /// No description provided for @prqKindDelete.
  ///
  /// In ko, this message translates to:
  /// **'탈퇴'**
  String get prqKindDelete;

  /// No description provided for @prqStatusDone.
  ///
  /// In ko, this message translates to:
  /// **'완료'**
  String get prqStatusDone;

  /// No description provided for @prqStatusFailed.
  ///
  /// In ko, this message translates to:
  /// **'실패'**
  String get prqStatusFailed;

  /// No description provided for @prqBy.
  ///
  /// In ko, this message translates to:
  /// **'처리한 직원'**
  String get prqBy;

  /// No description provided for @cPfTitle.
  ///
  /// In ko, this message translates to:
  /// **'직원 프로필 · 검증'**
  String get cPfTitle;

  /// No description provided for @cPfTabChecklist.
  ///
  /// In ko, this message translates to:
  /// **'검증 체크리스트'**
  String get cPfTabChecklist;

  /// No description provided for @cPfTabProfile.
  ///
  /// In ko, this message translates to:
  /// **'프로필'**
  String get cPfTabProfile;

  /// No description provided for @cPfChecklistHelp.
  ///
  /// In ko, this message translates to:
  /// **'모든 항목을 체크해야 활동 중으로 승인할 수 있어요.'**
  String get cPfChecklistHelp;

  /// No description provided for @cPfItemIdentity.
  ///
  /// In ko, this message translates to:
  /// **'신분증 확인'**
  String get cPfItemIdentity;

  /// No description provided for @cPfItemTaxType.
  ///
  /// In ko, this message translates to:
  /// **'세금 유형 확인 (사업소득·근로소득)'**
  String get cPfItemTaxType;

  /// No description provided for @cPfItemExperience.
  ///
  /// In ko, this message translates to:
  /// **'경력 확인'**
  String get cPfItemExperience;

  /// No description provided for @cPfItemEmergency.
  ///
  /// In ko, this message translates to:
  /// **'비상연락처 확인'**
  String get cPfItemEmergency;

  /// No description provided for @cPfLegacyNote.
  ///
  /// In ko, this message translates to:
  /// **'이전에 승인된 직원이라 체크 기록이 없어요. 항목을 확인하고 저장해 주세요.'**
  String get cPfLegacyNote;

  /// No description provided for @cPfIncomplete.
  ///
  /// In ko, this message translates to:
  /// **'체크리스트를 모두 채워야 승인할 수 있어요.'**
  String get cPfIncomplete;

  /// No description provided for @cPfSaveChecklist.
  ///
  /// In ko, this message translates to:
  /// **'체크리스트 저장'**
  String get cPfSaveChecklist;

  /// No description provided for @cPfApprove.
  ///
  /// In ko, this message translates to:
  /// **'활동 중으로 승인'**
  String get cPfApprove;

  /// No description provided for @cPfPhoto.
  ///
  /// In ko, this message translates to:
  /// **'사진'**
  String get cPfPhoto;

  /// No description provided for @cPfPickPhoto.
  ///
  /// In ko, this message translates to:
  /// **'사진 올리기'**
  String get cPfPickPhoto;

  /// No description provided for @cPfBio.
  ///
  /// In ko, this message translates to:
  /// **'소개'**
  String get cPfBio;

  /// No description provided for @cPfEmployment.
  ///
  /// In ko, this message translates to:
  /// **'고용 형태'**
  String get cPfEmployment;

  /// No description provided for @cPfEmpFreelance.
  ///
  /// In ko, this message translates to:
  /// **'프리랜서'**
  String get cPfEmpFreelance;

  /// No description provided for @cPfEmpEmployee.
  ///
  /// In ko, this message translates to:
  /// **'직원'**
  String get cPfEmpEmployee;

  /// No description provided for @cPfEmpContract.
  ///
  /// In ko, this message translates to:
  /// **'위탁'**
  String get cPfEmpContract;

  /// No description provided for @cPfEmergency.
  ///
  /// In ko, this message translates to:
  /// **'비상연락처'**
  String get cPfEmergency;

  /// No description provided for @cPfEmergencyHelp.
  ///
  /// In ko, this message translates to:
  /// **'숫자와 - 만 입력해요. 암호화되어 저장되고, 열람할 때마다 기록이 남아요.'**
  String get cPfEmergencyHelp;

  /// No description provided for @cPfHiredOn.
  ///
  /// In ko, this message translates to:
  /// **'입사일'**
  String get cPfHiredOn;

  /// No description provided for @cPfNoDate.
  ///
  /// In ko, this message translates to:
  /// **'입력 안 함'**
  String get cPfNoDate;

  /// No description provided for @cPfPayee.
  ///
  /// In ko, this message translates to:
  /// **'주민등록번호 또는 사업자등록번호'**
  String get cPfPayee;

  /// No description provided for @cPfPayeeHelp.
  ///
  /// In ko, this message translates to:
  /// **'지급명세서 작성에만 쓰며 암호화하여 보관해요. 파트너 동의를 받은 뒤 입력하세요. 열람할 때마다 기록이 남아요.'**
  String get cPfPayeeHelp;

  /// No description provided for @cPfPayeeSaved.
  ///
  /// In ko, this message translates to:
  /// **'등록됨: {masked}'**
  String cPfPayeeSaved(String masked);

  /// No description provided for @cPfPayeeReveal.
  ///
  /// In ko, this message translates to:
  /// **'원본 보기 (본인 인증 필요)'**
  String get cPfPayeeReveal;

  /// No description provided for @cPfPayeeRevealTitle.
  ///
  /// In ko, this message translates to:
  /// **'식별번호'**
  String get cPfPayeeRevealTitle;

  /// No description provided for @cPfPayeeRevealBody.
  ///
  /// In ko, this message translates to:
  /// **'열람 기록이 남았어요. 화면을 닫은 뒤에는 다시 볼 수 없어요.'**
  String get cPfPayeeRevealBody;

  /// No description provided for @err_invalid_payee_identifier.
  ///
  /// In ko, this message translates to:
  /// **'주민등록번호(13자리) 또는 사업자등록번호(10자리)를 확인해 주세요.'**
  String get err_invalid_payee_identifier;

  /// No description provided for @cPfSaveProfile.
  ///
  /// In ko, this message translates to:
  /// **'프로필 저장'**
  String get cPfSaveProfile;

  /// No description provided for @err_checklist_incomplete.
  ///
  /// In ko, this message translates to:
  /// **'체크리스트 항목을 모두 체크해야 승인할 수 있어요.'**
  String get err_checklist_incomplete;

  /// No description provided for @err_invalid_checklist.
  ///
  /// In ko, this message translates to:
  /// **'체크리스트 항목이 올바르지 않아요. 화면을 새로고침해 주세요.'**
  String get err_invalid_checklist;

  /// No description provided for @err_invalid_emergency_contact.
  ///
  /// In ko, this message translates to:
  /// **'비상연락처는 숫자와 - 만 넣어 주세요. (30자 이내)'**
  String get err_invalid_emergency_contact;

  /// No description provided for @err_invalid_employment_type.
  ///
  /// In ko, this message translates to:
  /// **'고용 형태를 목록에서 골라 주세요.'**
  String get err_invalid_employment_type;

  /// No description provided for @err_invalid_photo.
  ///
  /// In ko, this message translates to:
  /// **'사진은 직접 올린 파일만 쓸 수 있어요. 다시 올려 주세요.'**
  String get err_invalid_photo;

  /// No description provided for @err_invalid_bio.
  ///
  /// In ko, this message translates to:
  /// **'소개는 500자 이내로 적어 주세요.'**
  String get err_invalid_bio;

  /// No description provided for @pQualityScore.
  ///
  /// In ko, this message translates to:
  /// **'품질 점수'**
  String get pQualityScore;

  /// No description provided for @pQualityNone.
  ///
  /// In ko, this message translates to:
  /// **'아직 점수가 없어요. 일감을 진행하면 점수가 만들어져요'**
  String get pQualityNone;

  /// No description provided for @pQualityReadOnly.
  ///
  /// In ko, this message translates to:
  /// **'점수는 주기적으로 다시 계산돼요. 이 화면에서는 보기만 할 수 있어요'**
  String get pQualityReadOnly;

  /// No description provided for @pQualityOk.
  ///
  /// In ko, this message translates to:
  /// **'정상'**
  String get pQualityOk;

  /// No description provided for @pQualityWarning.
  ///
  /// In ko, this message translates to:
  /// **'주의 필요'**
  String get pQualityWarning;

  /// No description provided for @pQualityPaused.
  ///
  /// In ko, this message translates to:
  /// **'일시 중지 · 새 일감을 받을 수 없어요'**
  String get pQualityPaused;

  /// No description provided for @pQualityOverridden.
  ///
  /// In ko, this message translates to:
  /// **'운영팀이 중지를 풀었어요'**
  String get pQualityOverridden;

  /// No description provided for @pQualityComponents.
  ///
  /// In ko, this message translates to:
  /// **'항목별 점수'**
  String get pQualityComponents;

  /// No description provided for @pQualityRating.
  ///
  /// In ko, this message translates to:
  /// **'고객 별점'**
  String get pQualityRating;

  /// No description provided for @pQualityCompletion.
  ///
  /// In ko, this message translates to:
  /// **'배정 일감 완료'**
  String get pQualityCompletion;

  /// No description provided for @pQualityOnTime.
  ///
  /// In ko, this message translates to:
  /// **'정시 도착'**
  String get pQualityOnTime;

  /// No description provided for @pQualityReliability.
  ///
  /// In ko, this message translates to:
  /// **'취소·노쇼 관리'**
  String get pQualityReliability;

  /// No description provided for @pQualityComplaints.
  ///
  /// In ko, this message translates to:
  /// **'불만 관리'**
  String get pQualityComplaints;

  /// No description provided for @pQualityTips.
  ///
  /// In ko, this message translates to:
  /// **'개선 팁'**
  String get pQualityTips;

  /// No description provided for @pTipImproveRating.
  ///
  /// In ko, this message translates to:
  /// **'고객 별점을 올리려면 마무리 점검을 꼼꼼히 해 보세요'**
  String get pTipImproveRating;

  /// No description provided for @pTipCompleteAssigned.
  ///
  /// In ko, this message translates to:
  /// **'배정받은 일감은 끝까지 완료해 주세요'**
  String get pTipCompleteAssigned;

  /// No description provided for @pTipCheckInOnTime.
  ///
  /// In ko, this message translates to:
  /// **'약속 시간에 맞춰 도착 체크인을 해 주세요'**
  String get pTipCheckInOnTime;

  /// No description provided for @pTipAvoidCancellations.
  ///
  /// In ko, this message translates to:
  /// **'취소와 노쇼를 줄여 주세요'**
  String get pTipAvoidCancellations;

  /// No description provided for @pTipReduceComplaints.
  ///
  /// In ko, this message translates to:
  /// **'접수된 불만을 줄여 주세요'**
  String get pTipReduceComplaints;

  /// No description provided for @err_quality_paused.
  ///
  /// In ko, this message translates to:
  /// **'이 파트너는 품질 점수 때문에 일감을 받을 수 없어요. 다른 파트너를 골라 주세요.'**
  String get err_quality_paused;

  /// No description provided for @err_training_required.
  ///
  /// In ko, this message translates to:
  /// **'필수 교육을 마치지 않은 파트너예요. 교육을 끝낸 파트너를 골라 주세요.'**
  String get err_training_required;

  /// No description provided for @err_no_partner_available.
  ///
  /// In ko, this message translates to:
  /// **'지금 이 일감을 맡을 수 있는 파트너가 없어요.'**
  String get err_no_partner_available;

  /// No description provided for @err_reassign_closed.
  ///
  /// In ko, this message translates to:
  /// **'이 일감은 지금 배정을 바꿀 수 없어요. 상태를 확인해 주세요.'**
  String get err_reassign_closed;

  /// No description provided for @cQualityScore.
  ///
  /// In ko, this message translates to:
  /// **'품질 점수'**
  String get cQualityScore;

  /// No description provided for @cQualityNone.
  ///
  /// In ko, this message translates to:
  /// **'점수 없음'**
  String get cQualityNone;

  /// No description provided for @cQualityOk.
  ///
  /// In ko, this message translates to:
  /// **'정상'**
  String get cQualityOk;

  /// No description provided for @cQualityWarning.
  ///
  /// In ko, this message translates to:
  /// **'주의'**
  String get cQualityWarning;

  /// No description provided for @cQualityPaused.
  ///
  /// In ko, this message translates to:
  /// **'배정 중지'**
  String get cQualityPaused;

  /// No description provided for @cQualityOverridden.
  ///
  /// In ko, this message translates to:
  /// **'중지 해제'**
  String get cQualityOverridden;

  /// No description provided for @cQualityTips.
  ///
  /// In ko, this message translates to:
  /// **'개선 팁'**
  String get cQualityTips;

  /// No description provided for @cQualityLastCalc.
  ///
  /// In ko, this message translates to:
  /// **'자동 계산 결과예요'**
  String get cQualityLastCalc;

  /// No description provided for @qaHomeType.
  ///
  /// In ko, this message translates to:
  /// **'집 유형'**
  String get qaHomeType;

  /// No description provided for @homeType_one_two_room.
  ///
  /// In ko, this message translates to:
  /// **'원룸·투룸'**
  String get homeType_one_two_room;

  /// No description provided for @homeType_apartment.
  ///
  /// In ko, this message translates to:
  /// **'아파트'**
  String get homeType_apartment;

  /// No description provided for @homeType_villa_house.
  ///
  /// In ko, this message translates to:
  /// **'빌라·주택'**
  String get homeType_villa_house;

  /// No description provided for @qaCleaningType.
  ///
  /// In ko, this message translates to:
  /// **'청소 종류'**
  String get qaCleaningType;

  /// No description provided for @qaLuggage.
  ///
  /// In ko, this message translates to:
  /// **'짐 상태'**
  String get qaLuggage;

  /// No description provided for @qaLayout.
  ///
  /// In ko, this message translates to:
  /// **'집 구조'**
  String get qaLayout;

  /// No description provided for @qaFloor.
  ///
  /// In ko, this message translates to:
  /// **'층수'**
  String get qaFloor;

  /// No description provided for @qaFloorLow.
  ///
  /// In ko, this message translates to:
  /// **'1~2층'**
  String get qaFloorLow;

  /// No description provided for @qaFloorHigh.
  ///
  /// In ko, this message translates to:
  /// **'3층 이상'**
  String get qaFloorHigh;

  /// No description provided for @quoteUnknown.
  ///
  /// In ko, this message translates to:
  /// **'미입력'**
  String get quoteUnknown;

  /// No description provided for @qaPeak.
  ///
  /// In ko, this message translates to:
  /// **'주말·공휴일·저녁 할증'**
  String get qaPeak;

  /// No description provided for @previewRequestCard.
  ///
  /// In ko, this message translates to:
  /// **'예약 요청 카드'**
  String get previewRequestCard;

  /// No description provided for @previewQuoteCard.
  ///
  /// In ko, this message translates to:
  /// **'견적 카드 · {amount}'**
  String previewQuoteCard(String amount);

  /// No description provided for @nameNone.
  ///
  /// In ko, this message translates to:
  /// **'이름 없음'**
  String get nameNone;

  /// No description provided for @qaTotal.
  ///
  /// In ko, this message translates to:
  /// **'합계'**
  String get qaTotal;

  /// No description provided for @qaVat.
  ///
  /// In ko, this message translates to:
  /// **'부가세 10%'**
  String get qaVat;

  /// No description provided for @quoteSizeTitle.
  ///
  /// In ko, this message translates to:
  /// **'선택한 구조와 저장된 평수가 달라요'**
  String get quoteSizeTitle;

  /// No description provided for @quoteSizeBody.
  ///
  /// In ko, this message translates to:
  /// **'이 주소는 {size}이라 {layout} 구조와 맞지 않을 수 있어요.'**
  String quoteSizeBody(String size, String layout);

  /// No description provided for @quoteSizeChangeLayout.
  ///
  /// In ko, this message translates to:
  /// **'구조 바꾸기'**
  String get quoteSizeChangeLayout;

  /// No description provided for @quoteSizeChangeSize.
  ///
  /// In ko, this message translates to:
  /// **'평수 고치기'**
  String get quoteSizeChangeSize;

  /// No description provided for @partnerAppTitle.
  ///
  /// In ko, this message translates to:
  /// **'{brand} 파트너'**
  String partnerAppTitle(String brand);

  /// No description provided for @rbLegalOpenWeb.
  ///
  /// In ko, this message translates to:
  /// **'웹 페이지로 보기'**
  String get rbLegalOpenWeb;

  /// No description provided for @cRbNameEn.
  ///
  /// In ko, this message translates to:
  /// **'영문 이름'**
  String get cRbNameEn;

  /// No description provided for @cRbShortName.
  ///
  /// In ko, this message translates to:
  /// **'짧은 이름 (12자 이내: 문자 맨 앞 [ ] 안의 이름, 결제 이름(○○ 예약금)·알림 채널 이름, 홈 화면 이름)'**
  String get cRbShortName;

  /// No description provided for @cRbTagline.
  ///
  /// In ko, this message translates to:
  /// **'한 줄 소개'**
  String get cRbTagline;

  /// No description provided for @cRbTaglineEn.
  ///
  /// In ko, this message translates to:
  /// **'영문 한 줄 소개'**
  String get cRbTaglineEn;

  /// No description provided for @cRbPrivacyEmail.
  ///
  /// In ko, this message translates to:
  /// **'개인정보 문의 이메일'**
  String get cRbPrivacyEmail;

  /// No description provided for @cRbLetterMark.
  ///
  /// In ko, this message translates to:
  /// **'글자 로고 만들기'**
  String get cRbLetterMark;

  /// No description provided for @cRbNoLogoWarn.
  ///
  /// In ko, this message translates to:
  /// **'로고가 없어서 기본 로고가 보여요. 로고를 올리거나 이름 첫 글자로 글자 로고를 만드세요.'**
  String get cRbNoLogoWarn;

  /// No description provided for @cRbPreviewTitle.
  ///
  /// In ko, this message translates to:
  /// **'이렇게 보여요'**
  String get cRbPreviewTitle;

  /// No description provided for @cRbPreviewBody.
  ///
  /// In ko, this message translates to:
  /// **'저장하면 이 이미지들을 올리고 모든 화면에 바로 적용해요.'**
  String get cRbPreviewBody;

  /// No description provided for @cRbSlotFavicon.
  ///
  /// In ko, this message translates to:
  /// **'브라우저 탭'**
  String get cRbSlotFavicon;

  /// No description provided for @cRbSlotAppIcon.
  ///
  /// In ko, this message translates to:
  /// **'앱 아이콘'**
  String get cRbSlotAppIcon;

  /// No description provided for @cRbSlotMaskable.
  ///
  /// In ko, this message translates to:
  /// **'홈 화면 아이콘'**
  String get cRbSlotMaskable;

  /// No description provided for @cRbSlotShare.
  ///
  /// In ko, this message translates to:
  /// **'공유 카드'**
  String get cRbSlotShare;

  /// No description provided for @cRbMaking.
  ///
  /// In ko, this message translates to:
  /// **'이미지를 만들고 있어요'**
  String get cRbMaking;

  /// No description provided for @cRbUploading.
  ///
  /// In ko, this message translates to:
  /// **'이미지 올리는 중 ({done}/{total})'**
  String cRbUploading(String done, String total);

  /// No description provided for @cRbDeriveFailed.
  ///
  /// In ko, this message translates to:
  /// **'로고로 이미지를 만들지 못했어요. 다른 PNG나 JPG 파일로 해 보세요.'**
  String get cRbDeriveFailed;

  /// No description provided for @cRbAppliedTitle.
  ///
  /// In ko, this message translates to:
  /// **'저장했어요. 이렇게 적용돼요'**
  String get cRbAppliedTitle;

  /// No description provided for @cRbAppliedList.
  ///
  /// In ko, this message translates to:
  /// **'· 바로: 문자·알림톡·결제 이름, 검색 페이지\n· 다음에 열 때: 홈페이지·약관 페이지, 아이콘, 공유 이미지, 예전 버전 앱\n· 다음 요청 때: 웹 앱과 이번 버전 이후 앱 (고객·파트너·관리)\n· 스토어 빌드 후: 앱 이름·아이콘·앱 ID (스토어 앱 빌드 카드)\n· 직접 바꿔야 해요: PG 가맹점 이름, 카카오 채널 이름, 스토어 등록 정보'**
  String get cRbAppliedList;

  /// No description provided for @cRbStoreTitle.
  ///
  /// In ko, this message translates to:
  /// **'스토어 앱 빌드'**
  String get cRbStoreTitle;

  /// No description provided for @cRbStoreBody.
  ///
  /// In ko, this message translates to:
  /// **'앱 이름·아이콘·앱 ID·네이버 로그인 주소는 스토어에 새 빌드를 올려야 바뀌어요.'**
  String get cRbStoreBody;

  /// No description provided for @cRbStoreNone.
  ///
  /// In ko, this message translates to:
  /// **'마지막 빌드 이후 바뀐 것이 없어요'**
  String get cRbStoreNone;

  /// No description provided for @cRbStoreChanged.
  ///
  /// In ko, this message translates to:
  /// **'마지막 빌드 이후 바뀐 것: {items}'**
  String cRbStoreChanged(String items);

  /// No description provided for @cRbStoreItemName.
  ///
  /// In ko, this message translates to:
  /// **'이름'**
  String get cRbStoreItemName;

  /// No description provided for @cRbStoreItemIcon.
  ///
  /// In ko, this message translates to:
  /// **'아이콘'**
  String get cRbStoreItemIcon;

  /// No description provided for @cRbStoreItemColor.
  ///
  /// In ko, this message translates to:
  /// **'색'**
  String get cRbStoreItemColor;

  /// No description provided for @cRbStoreItemAppIds.
  ///
  /// In ko, this message translates to:
  /// **'앱 ID'**
  String get cRbStoreItemAppIds;

  /// No description provided for @cRbStoreItemDomain.
  ///
  /// In ko, this message translates to:
  /// **'도메인'**
  String get cRbStoreItemDomain;

  /// No description provided for @cRbStoreBuildUrl.
  ///
  /// In ko, this message translates to:
  /// **'빌드 페이지 주소'**
  String get cRbStoreBuildUrl;

  /// No description provided for @cRbStoreOpen.
  ///
  /// In ko, this message translates to:
  /// **'빌드 페이지 열기'**
  String get cRbStoreOpen;

  /// No description provided for @cRbStoreAck.
  ///
  /// In ko, this message translates to:
  /// **'빌드했어요'**
  String get cRbStoreAck;

  /// No description provided for @cRbStoreAcked.
  ///
  /// In ko, this message translates to:
  /// **'빌드했다고 기록했어요'**
  String get cRbStoreAcked;

  /// No description provided for @cRbStoreLastAck.
  ///
  /// In ko, this message translates to:
  /// **'마지막 빌드 기록: {date}'**
  String cRbStoreLastAck(String date);

  /// No description provided for @cRbStoreBuildTimeTitle.
  ///
  /// In ko, this message translates to:
  /// **'새 빌드를 올려야 바뀌는 것'**
  String get cRbStoreBuildTimeTitle;

  /// No description provided for @cRbStoreBuildTimeList.
  ///
  /// In ko, this message translates to:
  /// **'· 앱 ID (새 ID는 새 스토어 앱이에요)\n· 홈 화면 이름, 앱 아이콘, 시작 화면\n· 스토어 등록 문구, 스크린샷, 개인정보 주소\n· 서명 키와 애플 팀\n· Firebase 설정 파일 (콘솔의 FCM 키와 같은 프로젝트)\n· 카카오·네이버·구글 앱 키\n· 앱 링크 주소 (네이버 로그인)\n· 처음 접속하는 서버 주소 (이후 이동은 앱이 알아서 따라가요)\n· 처음 열 때 잠깐 보이는 기본 브랜드\n· 앱에 들어 있는 언어'**
  String get cRbStoreBuildTimeList;

  /// No description provided for @cRbStoreOutsideTitle.
  ///
  /// In ko, this message translates to:
  /// **'다른 곳에서 직접 바꿔야 하는 것'**
  String get cRbStoreOutsideTitle;

  /// No description provided for @cRbStoreOutsideList.
  ///
  /// In ko, this message translates to:
  /// **'· 카드 명세서의 가맹점 이름 (포트원·토스)\n· 카카오 채널 이름과 알림톡 문구 (카카오 승인)\n· 문자 발신번호 등록\n· 소셜 로그인 동의 화면의 앱 이름\n· 스토어 등록 이름'**
  String get cRbStoreOutsideList;

  /// No description provided for @cRbDomainTitle.
  ///
  /// In ko, this message translates to:
  /// **'도메인'**
  String get cRbDomainTitle;

  /// No description provided for @cRbDomainCurrent.
  ///
  /// In ko, this message translates to:
  /// **'지금 주소: {host}'**
  String cRbDomainCurrent(String host);

  /// No description provided for @cRbDomainAliases.
  ///
  /// In ko, this message translates to:
  /// **'예전 주소 (계속 연결돼요)'**
  String get cRbDomainAliases;

  /// No description provided for @cRbDomainChange.
  ///
  /// In ko, this message translates to:
  /// **'도메인 바꾸기'**
  String get cRbDomainChange;

  /// No description provided for @cRbDomainNew.
  ///
  /// In ko, this message translates to:
  /// **'새 도메인 (예: example.co.kr)'**
  String get cRbDomainNew;

  /// No description provided for @cRbDomainInvalid.
  ///
  /// In ko, this message translates to:
  /// **'도메인 형식이 아니거나 지금 주소와 같아요. https:// 없이 example.co.kr 처럼 넣어 주세요. 한글 도메인은 xn--로 시작하는 주소로 넣어 주세요'**
  String get cRbDomainInvalid;

  /// No description provided for @cRbDomainCheck.
  ///
  /// In ko, this message translates to:
  /// **'DNS 확인'**
  String get cRbDomainCheck;

  /// No description provided for @cRbDomainChecking.
  ///
  /// In ko, this message translates to:
  /// **'DNS를 확인하고 있어요'**
  String get cRbDomainChecking;

  /// No description provided for @cRbDomainDnsOk.
  ///
  /// In ko, this message translates to:
  /// **'A 레코드가 이 서버({ip})를 가리켜요'**
  String cRbDomainDnsOk(String ip);

  /// No description provided for @cRbDomainDnsBad.
  ///
  /// In ko, this message translates to:
  /// **'A 레코드를 이 서버 IP {ip}로 바꿔 주세요. 지금 값: {found}'**
  String cRbDomainDnsBad(String ip, String found);

  /// No description provided for @cRbDomainDnsAaaa.
  ///
  /// In ko, this message translates to:
  /// **'AAAA 레코드가 다른 곳을 가리켜요. 지우거나 이 서버 주소로 바꿔 주세요.'**
  String get cRbDomainDnsAaaa;

  /// No description provided for @cRbDomainDnsNone.
  ///
  /// In ko, this message translates to:
  /// **'없음'**
  String get cRbDomainDnsNone;

  /// No description provided for @cRbDomainWhatTitle.
  ///
  /// In ko, this message translates to:
  /// **'무엇이 바뀌나요'**
  String get cRbDomainWhatTitle;

  /// No description provided for @cRbDomainWhatList.
  ///
  /// In ko, this message translates to:
  /// **'· 홈페이지와 웹 앱 주소가 새 도메인으로 옮겨가요\n· 서비스가 30초쯤 멈춰요\n· 설치된 앱은 예전 주소로 계속 작동해요. 다음 스토어 빌드부터 나오는 앱은 다음 실행 때 새 주소로 자동으로 옮겨가요\n· 바깥 서비스(결제·로그인·검색)에 새 주소를 넣어야 해요. 옮긴 뒤 목록을 보여 드려요\n· 예전 주소는 직접 닫을 때까지 계속 연결돼요\n· 웹에서는 새 주소에서 다시 로그인해야 해요'**
  String get cRbDomainWhatList;

  /// No description provided for @cRbDomainApply.
  ///
  /// In ko, this message translates to:
  /// **'바꾸기'**
  String get cRbDomainApply;

  /// No description provided for @cRbDomainRunning.
  ///
  /// In ko, this message translates to:
  /// **'바꾸는 중이에요. 서비스가 30초쯤 멈춰요.'**
  String get cRbDomainRunning;

  /// No description provided for @cRbDomainDone.
  ///
  /// In ko, this message translates to:
  /// **'{domain}(으)로 바꿨어요'**
  String cRbDomainDone(String domain);

  /// No description provided for @cRbDomainOpenNew.
  ///
  /// In ko, this message translates to:
  /// **'새 주소로 열기'**
  String get cRbDomainOpenNew;

  /// No description provided for @cRbDomainRolledBack.
  ///
  /// In ko, this message translates to:
  /// **'되돌렸어요: {reason}'**
  String cRbDomainRolledBack(String reason);

  /// No description provided for @cRbDomainRejected.
  ///
  /// In ko, this message translates to:
  /// **'서버가 거절했어요: {reason}'**
  String cRbDomainRejected(String reason);

  /// No description provided for @cRbDomainFailed.
  ///
  /// In ko, this message translates to:
  /// **'바꾸지 못했어요: {reason}'**
  String cRbDomainFailed(String reason);

  /// No description provided for @cRbDomainOldAgent.
  ///
  /// In ko, this message translates to:
  /// **'서버 프로그램이 예전 버전이에요. 설치 명령을 한 번 다시 실행한 뒤 바꿔 주세요 (클라우드 콘솔의 브라우저 SSH에서, 설치 안내서 00번 명령. 데이터는 그대로예요).'**
  String get cRbDomainOldAgent;

  /// No description provided for @cRbDomainNoReason.
  ///
  /// In ko, this message translates to:
  /// **'이유를 받지 못했어요'**
  String get cRbDomainNoReason;

  /// No description provided for @cRbDomainRetire.
  ///
  /// In ko, this message translates to:
  /// **'닫기'**
  String get cRbDomainRetire;

  /// No description provided for @cRbRetireTitle.
  ///
  /// In ko, this message translates to:
  /// **'{host} 닫기'**
  String cRbRetireTitle(String host);

  /// No description provided for @cRbRetireBody.
  ///
  /// In ko, this message translates to:
  /// **'닫으면 이 주소로 접속하는 앱이 더는 연결되지 않아요. 지금 최소 앱 버전: 고객 {customer}, 파트너 {partner}.'**
  String cRbRetireBody(String customer, String partner);

  /// No description provided for @cRbRetireConfirm.
  ///
  /// In ko, this message translates to:
  /// **'새 주소로 만든 스토어 앱이 나왔고 최소 앱 버전을 올렸어요'**
  String get cRbRetireConfirm;

  /// No description provided for @cRbRetired.
  ///
  /// In ko, this message translates to:
  /// **'예전 주소를 닫았어요'**
  String get cRbRetired;

  /// No description provided for @cRbApprovalTitle.
  ///
  /// In ko, this message translates to:
  /// **'서버 승인 코드'**
  String get cRbApprovalTitle;

  /// No description provided for @cRbApprovalBody.
  ///
  /// In ko, this message translates to:
  /// **'인증 앱의 서버 승인 코드 6자리를 넣으세요. 사장님 코드와 달라요.'**
  String get cRbApprovalBody;

  /// No description provided for @cRbApprovalNoSummary.
  ///
  /// In ko, this message translates to:
  /// **'서버가 쓴 작업 내용을 읽지 못했거나 입력한 도메인과 달라요. 승인하지 마세요.'**
  String get cRbApprovalNoSummary;

  /// No description provided for @cRbApprovalEnter.
  ///
  /// In ko, this message translates to:
  /// **'승인 코드 넣기'**
  String get cRbApprovalEnter;

  /// No description provided for @cRbChecklistTitle.
  ///
  /// In ko, this message translates to:
  /// **'옮긴 뒤 할 일'**
  String get cRbChecklistTitle;

  /// No description provided for @cRbChecklistHint.
  ///
  /// In ko, this message translates to:
  /// **'바깥 서비스마다 새 값을 복사해 넣고 체크하세요.'**
  String get cRbChecklistHint;

  /// No description provided for @cRbCheck_portone_webhook.
  ///
  /// In ko, this message translates to:
  /// **'포트원 콘솔 → 웹훅 주소'**
  String get cRbCheck_portone_webhook;

  /// No description provided for @cRbCheck_toss_payments_webhook.
  ///
  /// In ko, this message translates to:
  /// **'토스페이먼츠 개발자센터 → 웹훅'**
  String get cRbCheck_toss_payments_webhook;

  /// No description provided for @cRbCheck_toss_payouts_webhook.
  ///
  /// In ko, this message translates to:
  /// **'토스 지급대행 웹훅'**
  String get cRbCheck_toss_payouts_webhook;

  /// No description provided for @cRbCheck_pg_site_url.
  ///
  /// In ko, this message translates to:
  /// **'PG 계약의 사이트 주소 (다시 심사할 수 있어요)'**
  String get cRbCheck_pg_site_url;

  /// No description provided for @cRbCheck_naver_callback.
  ///
  /// In ko, this message translates to:
  /// **'네이버 개발자센터 → Callback URL 추가 (예전 앱이 있는 동안 예전 값도 두세요)'**
  String get cRbCheck_naver_callback;

  /// No description provided for @cRbCheck_naver_service_url.
  ///
  /// In ko, this message translates to:
  /// **'네이버 개발자센터 → 서비스 URL'**
  String get cRbCheck_naver_service_url;

  /// No description provided for @cRbCheck_kakao_site_domain.
  ///
  /// In ko, this message translates to:
  /// **'카카오 개발자센터 → 플랫폼 → Web (등록했다면)'**
  String get cRbCheck_kakao_site_domain;

  /// No description provided for @cRbCheck_google_consent.
  ///
  /// In ko, this message translates to:
  /// **'Google Cloud 동의 화면: 홈페이지·개인정보 주소 (설정했다면)'**
  String get cRbCheck_google_consent;

  /// No description provided for @cRbCheck_search_console.
  ///
  /// In ko, this message translates to:
  /// **'Google Search Console: 새 속성, 인증 코드는 사업자 정보에'**
  String get cRbCheck_search_console;

  /// No description provided for @cRbCheck_naver_search_advisor.
  ///
  /// In ko, this message translates to:
  /// **'네이버 서치어드바이저: 새 사이트, 인증 코드는 사업자 정보에'**
  String get cRbCheck_naver_search_advisor;

  /// No description provided for @cRbCheck_apple_notifications.
  ///
  /// In ko, this message translates to:
  /// **'Apple Developer → Sign in with Apple → 서버 알림 주소 (설정했다면)'**
  String get cRbCheck_apple_notifications;

  /// No description provided for @cRbCheck_app_store_urls.
  ///
  /// In ko, this message translates to:
  /// **'App Store Connect: 지원·개인정보·계정 삭제 주소'**
  String get cRbCheck_app_store_urls;

  /// No description provided for @cRbCheck_play_urls.
  ///
  /// In ko, this message translates to:
  /// **'Play Console: 개인정보·계정 삭제 주소'**
  String get cRbCheck_play_urls;

  /// No description provided for @cRbCheck_ms_store_urls.
  ///
  /// In ko, this message translates to:
  /// **'Microsoft Partner Center: 개인정보·계정 삭제 주소'**
  String get cRbCheck_ms_store_urls;

  /// No description provided for @cRbCheck_github_store_vars.
  ///
  /// In ko, this message translates to:
  /// **'GitHub store 환경 변수, 그다음 스토어 빌드'**
  String get cRbCheck_github_store_vars;

  /// No description provided for @cRbCheck_alimtalk_links.
  ///
  /// In ko, this message translates to:
  /// **'웹 링크 버튼이 있는 알림톡 템플릿 (다시 승인 받아야 해요)'**
  String get cRbCheck_alimtalk_links;

  /// No description provided for @cRbCheck_dns_keep_old.
  ///
  /// In ko, this message translates to:
  /// **'예전 A/AAAA 레코드는 닫을 때까지 두고, www.새도메인 추가'**
  String get cRbCheck_dns_keep_old;

  /// No description provided for @cRbCheck_version_floor.
  ///
  /// In ko, this message translates to:
  /// **'새 스토어 앱이 나온 뒤: 사업자 정보에서 최소 앱 버전 올리기'**
  String get cRbCheck_version_floor;

  /// No description provided for @cRbServerMoved.
  ///
  /// In ko, this message translates to:
  /// **'서버 주소가 {base}(으)로 바뀌었어요. 이 앱의 서버 주소도 바꿔 주세요.'**
  String cRbServerMoved(String base);

  /// No description provided for @cRbServerMovedAction.
  ///
  /// In ko, this message translates to:
  /// **'서버 주소 바꾸기'**
  String get cRbServerMovedAction;

  /// No description provided for @cRbHostTitle.
  ///
  /// In ko, this message translates to:
  /// **'서버 설정'**
  String get cRbHostTitle;

  /// No description provided for @cRbChannel.
  ///
  /// In ko, this message translates to:
  /// **'업데이트 채널'**
  String get cRbChannel;

  /// No description provided for @cRbChannelStable.
  ///
  /// In ko, this message translates to:
  /// **'안정'**
  String get cRbChannelStable;

  /// No description provided for @cRbChannelBeta.
  ///
  /// In ko, this message translates to:
  /// **'베타'**
  String get cRbChannelBeta;

  /// No description provided for @cRbSchedule.
  ///
  /// In ko, this message translates to:
  /// **'자동 업데이트'**
  String get cRbSchedule;

  /// No description provided for @cRbOff.
  ///
  /// In ko, this message translates to:
  /// **'끄기'**
  String get cRbOff;

  /// No description provided for @cRbDays.
  ///
  /// In ko, this message translates to:
  /// **'월,화,수,목,금,토,일'**
  String get cRbDays;

  /// No description provided for @cRbTime.
  ///
  /// In ko, this message translates to:
  /// **'시각 (HH:MM)'**
  String get cRbTime;

  /// No description provided for @cRbInvalidTime.
  ///
  /// In ko, this message translates to:
  /// **'HH:MM 형식으로 넣어 주세요'**
  String get cRbInvalidTime;

  /// No description provided for @cRbApply.
  ///
  /// In ko, this message translates to:
  /// **'적용'**
  String get cRbApply;

  /// No description provided for @cRbBackupNow.
  ///
  /// In ko, this message translates to:
  /// **'지금 백업'**
  String get cRbBackupNow;

  /// No description provided for @cRbRestart.
  ///
  /// In ko, this message translates to:
  /// **'서비스 다시 시작'**
  String get cRbRestart;

  /// No description provided for @cRbRestartConfirm.
  ///
  /// In ko, this message translates to:
  /// **'서비스를 다시 시작할까요? 1분쯤 접속이 끊겨요.'**
  String get cRbRestartConfirm;

  /// No description provided for @cRbSkipUpdate.
  ///
  /// In ko, this message translates to:
  /// **'다음 자동 업데이트 건너뛰기'**
  String get cRbSkipUpdate;

  /// No description provided for @cRbJobQueued.
  ///
  /// In ko, this message translates to:
  /// **'요청했어요. 최근 서버 작업에서 볼 수 있어요'**
  String get cRbJobQueued;

  /// No description provided for @cRbHeartbeatUrl.
  ///
  /// In ko, this message translates to:
  /// **'하트비트 주소 (https://...)'**
  String get cRbHeartbeatUrl;

  /// No description provided for @cRbHeartbeatInvalid.
  ///
  /// In ko, this message translates to:
  /// **'https:// 로 시작하고 = 이 없는 주소를 넣어 주세요'**
  String get cRbHeartbeatInvalid;

  /// No description provided for @cRbHeartbeatOff.
  ///
  /// In ko, this message translates to:
  /// **'설정 필요: 업타임 서비스에서 받은 하트비트 주소를 넣고 저장하세요.'**
  String get cRbHeartbeatOff;

  /// No description provided for @cRbKindStatusRefresh.
  ///
  /// In ko, this message translates to:
  /// **'상태 새로고침'**
  String get cRbKindStatusRefresh;

  /// No description provided for @cRbKindBackupNow.
  ///
  /// In ko, this message translates to:
  /// **'지금 백업'**
  String get cRbKindBackupNow;

  /// No description provided for @cRbKindUpdateSkip.
  ///
  /// In ko, this message translates to:
  /// **'업데이트 건너뛰기'**
  String get cRbKindUpdateSkip;

  /// No description provided for @cRbKindChannel.
  ///
  /// In ko, this message translates to:
  /// **'업데이트 채널'**
  String get cRbKindChannel;

  /// No description provided for @cRbKindRestart.
  ///
  /// In ko, this message translates to:
  /// **'다시 시작'**
  String get cRbKindRestart;

  /// No description provided for @cRbKindSchedule.
  ///
  /// In ko, this message translates to:
  /// **'자동 업데이트 일정'**
  String get cRbKindSchedule;

  /// No description provided for @cRbKindHeartbeat.
  ///
  /// In ko, this message translates to:
  /// **'하트비트'**
  String get cRbKindHeartbeat;

  /// No description provided for @cRbKindDomainCheck.
  ///
  /// In ko, this message translates to:
  /// **'DNS 확인'**
  String get cRbKindDomainCheck;

  /// No description provided for @cRbKindDomainSet.
  ///
  /// In ko, this message translates to:
  /// **'도메인 바꾸기'**
  String get cRbKindDomainSet;

  /// No description provided for @cRbKindEnroll.
  ///
  /// In ko, this message translates to:
  /// **'승인 코드 등록'**
  String get cRbKindEnroll;

  /// No description provided for @cRbStateAwaiting.
  ///
  /// In ko, this message translates to:
  /// **'승인 코드를 기다려요'**
  String get cRbStateAwaiting;

  /// No description provided for @cRbStateRejected.
  ///
  /// In ko, this message translates to:
  /// **'거절됨'**
  String get cRbStateRejected;

  /// No description provided for @cRbEnrollTitle.
  ///
  /// In ko, this message translates to:
  /// **'서버 승인 코드'**
  String get cRbEnrollTitle;

  /// No description provided for @cRbEnrollBody.
  ///
  /// In ko, this message translates to:
  /// **'도메인 바꾸기 같은 큰 작업은 서버가 이 두 번째 코드를 직접 확인해요. 인증 앱에 한 번만 등록하세요.'**
  String get cRbEnrollBody;

  /// No description provided for @cRbEnrollStart.
  ///
  /// In ko, this message translates to:
  /// **'등록하기'**
  String get cRbEnrollStart;

  /// No description provided for @cRbEnrollWaiting.
  ///
  /// In ko, this message translates to:
  /// **'서버가 코드를 만들고 있어요'**
  String get cRbEnrollWaiting;

  /// No description provided for @cRbEnrollSecret.
  ///
  /// In ko, this message translates to:
  /// **'설정 키'**
  String get cRbEnrollSecret;

  /// No description provided for @cRbEnrollUri.
  ///
  /// In ko, this message translates to:
  /// **'인증 앱 주소'**
  String get cRbEnrollUri;

  /// No description provided for @cRbEnrollDone.
  ///
  /// In ko, this message translates to:
  /// **'인증 앱에 추가했으면 끝이에요. 이 화면을 떠나면 다시 볼 수 없어요.'**
  String get cRbEnrollDone;

  /// No description provided for @cRbEnrollFailed.
  ///
  /// In ko, this message translates to:
  /// **'등록하지 못했어요: {reason}'**
  String cRbEnrollFailed(String reason);

  /// No description provided for @cRbPayoutSwitch.
  ///
  /// In ko, this message translates to:
  /// **'토스 지급대행 켜기'**
  String get cRbPayoutSwitch;

  /// No description provided for @cRbPayoutSwitchHint.
  ///
  /// In ko, this message translates to:
  /// **'켜면 정산금이 토스 지급대행으로 파트너 계좌에 나가요. 바꿀 때마다 사장님 코드가 필요해요.'**
  String get cRbPayoutSwitchHint;

  /// No description provided for @cRbPayoutOn.
  ///
  /// In ko, this message translates to:
  /// **'토스 지급대행을 켰어요'**
  String get cRbPayoutOn;

  /// No description provided for @cRbPayoutOff.
  ///
  /// In ko, this message translates to:
  /// **'토스 지급대행을 껐어요'**
  String get cRbPayoutOff;

  /// No description provided for @cRbHoursTitle.
  ///
  /// In ko, this message translates to:
  /// **'영업시간'**
  String get cRbHoursTitle;

  /// No description provided for @cRbHoursHint.
  ///
  /// In ko, this message translates to:
  /// **'AI 상담이 영업시간이 아니라고 안내할 때 써요.'**
  String get cRbHoursHint;

  /// No description provided for @cRbHoursOpen.
  ///
  /// In ko, this message translates to:
  /// **'여는 시각 (HH:MM)'**
  String get cRbHoursOpen;

  /// No description provided for @cRbHoursClose.
  ///
  /// In ko, this message translates to:
  /// **'닫는 시각 (HH:MM)'**
  String get cRbHoursClose;

  /// No description provided for @cRbHoursInvalid.
  ///
  /// In ko, this message translates to:
  /// **'요일을 하나 이상 고르고, 닫는 시각을 여는 시각보다 늦게 넣어 주세요.'**
  String get cRbHoursInvalid;

  /// No description provided for @cRbAndroidPackages.
  ///
  /// In ko, this message translates to:
  /// **'안드로이드 패키지 이름 (한 줄에 하나)'**
  String get cRbAndroidPackages;

  /// No description provided for @cRbIosBundles.
  ///
  /// In ko, this message translates to:
  /// **'iOS 번들 ID (한 줄에 하나)'**
  String get cRbIosBundles;

  /// No description provided for @cRbAppIdsHint.
  ///
  /// In ko, this message translates to:
  /// **'비워 두면 기본 앱 ID를 써요. 바꾸면 스토어 빌드에도 같은 값을 넣고, 설정 > 애플 로그인의 번들 ID와 카카오·네이버·Google 콘솔의 패키지·번들 ID(키 해시)도 새 값으로 등록하세요. 안 하면 그 로그인이 막혀요.'**
  String get cRbAppIdsHint;

  /// No description provided for @rnwTitle.
  ///
  /// In ko, this message translates to:
  /// **'갱신 일정'**
  String get rnwTitle;

  /// No description provided for @rnwIntro.
  ///
  /// In ko, this message translates to:
  /// **'도메인, 호스팅, 앱 스토어와 문자 계정의 갱신 날짜를 적어 두세요. 기한 30일 전과 7일 전에 휴대폰으로 문자를 보내 드려요.'**
  String get rnwIntro;

  /// No description provided for @rnwAdd.
  ///
  /// In ko, this message translates to:
  /// **'갱신 항목 추가'**
  String get rnwAdd;

  /// No description provided for @rnwEmpty.
  ///
  /// In ko, this message translates to:
  /// **'아직 등록한 갱신 항목이 없어요.'**
  String get rnwEmpty;

  /// No description provided for @rnwLoadFailed.
  ///
  /// In ko, this message translates to:
  /// **'목록을 불러오지 못했어요. 잠시 후 다시 시도해 주세요.'**
  String get rnwLoadFailed;

  /// No description provided for @rnwName.
  ///
  /// In ko, this message translates to:
  /// **'이름 (예: myshop.co.kr)'**
  String get rnwName;

  /// No description provided for @rnwNameError.
  ///
  /// In ko, this message translates to:
  /// **'이름은 1~80자로 적어 주세요.'**
  String get rnwNameError;

  /// No description provided for @rnwKind.
  ///
  /// In ko, this message translates to:
  /// **'종류'**
  String get rnwKind;

  /// No description provided for @rnwDate.
  ///
  /// In ko, this message translates to:
  /// **'갱신 기한'**
  String get rnwDate;

  /// No description provided for @rnwPickDate.
  ///
  /// In ko, this message translates to:
  /// **'날짜 고르기'**
  String get rnwPickDate;

  /// No description provided for @rnwDateError.
  ///
  /// In ko, this message translates to:
  /// **'갱신 기한 날짜를 골라 주세요.'**
  String get rnwDateError;

  /// No description provided for @rnwKindDomain.
  ///
  /// In ko, this message translates to:
  /// **'도메인'**
  String get rnwKindDomain;

  /// No description provided for @rnwKindDomainAlias.
  ///
  /// In ko, this message translates to:
  /// **'예전 도메인 (별칭)'**
  String get rnwKindDomainAlias;

  /// No description provided for @rnwKindHosting.
  ///
  /// In ko, this message translates to:
  /// **'호스팅 (서버 비용)'**
  String get rnwKindHosting;

  /// No description provided for @rnwKindApple.
  ///
  /// In ko, this message translates to:
  /// **'Apple 개발자 계정'**
  String get rnwKindApple;

  /// No description provided for @rnwKindSolapi.
  ///
  /// In ko, this message translates to:
  /// **'문자 발송 서비스 (Solapi)'**
  String get rnwKindSolapi;

  /// No description provided for @rnwKindStorage.
  ///
  /// In ko, this message translates to:
  /// **'외부 백업 저장소'**
  String get rnwKindStorage;

  /// No description provided for @rnwKindOther.
  ///
  /// In ko, this message translates to:
  /// **'기타'**
  String get rnwKindOther;

  /// No description provided for @rnwKindKeysTest.
  ///
  /// In ko, this message translates to:
  /// **'비밀 키 사본 확인'**
  String get rnwKindKeysTest;

  /// No description provided for @rnwKeysNote.
  ///
  /// In ko, this message translates to:
  /// **'마지막 시험 업로드에 성공한 날부터 1년이 기한이에요. 날짜는 자동으로 정해져요.'**
  String get rnwKeysNote;

  /// No description provided for @rnwDaysLeft.
  ///
  /// In ko, this message translates to:
  /// **'{n}일 남음'**
  String rnwDaysLeft(String n);

  /// No description provided for @rnwToday.
  ///
  /// In ko, this message translates to:
  /// **'오늘이 기한이에요'**
  String get rnwToday;

  /// No description provided for @rnwOverdue.
  ///
  /// In ko, this message translates to:
  /// **'기한이 지났어요'**
  String get rnwOverdue;

  /// No description provided for @rnwSmsNote.
  ///
  /// In ko, this message translates to:
  /// **'기한 30일 전과 7일 전에 문자가 가요. 날짜를 바꾸면 새 기한 기준으로 다시 알려 드려요.'**
  String get rnwSmsNote;

  /// No description provided for @rnwEdit.
  ///
  /// In ko, this message translates to:
  /// **'수정'**
  String get rnwEdit;

  /// No description provided for @rnwDelete.
  ///
  /// In ko, this message translates to:
  /// **'삭제'**
  String get rnwDelete;

  /// No description provided for @rnwDeleteAsk.
  ///
  /// In ko, this message translates to:
  /// **'이 항목을 목록에서 지워요. 이 항목의 문자 알림도 더 오지 않아요.'**
  String get rnwDeleteAsk;

  /// No description provided for @rnwSave.
  ///
  /// In ko, this message translates to:
  /// **'저장'**
  String get rnwSave;

  /// No description provided for @rnwCancel.
  ///
  /// In ko, this message translates to:
  /// **'취소'**
  String get rnwCancel;

  /// No description provided for @rnwSaved.
  ///
  /// In ko, this message translates to:
  /// **'저장했어요.'**
  String get rnwSaved;

  /// No description provided for @rnwDeleted.
  ///
  /// In ko, this message translates to:
  /// **'삭제했어요.'**
  String get rnwDeleted;

  /// No description provided for @rnwFailed.
  ///
  /// In ko, this message translates to:
  /// **'저장하지 못했어요. 입력을 확인하고 다시 시도해 주세요.'**
  String get rnwFailed;

  /// No description provided for @cSetupColorContrast.
  ///
  /// In ko, this message translates to:
  /// **'이 색 위의 흰 글자가 잘 안 보여요. 저장해도 앱에는 적용되지 않아요. 조금 더 진한 색을 고르세요.'**
  String get cSetupColorContrast;

  /// No description provided for @safetyEmergency.
  ///
  /// In ko, this message translates to:
  /// **'긴급 연락처'**
  String get safetyEmergency;

  /// No description provided for @emergencyPolice.
  ///
  /// In ko, this message translates to:
  /// **'112 경찰·응급'**
  String get emergencyPolice;

  /// No description provided for @emergencyFire.
  ///
  /// In ko, this message translates to:
  /// **'119 소방·구급'**
  String get emergencyFire;

  /// No description provided for @emergencyShop.
  ///
  /// In ko, this message translates to:
  /// **'고객센터'**
  String get emergencyShop;

  /// No description provided for @caseReportAction.
  ///
  /// In ko, this message translates to:
  /// **'문제 신고하기'**
  String get caseReportAction;

  /// No description provided for @caseReportTitle.
  ///
  /// In ko, this message translates to:
  /// **'어떤 문제가 있었나요?'**
  String get caseReportTitle;

  /// No description provided for @caseKindDamage.
  ///
  /// In ko, this message translates to:
  /// **'파손'**
  String get caseKindDamage;

  /// No description provided for @caseKindLoss.
  ///
  /// In ko, this message translates to:
  /// **'분실'**
  String get caseKindLoss;

  /// No description provided for @caseKindComplaint.
  ///
  /// In ko, this message translates to:
  /// **'불만·서비스 문제'**
  String get caseKindComplaint;

  /// No description provided for @caseKindNoShow.
  ///
  /// In ko, this message translates to:
  /// **'청소팀이 오지 않았어요'**
  String get caseKindNoShow;

  /// No description provided for @caseKindSafety.
  ///
  /// In ko, this message translates to:
  /// **'안전 문제'**
  String get caseKindSafety;

  /// No description provided for @caseKindPayment.
  ///
  /// In ko, this message translates to:
  /// **'결제 이의'**
  String get caseKindPayment;

  /// No description provided for @caseSummaryHint.
  ///
  /// In ko, this message translates to:
  /// **'자세히 적어 주세요 (300자 이내)'**
  String get caseSummaryHint;

  /// No description provided for @caseSubmit.
  ///
  /// In ko, this message translates to:
  /// **'접수하기'**
  String get caseSubmit;

  /// No description provided for @caseSubmitted.
  ///
  /// In ko, this message translates to:
  /// **'접수했어요. 담당자가 24시간 안에 확인할게요.'**
  String get caseSubmitted;

  /// No description provided for @caseFailed.
  ///
  /// In ko, this message translates to:
  /// **'접수하지 못했어요. 다시 시도해 주세요.'**
  String get caseFailed;

  /// No description provided for @checkInAction.
  ///
  /// In ko, this message translates to:
  /// **'도착 체크인'**
  String get checkInAction;

  /// No description provided for @checkOutAction.
  ///
  /// In ko, this message translates to:
  /// **'작업 완료 체크아웃'**
  String get checkOutAction;

  /// No description provided for @checkedInAt.
  ///
  /// In ko, this message translates to:
  /// **'도착 {time}'**
  String checkedInAt(String time);

  /// No description provided for @checkedOutAt.
  ///
  /// In ko, this message translates to:
  /// **'종료 {time}'**
  String checkedOutAt(String time);

  /// No description provided for @entryCodeAction.
  ///
  /// In ko, this message translates to:
  /// **'출입 비밀번호 보기'**
  String get entryCodeAction;

  /// No description provided for @entryCodeTitle.
  ///
  /// In ko, this message translates to:
  /// **'출입 비밀번호'**
  String get entryCodeTitle;

  /// No description provided for @entryCodeNotToday.
  ///
  /// In ko, this message translates to:
  /// **'방문 당일에만 볼 수 있어요'**
  String get entryCodeNotToday;

  /// No description provided for @entryCodeEmpty.
  ///
  /// In ko, this message translates to:
  /// **'등록된 비밀번호가 없어요'**
  String get entryCodeEmpty;

  /// No description provided for @actionFailed.
  ///
  /// In ko, this message translates to:
  /// **'처리하지 못했어요. 다시 시도해 주세요.'**
  String get actionFailed;

  /// No description provided for @consoleCasesTitle.
  ///
  /// In ko, this message translates to:
  /// **'사건 접수함'**
  String get consoleCasesTitle;

  /// No description provided for @consoleCasesEmpty.
  ///
  /// In ko, this message translates to:
  /// **'열린 사건이 없어요'**
  String get consoleCasesEmpty;

  /// No description provided for @caseOverdue.
  ///
  /// In ko, this message translates to:
  /// **'기한 초과'**
  String get caseOverdue;

  /// No description provided for @caseStatusOpen.
  ///
  /// In ko, this message translates to:
  /// **'접수'**
  String get caseStatusOpen;

  /// No description provided for @caseStatusInvestigating.
  ///
  /// In ko, this message translates to:
  /// **'조사 중'**
  String get caseStatusInvestigating;

  /// No description provided for @caseStatusResolved.
  ///
  /// In ko, this message translates to:
  /// **'해결'**
  String get caseStatusResolved;

  /// No description provided for @caseStatusRejected.
  ///
  /// In ko, this message translates to:
  /// **'기각'**
  String get caseStatusRejected;

  /// No description provided for @caseReassign.
  ///
  /// In ko, this message translates to:
  /// **'기사 재배정'**
  String get caseReassign;

  /// No description provided for @caseRefund.
  ///
  /// In ko, this message translates to:
  /// **'환불'**
  String get caseRefund;

  /// No description provided for @caseHold.
  ///
  /// In ko, this message translates to:
  /// **'정산 보류'**
  String get caseHold;

  /// No description provided for @caseNoteHint.
  ///
  /// In ko, this message translates to:
  /// **'내부 메모'**
  String get caseNoteHint;

  /// No description provided for @caseSave.
  ///
  /// In ko, this message translates to:
  /// **'저장'**
  String get caseSave;

  /// No description provided for @err_schedule_overlap.
  ///
  /// In ko, this message translates to:
  /// **'이 시간에 이미 다른 일정이 있어요'**
  String get err_schedule_overlap;

  /// No description provided for @servicePhotoSlot.
  ///
  /// In ko, this message translates to:
  /// **'서비스 대표 사진 자리'**
  String get servicePhotoSlot;

  /// No description provided for @rulesTab.
  ///
  /// In ko, this message translates to:
  /// **'운영 규칙'**
  String get rulesTab;

  /// No description provided for @rulesIntro.
  ///
  /// In ko, this message translates to:
  /// **'여기서 바꾼 값은 바로 적용되거나 서버를 다시 시작할 때 적용돼요. 값을 비워 두면 처음 설정값으로 돌아가요.'**
  String get rulesIntro;

  /// No description provided for @rulesGroupBusiness.
  ///
  /// In ko, this message translates to:
  /// **'사업장 한도'**
  String get rulesGroupBusiness;

  /// No description provided for @rulesGroupMarketing.
  ///
  /// In ko, this message translates to:
  /// **'광고 발송'**
  String get rulesGroupMarketing;

  /// No description provided for @rulesGroupPoints.
  ///
  /// In ko, this message translates to:
  /// **'포인트'**
  String get rulesGroupPoints;

  /// No description provided for @rulesGroupQuality.
  ///
  /// In ko, this message translates to:
  /// **'파트너 품질'**
  String get rulesGroupQuality;

  /// No description provided for @rulesGroupOps.
  ///
  /// In ko, this message translates to:
  /// **'서버·알림 기준'**
  String get rulesGroupOps;

  /// No description provided for @rulesRange.
  ///
  /// In ko, this message translates to:
  /// **'입력 가능 범위'**
  String get rulesRange;

  /// No description provided for @rulesSource.
  ///
  /// In ko, this message translates to:
  /// **'현재 값 출처'**
  String get rulesSource;

  /// No description provided for @rulesSourceDb.
  ///
  /// In ko, this message translates to:
  /// **'직접 바꾼 값'**
  String get rulesSourceDb;

  /// No description provided for @rulesSourceEnv.
  ///
  /// In ko, this message translates to:
  /// **'설치 시 설정값'**
  String get rulesSourceEnv;

  /// No description provided for @rulesSourceDefault.
  ///
  /// In ko, this message translates to:
  /// **'기본값'**
  String get rulesSourceDefault;

  /// No description provided for @rulesTightenDown.
  ///
  /// In ko, this message translates to:
  /// **'기본값보다 낮게만 바꿀 수 있어요'**
  String get rulesTightenDown;

  /// No description provided for @rulesTightenUp.
  ///
  /// In ko, this message translates to:
  /// **'기본값보다 높게만 바꿀 수 있어요'**
  String get rulesTightenUp;

  /// No description provided for @rulesApplyInstant.
  ///
  /// In ko, this message translates to:
  /// **'바로 적용'**
  String get rulesApplyInstant;

  /// No description provided for @rulesApplyRebuild.
  ///
  /// In ko, this message translates to:
  /// **'서버를 다시 시작해야 적용돼요'**
  String get rulesApplyRebuild;

  /// No description provided for @rulesReadOnly.
  ///
  /// In ko, this message translates to:
  /// **'여기서는 바꿀 수 없어요 (개발자에게 문의)'**
  String get rulesReadOnly;

  /// No description provided for @rulesReset.
  ///
  /// In ko, this message translates to:
  /// **'기본값으로'**
  String get rulesReset;

  /// No description provided for @rulesSave.
  ///
  /// In ko, this message translates to:
  /// **'저장'**
  String get rulesSave;

  /// No description provided for @rulesSaved.
  ///
  /// In ko, this message translates to:
  /// **'저장했어요'**
  String get rulesSaved;

  /// No description provided for @rulesNoChanges.
  ///
  /// In ko, this message translates to:
  /// **'바뀐 값이 없어요'**
  String get rulesNoChanges;

  /// No description provided for @rulesInvalid.
  ///
  /// In ko, this message translates to:
  /// **'입력한 값을 확인해 주세요'**
  String get rulesInvalid;

  /// No description provided for @rulePointsAdjustMax.
  ///
  /// In ko, this message translates to:
  /// **'포인트 한 번에 지급·차감할 최대 점수'**
  String get rulePointsAdjustMax;

  /// No description provided for @ruleUploadDailyQuota.
  ///
  /// In ko, this message translates to:
  /// **'하루 사진 업로드 한도 (장)'**
  String get ruleUploadDailyQuota;

  /// No description provided for @ruleMaxOpenQuoteRequests.
  ///
  /// In ko, this message translates to:
  /// **'동시에 열 수 있는 견적 요청 수'**
  String get ruleMaxOpenQuoteRequests;

  /// No description provided for @ruleMaxThreadsPerDay.
  ///
  /// In ko, this message translates to:
  /// **'하루 고객 대화방 개설 한도'**
  String get ruleMaxThreadsPerDay;

  /// No description provided for @ruleReviewReportThreshold.
  ///
  /// In ko, this message translates to:
  /// **'후기 신고 몇 명이면 숨길지'**
  String get ruleReviewReportThreshold;

  /// No description provided for @ruleNoshowGraceMinutes.
  ///
  /// In ko, this message translates to:
  /// **'노쇼 판정 대기 시간 (분)'**
  String get ruleNoshowGraceMinutes;

  /// No description provided for @ruleAiChatRetentionDays.
  ///
  /// In ko, this message translates to:
  /// **'AI 상담 기록 보관 기간 (일)'**
  String get ruleAiChatRetentionDays;

  /// No description provided for @ruleUploadOrphanDays.
  ///
  /// In ko, this message translates to:
  /// **'연결 없는 사진 삭제 기간 (일)'**
  String get ruleUploadOrphanDays;

  /// No description provided for @ruleReconcileIntervalSecs.
  ///
  /// In ko, this message translates to:
  /// **'결제 대사 주기 (초)'**
  String get ruleReconcileIntervalSecs;

  /// No description provided for @ruleFreqCapPerWeek.
  ///
  /// In ko, this message translates to:
  /// **'고객 한 명에게 일주일 최대 광고 수'**
  String get ruleFreqCapPerWeek;

  /// No description provided for @ruleNudgeRebookDays.
  ///
  /// In ko, this message translates to:
  /// **'재예약 안내 발송 (방문 후 일수)'**
  String get ruleNudgeRebookDays;

  /// No description provided for @ruleQualityWindowDays.
  ///
  /// In ko, this message translates to:
  /// **'품질 점수 집계 기간 (일)'**
  String get ruleQualityWindowDays;

  /// No description provided for @ruleQualityOnTimeGraceMin.
  ///
  /// In ko, this message translates to:
  /// **'정시 도착 허용 시간 (분)'**
  String get ruleQualityOnTimeGraceMin;

  /// No description provided for @ruleTrainingGateEnabled.
  ///
  /// In ko, this message translates to:
  /// **'파트너 교육 완료 전 일감 수락 막기'**
  String get ruleTrainingGateEnabled;

  /// No description provided for @ruleBackupStaleHours.
  ///
  /// In ko, this message translates to:
  /// **'백업이 이 시간 넘게 없으면 빨간불 (시간)'**
  String get ruleBackupStaleHours;

  /// No description provided for @ruleBackupLateHours.
  ///
  /// In ko, this message translates to:
  /// **'백업이 이 시간 넘게 없으면 노란불 (시간)'**
  String get ruleBackupLateHours;

  /// No description provided for @ruleDiskLowPct.
  ///
  /// In ko, this message translates to:
  /// **'디스크 여유가 이 비율 아래면 빨간불 (%)'**
  String get ruleDiskLowPct;

  /// No description provided for @ruleDiskWarnPct.
  ///
  /// In ko, this message translates to:
  /// **'디스크 여유가 이 비율 아래면 노란불 (%)'**
  String get ruleDiskWarnPct;

  /// No description provided for @ruleUnassignedAlertHours.
  ///
  /// In ko, this message translates to:
  /// **'기사님 미배정 예약 알림 기준 (시간)'**
  String get ruleUnassignedAlertHours;

  /// No description provided for @ruleSameDayCancelAlertPct.
  ///
  /// In ko, this message translates to:
  /// **'당일 취소 비율 알림 기준 (%)'**
  String get ruleSameDayCancelAlertPct;

  /// No description provided for @ruleTaxDeadlineRemindDays.
  ///
  /// In ko, this message translates to:
  /// **'부가가치세 신고 며칠 전에 알림 (일)'**
  String get ruleTaxDeadlineRemindDays;

  /// No description provided for @ruleMaintenanceOn.
  ///
  /// In ko, this message translates to:
  /// **'점검 모드 (새 예약 막기)'**
  String get ruleMaintenanceOn;

  /// No description provided for @ruleMaintenanceMessage.
  ///
  /// In ko, this message translates to:
  /// **'점검 안내 문구'**
  String get ruleMaintenanceMessage;

  /// No description provided for @rulesApplyStoreManual.
  ///
  /// In ko, this message translates to:
  /// **'앱스토어에서 직접 수정해요'**
  String get rulesApplyStoreManual;

  /// No description provided for @rulesMaxLength.
  ///
  /// In ko, this message translates to:
  /// **'최대 글자 수'**
  String get rulesMaxLength;

  /// No description provided for @rulesDeleteWarning.
  ///
  /// In ko, this message translates to:
  /// **'기간을 줄이면 기준보다 오래된 기록이 다음 정리 때 바로 삭제돼요. 삭제한 기록은 되돌릴 수 없어요.'**
  String get rulesDeleteWarning;

  /// No description provided for @rulesNoshowWarning.
  ///
  /// In ko, this message translates to:
  /// **'노쇼 판정 대기 시간을 바꾸면 노쇼로 판정되는 기준이 바뀌어요.'**
  String get rulesNoshowWarning;

  /// No description provided for @err_tighten_only.
  ///
  /// In ko, this message translates to:
  /// **'기본값을 넘는 값은 저장할 수 없어요. 기본값 쪽으로만 바꿀 수 있어요.'**
  String get err_tighten_only;

  /// No description provided for @err_threshold_order.
  ///
  /// In ko, this message translates to:
  /// **'노란불 기준과 빨간불 기준의 순서가 맞지 않아요. 두 값을 다시 확인해 주세요.'**
  String get err_threshold_order;

  /// No description provided for @err_read_only_setting.
  ///
  /// In ko, this message translates to:
  /// **'이 값은 여기서 바꿀 수 없어요. 개발자에게 문의해 주세요.'**
  String get err_read_only_setting;

  /// No description provided for @cSetup.
  ///
  /// In ko, this message translates to:
  /// **'설정'**
  String get cSetup;

  /// No description provided for @cSetupTitle.
  ///
  /// In ko, this message translates to:
  /// **'서비스 시작 준비'**
  String get cSetupTitle;

  /// No description provided for @cSetupProgress.
  ///
  /// In ko, this message translates to:
  /// **'{done}/{total} 완료'**
  String cSetupProgress(String done, String total);

  /// No description provided for @cSetupAllDone.
  ///
  /// In ko, this message translates to:
  /// **'모든 준비가 끝났어요!'**
  String get cSetupAllDone;

  /// No description provided for @cSetupBusiness.
  ///
  /// In ko, this message translates to:
  /// **'사업장 정보'**
  String get cSetupBusiness;

  /// No description provided for @cSetupBusinessName.
  ///
  /// In ko, this message translates to:
  /// **'서비스 이름'**
  String get cSetupBusinessName;

  /// No description provided for @cSetupSupportPhone.
  ///
  /// In ko, this message translates to:
  /// **'고객센터 전화'**
  String get cSetupSupportPhone;

  /// No description provided for @cSetupSupportEmail.
  ///
  /// In ko, this message translates to:
  /// **'고객센터 이메일'**
  String get cSetupSupportEmail;

  /// No description provided for @cSetupSupportHours.
  ///
  /// In ko, this message translates to:
  /// **'상담 시간'**
  String get cSetupSupportHours;

  /// No description provided for @cSetupColor.
  ///
  /// In ko, this message translates to:
  /// **'대표 색상'**
  String get cSetupColor;

  /// No description provided for @cSetupFillColor.
  ///
  /// In ko, this message translates to:
  /// **'채움 색상'**
  String get cSetupFillColor;

  /// No description provided for @cSetupFillColorHint.
  ///
  /// In ko, this message translates to:
  /// **'버튼과 선택한 항목을 칠하는 색이에요. 비워 두면 대표 색상을 써요. 글자와 링크는 대표 색상이고, 배경 위에서 잘 읽히도록 필요하면 조금 더 진하게 보여요. 서비스 아이콘 그림의 색은 바뀌지 않아요.'**
  String get cSetupFillColorHint;

  /// No description provided for @cSetupFillSample.
  ///
  /// In ko, this message translates to:
  /// **'예약하기'**
  String get cSetupFillSample;

  /// No description provided for @cSetupFillLinkSample.
  ///
  /// In ko, this message translates to:
  /// **'링크와 글자는 대표 색상'**
  String get cSetupFillLinkSample;

  /// No description provided for @cSetupFillLabelWhite.
  ///
  /// In ko, this message translates to:
  /// **'버튼 글자는 흰색으로 보여요. (대비 {ratio}:1)'**
  String cSetupFillLabelWhite(String ratio);

  /// No description provided for @cSetupFillLabelDark.
  ///
  /// In ko, this message translates to:
  /// **'밝은 색이라 흰 글자가 잘 안 보여서, 버튼 글자는 자동으로 진한 색이 돼요. (대비 {ratio}:1)'**
  String cSetupFillLabelDark(String ratio);

  /// No description provided for @cSetupLogo.
  ///
  /// In ko, this message translates to:
  /// **'로고 올리기'**
  String get cSetupLogo;

  /// No description provided for @cSetupCompany.
  ///
  /// In ko, this message translates to:
  /// **'사업자 정보 (앱·웹사이트 하단에 표시)'**
  String get cSetupCompany;

  /// No description provided for @cSetupLegalName.
  ///
  /// In ko, this message translates to:
  /// **'상호(법인명)'**
  String get cSetupLegalName;

  /// No description provided for @cSetupCeo.
  ///
  /// In ko, this message translates to:
  /// **'대표자'**
  String get cSetupCeo;

  /// No description provided for @cSetupRegNo.
  ///
  /// In ko, this message translates to:
  /// **'사업자등록번호'**
  String get cSetupRegNo;

  /// No description provided for @cSetupMailOrderNo.
  ///
  /// In ko, this message translates to:
  /// **'통신판매업 신고번호'**
  String get cSetupMailOrderNo;

  /// No description provided for @cSetupAddress.
  ///
  /// In ko, this message translates to:
  /// **'사업장 주소'**
  String get cSetupAddress;

  /// No description provided for @cSetupPrivacyOfficer.
  ///
  /// In ko, this message translates to:
  /// **'개인정보 보호책임자'**
  String get cSetupPrivacyOfficer;

  /// No description provided for @cSetupStoreLinks.
  ///
  /// In ko, this message translates to:
  /// **'앱 스토어 주소 (출시 후 입력하면 웹사이트 버튼이 켜져요)'**
  String get cSetupStoreLinks;

  /// No description provided for @cSetupCustomerApp.
  ///
  /// In ko, this message translates to:
  /// **'고객 앱'**
  String get cSetupCustomerApp;

  /// No description provided for @cSetupPartnerApp.
  ///
  /// In ko, this message translates to:
  /// **'파트너 앱'**
  String get cSetupPartnerApp;

  /// No description provided for @cSetupPayMethods.
  ///
  /// In ko, this message translates to:
  /// **'결제 수단'**
  String get cSetupPayMethods;

  /// No description provided for @cSetupPayMethodsHint.
  ///
  /// In ko, this message translates to:
  /// **'고객 앱에 보여줄 결제 수단을 켜고 꺼요. 바로 적용돼요.'**
  String get cSetupPayMethodsHint;

  /// No description provided for @cPayMethodNoKey.
  ///
  /// In ko, this message translates to:
  /// **'결제 채널이 아직 연결되지 않아 고객에게 보이지 않아요. 설정 담당자에게 문의해 주세요.'**
  String get cPayMethodNoKey;

  /// No description provided for @cReviewTitle.
  ///
  /// In ko, this message translates to:
  /// **'스토어 심사용 데모 계정'**
  String get cReviewTitle;

  /// No description provided for @cReviewHint.
  ///
  /// In ko, this message translates to:
  /// **'앱 심사원은 한국 문자를 받을 수 없어요. 아래 번호와 6자리 코드를 심사 메모에 적어 주세요. 기간이 지나면 자동으로 꺼져요.'**
  String get cReviewHint;

  /// No description provided for @cReviewPhone.
  ///
  /// In ko, this message translates to:
  /// **'데모 전화번호'**
  String get cReviewPhone;

  /// No description provided for @cReviewCode.
  ///
  /// In ko, this message translates to:
  /// **'고정 인증 코드 (숫자 6자리)'**
  String get cReviewCode;

  /// No description provided for @cReviewActiveUntil.
  ///
  /// In ko, this message translates to:
  /// **'{date}까지 사용 가능'**
  String cReviewActiveUntil(String date);

  /// No description provided for @cReviewEnable.
  ///
  /// In ko, this message translates to:
  /// **'켜기 (14일)'**
  String get cReviewEnable;

  /// No description provided for @cReviewPhoneInUse.
  ///
  /// In ko, this message translates to:
  /// **'이미 고객, 파트너 또는 직원이 쓰는 번호예요. 아무도 쓰지 않는 번호를 넣어 주세요.'**
  String get cReviewPhoneInUse;

  /// No description provided for @pDeleteAccountBody.
  ///
  /// In ko, this message translates to:
  /// **'팀과 개인정보가 삭제되고 되돌릴 수 없어요. 배정된 작업이 있거나 정산이 남아 있으면 먼저 마무리해 주세요.'**
  String get pDeleteAccountBody;

  /// No description provided for @err_has_active_jobs.
  ///
  /// In ko, this message translates to:
  /// **'배정된 작업이 있어요. 작업을 마치거나 상담원에게 이관을 요청해 주세요.'**
  String get err_has_active_jobs;

  /// No description provided for @err_pending_payouts.
  ///
  /// In ko, this message translates to:
  /// **'아직 정산이 남아 있어요. 지급이 끝난 뒤 탈퇴할 수 있어요.'**
  String get err_pending_payouts;

  /// No description provided for @err_phone_required.
  ///
  /// In ko, this message translates to:
  /// **'작업을 받으려면 먼저 휴대폰 번호를 인증해 주세요.'**
  String get err_phone_required;

  /// No description provided for @nAlerts.
  ///
  /// In ko, this message translates to:
  /// **'알림'**
  String get nAlerts;

  /// No description provided for @nEmpty.
  ///
  /// In ko, this message translates to:
  /// **'새 알림이 없어요'**
  String get nEmpty;

  /// No description provided for @nUnread.
  ///
  /// In ko, this message translates to:
  /// **'안 읽은 알림 {count}개'**
  String nUnread(String count);

  /// No description provided for @pVerifyPhone.
  ///
  /// In ko, this message translates to:
  /// **'번호 인증'**
  String get pVerifyPhone;

  /// No description provided for @mMyJobs.
  ///
  /// In ko, this message translates to:
  /// **'내 작업'**
  String get mMyJobs;

  /// No description provided for @mNoJobs.
  ///
  /// In ko, this message translates to:
  /// **'배정된 작업이 없어요. 팀장이 작업을 배정하면 여기에 보여요.'**
  String get mNoJobs;

  /// No description provided for @mTeam.
  ///
  /// In ko, this message translates to:
  /// **'{team} 팀원'**
  String mTeam(String team);

  /// No description provided for @cSetupSave.
  ///
  /// In ko, this message translates to:
  /// **'저장'**
  String get cSetupSave;

  /// No description provided for @cSetupSaved.
  ///
  /// In ko, this message translates to:
  /// **'저장했어요'**
  String get cSetupSaved;

  /// No description provided for @cSetupTest.
  ///
  /// In ko, this message translates to:
  /// **'연결 확인'**
  String get cSetupTest;

  /// No description provided for @cSetupLockNow.
  ///
  /// In ko, this message translates to:
  /// **'잠그기'**
  String get cSetupLockNow;

  /// No description provided for @cSetupShow.
  ///
  /// In ko, this message translates to:
  /// **'보기'**
  String get cSetupShow;

  /// No description provided for @cSetupHide.
  ///
  /// In ko, this message translates to:
  /// **'숨기기'**
  String get cSetupHide;

  /// No description provided for @cSetupUnlockedBadge.
  ///
  /// In ko, this message translates to:
  /// **'잠금 해제됨'**
  String get cSetupUnlockedBadge;

  /// No description provided for @cSetupOwnerOnly.
  ///
  /// In ko, this message translates to:
  /// **'소유자만 잠금을 풀 수 있어요'**
  String get cSetupOwnerOnly;

  /// No description provided for @cSetupLastPassKept.
  ///
  /// In ko, this message translates to:
  /// **'이전에 통과한 확인을 계속 쓰고 있어요'**
  String get cSetupLastPassKept;

  /// No description provided for @cPaymentsTitle.
  ///
  /// In ko, this message translates to:
  /// **'결제 연결'**
  String get cPaymentsTitle;

  /// No description provided for @cSetupClear.
  ///
  /// In ko, this message translates to:
  /// **'연결 해제'**
  String get cSetupClear;

  /// No description provided for @cSetupConnected.
  ///
  /// In ko, this message translates to:
  /// **'연결됨'**
  String get cSetupConnected;

  /// No description provided for @cSetupNotConnected.
  ///
  /// In ko, this message translates to:
  /// **'연결 안 됨'**
  String get cSetupNotConnected;

  /// No description provided for @cSetupFromEnv.
  ///
  /// In ko, this message translates to:
  /// **'서버 설정 사용 중'**
  String get cSetupFromEnv;

  /// No description provided for @cSetupCheckInApp.
  ///
  /// In ko, this message translates to:
  /// **'저장됨 · 앱에서 로그인해 확인하세요'**
  String get cSetupCheckInApp;

  /// No description provided for @cSetupInvalidKey.
  ///
  /// In ko, this message translates to:
  /// **'키가 올바르지 않아요. 복사한 값을 다시 확인해 주세요'**
  String get cSetupInvalidKey;

  /// No description provided for @cSetupUnreachable.
  ///
  /// In ko, this message translates to:
  /// **'서비스에 연결할 수 없어요. 잠시 후 다시 시도해 주세요'**
  String get cSetupUnreachable;

  /// No description provided for @cSetupKeepValue.
  ///
  /// In ko, this message translates to:
  /// **'저장된 값 유지 (바꿀 때만 입력)'**
  String get cSetupKeepValue;

  /// No description provided for @cSetupClearSlot.
  ///
  /// In ko, this message translates to:
  /// **'이 칸 지우기'**
  String get cSetupClearSlot;

  /// No description provided for @cSetupUndoClearSlot.
  ///
  /// In ko, this message translates to:
  /// **'지우지 않기'**
  String get cSetupUndoClearSlot;

  /// No description provided for @cSetupSlotCleared.
  ///
  /// In ko, this message translates to:
  /// **'저장하면 이 칸의 키를 지워요'**
  String get cSetupSlotCleared;

  /// No description provided for @cSetupGuide.
  ///
  /// In ko, this message translates to:
  /// **'따라 하기'**
  String get cSetupGuide;

  /// No description provided for @cSetupOpenSite.
  ///
  /// In ko, this message translates to:
  /// **'사이트 열기'**
  String get cSetupOpenSite;

  /// No description provided for @cSetupWebhook.
  ///
  /// In ko, this message translates to:
  /// **'웹훅 주소 (PortOne 콘솔에 붙여넣기)'**
  String get cSetupWebhook;

  /// No description provided for @cSetupTossWebhook.
  ///
  /// In ko, this message translates to:
  /// **'웹훅 주소 (토스페이먼츠 개발자센터에 붙여넣기)'**
  String get cSetupTossWebhook;

  /// No description provided for @cCopied.
  ///
  /// In ko, this message translates to:
  /// **'복사했어요'**
  String get cCopied;

  /// No description provided for @cCopy.
  ///
  /// In ko, this message translates to:
  /// **'복사'**
  String get cCopy;

  /// No description provided for @cSetupLocked.
  ///
  /// In ko, this message translates to:
  /// **'잠긴 카드예요. 소유자가 잠금을 풀어야 바꿀 수 있어요'**
  String get cSetupLocked;

  /// No description provided for @cSetupLockedBadge.
  ///
  /// In ko, this message translates to:
  /// **'잠김'**
  String get cSetupLockedBadge;

  /// No description provided for @cSetupUnlock.
  ///
  /// In ko, this message translates to:
  /// **'잠금 해제 (소유자 코드)'**
  String get cSetupUnlock;

  /// No description provided for @cSetupDevMode.
  ///
  /// In ko, this message translates to:
  /// **'테스트 모드예요. 실제 결제·문자는 나가지 않아요'**
  String get cSetupDevMode;

  /// No description provided for @cSetupOptional.
  ///
  /// In ko, this message translates to:
  /// **'선택'**
  String get cSetupOptional;

  /// No description provided for @cSetupModeTest.
  ///
  /// In ko, this message translates to:
  /// **'테스트'**
  String get cSetupModeTest;

  /// No description provided for @cSetupModeLive.
  ///
  /// In ko, this message translates to:
  /// **'실거래'**
  String get cSetupModeLive;

  /// No description provided for @cOwnerCodeTitle.
  ///
  /// In ko, this message translates to:
  /// **'사장님 인증 코드'**
  String get cOwnerCodeTitle;

  /// No description provided for @cOwnerCodeBody.
  ///
  /// In ko, this message translates to:
  /// **'이 설정을 바꾸려면 인증 앱에 나온 6자리 코드를 입력하세요.'**
  String get cOwnerCodeBody;

  /// No description provided for @cOwnerCodeField.
  ///
  /// In ko, this message translates to:
  /// **'6자리 인증 코드'**
  String get cOwnerCodeField;

  /// No description provided for @cOwnerCodeConfirm.
  ///
  /// In ko, this message translates to:
  /// **'확인'**
  String get cOwnerCodeConfirm;

  /// No description provided for @cOwnerCodeWrong.
  ///
  /// In ko, this message translates to:
  /// **'인증 코드가 맞지 않아요. 앱에 지금 나온 코드를 입력해 주세요'**
  String get cOwnerCodeWrong;

  /// No description provided for @cOwnerCodeLocked.
  ///
  /// In ko, this message translates to:
  /// **'잘못된 코드가 여러 번 입력됐어요. 잠시 후 다시 시도해 주세요'**
  String get cOwnerCodeLocked;

  /// No description provided for @cIntPortone.
  ///
  /// In ko, this message translates to:
  /// **'결제 (PortOne)'**
  String get cIntPortone;

  /// No description provided for @cIntSolapi.
  ///
  /// In ko, this message translates to:
  /// **'문자 · 알림톡 (Solapi)'**
  String get cIntSolapi;

  /// No description provided for @cIntPush.
  ///
  /// In ko, this message translates to:
  /// **'앱 푸시 알림 (Firebase)'**
  String get cIntPush;

  /// No description provided for @cIntKakao.
  ///
  /// In ko, this message translates to:
  /// **'카카오 로그인'**
  String get cIntKakao;

  /// No description provided for @cIntNaver.
  ///
  /// In ko, this message translates to:
  /// **'네이버 로그인'**
  String get cIntNaver;

  /// No description provided for @cIntGoogle.
  ///
  /// In ko, this message translates to:
  /// **'구글 로그인'**
  String get cIntGoogle;

  /// No description provided for @cIntApple.
  ///
  /// In ko, this message translates to:
  /// **'애플 로그인'**
  String get cIntApple;

  /// No description provided for @cFirstRunTitle.
  ///
  /// In ko, this message translates to:
  /// **'환영합니다! 사장님 계정을 만들어 주세요'**
  String get cFirstRunTitle;

  /// No description provided for @cFirstRunBody.
  ///
  /// In ko, this message translates to:
  /// **'설치할 때 화면에 나온 12자리 설치 코드를 입력하세요. 이 계정으로 모든 설정을 관리해요.'**
  String get cFirstRunBody;

  /// No description provided for @cFirstRunCode.
  ///
  /// In ko, this message translates to:
  /// **'설치 코드'**
  String get cFirstRunCode;

  /// No description provided for @cName.
  ///
  /// In ko, this message translates to:
  /// **'이름'**
  String get cName;

  /// No description provided for @cFirstRunCreate.
  ///
  /// In ko, this message translates to:
  /// **'계정 만들고 시작하기'**
  String get cFirstRunCreate;

  /// No description provided for @cWrongSetupCode.
  ///
  /// In ko, this message translates to:
  /// **'설치 코드가 맞지 않아요'**
  String get cWrongSetupCode;

  /// No description provided for @cSetupCodeExpired.
  ///
  /// In ko, this message translates to:
  /// **'설치 코드 유효 기간(7일)이 지났어요. 설치를 도와준 개발자나 설치 담당에게 새 코드를 요청하세요'**
  String get cSetupCodeExpired;

  /// No description provided for @cWeakPassword.
  ///
  /// In ko, this message translates to:
  /// **'비밀번호는 12자 이상이어야 해요'**
  String get cWeakPassword;

  /// No description provided for @cInvalidValue.
  ///
  /// In ko, this message translates to:
  /// **'입력값을 확인해 주세요'**
  String get cInvalidValue;

  /// No description provided for @cSetupNothingSaved.
  ///
  /// In ko, this message translates to:
  /// **'저장된 값이 없어요. 먼저 저장한 뒤 잠금을 풀어 주세요'**
  String get cSetupNothingSaved;

  /// No description provided for @cSetupUnlockLeft.
  ///
  /// In ko, this message translates to:
  /// **'{minutes}분 후 잠겨요'**
  String cSetupUnlockLeft(String minutes);

  /// No description provided for @cSetupTestApiKey.
  ///
  /// In ko, this message translates to:
  /// **'API 키 확인'**
  String get cSetupTestApiKey;

  /// No description provided for @cSetupNeedsKey.
  ///
  /// In ko, this message translates to:
  /// **'PortOne 채널 키나 토스페이먼츠(사용 켜짐)가 필요해요'**
  String get cSetupNeedsKey;

  /// No description provided for @cSetupOtherMethods.
  ///
  /// In ko, this message translates to:
  /// **'기타 결제수단'**
  String get cSetupOtherMethods;

  /// No description provided for @cSlotHintCard.
  ///
  /// In ko, this message translates to:
  /// **'PortOne 콘솔의 채널 목록에서 일반결제(카드) 채널 키를 복사하세요'**
  String get cSlotHintCard;

  /// No description provided for @cSlotHintBilling.
  ///
  /// In ko, this message translates to:
  /// **'정기결제(빌링키) 채널 키예요. 비워 두면 카드 채널 키를 써요'**
  String get cSlotHintBilling;

  /// No description provided for @cSlotHintIdentity.
  ///
  /// In ko, this message translates to:
  /// **'본인인증 채널 키예요. 본인인증 로그인에 쓰여요'**
  String get cSlotHintIdentity;

  /// No description provided for @cSlotHintCashReceipt.
  ///
  /// In ko, this message translates to:
  /// **'현금영수증 채널 키예요. 서버에서만 쓰고 고객 앱에는 보내지 않아요'**
  String get cSlotHintCashReceipt;

  /// No description provided for @cSlotHintMethod.
  ///
  /// In ko, this message translates to:
  /// **'이 결제수단의 채널 키를 PortOne 콘솔에서 복사하세요'**
  String get cSlotHintMethod;

  /// No description provided for @cLangStepTitle.
  ///
  /// In ko, this message translates to:
  /// **'콘솔 언어'**
  String get cLangStepTitle;

  /// No description provided for @cLangStepBody.
  ///
  /// In ko, this message translates to:
  /// **'이 콘솔을 볼 언어예요. 나라와 상관없이 고를 수 있어요.'**
  String get cLangStepBody;

  /// No description provided for @cCountryStepTitle.
  ///
  /// In ko, this message translates to:
  /// **'나라'**
  String get cCountryStepTitle;

  /// No description provided for @cCountryStepBody.
  ///
  /// In ko, this message translates to:
  /// **'사업하는 나라를 고르세요. 통화, 시간대, 약관과 결제 서비스가 이 나라에 맞춰져요.'**
  String get cCountryStepBody;

  /// No description provided for @cCountrySearch.
  ///
  /// In ko, this message translates to:
  /// **'나라 검색'**
  String get cCountrySearch;

  /// No description provided for @cCountryDetected.
  ///
  /// In ko, this message translates to:
  /// **'이 서버는 {name}에 있는 것 같아요. 맞는지 확인해 주세요.'**
  String cCountryDetected(String name);

  /// No description provided for @cCountryReviewed.
  ///
  /// In ko, this message translates to:
  /// **'검토됨'**
  String get cCountryReviewed;

  /// No description provided for @cCountryDraft.
  ///
  /// In ko, this message translates to:
  /// **'초안'**
  String get cCountryDraft;

  /// No description provided for @cCountryContact.
  ///
  /// In ko, this message translates to:
  /// **'문의해 주세요'**
  String get cCountryContact;

  /// No description provided for @cCountryNone.
  ///
  /// In ko, this message translates to:
  /// **'찾는 나라가 없어요.'**
  String get cCountryNone;

  /// No description provided for @cCountryPreviewTitle.
  ///
  /// In ko, this message translates to:
  /// **'{name}에서 준비되는 것'**
  String cCountryPreviewTitle(String name);

  /// No description provided for @cCountryCurrency.
  ///
  /// In ko, this message translates to:
  /// **'통화'**
  String get cCountryCurrency;

  /// No description provided for @cCountryPriceSample.
  ///
  /// In ko, this message translates to:
  /// **'가격 표시 예: {price}'**
  String cCountryPriceSample(String price);

  /// No description provided for @cCountryZones.
  ///
  /// In ko, this message translates to:
  /// **'시간대'**
  String get cCountryZones;

  /// No description provided for @cCountryLanguages.
  ///
  /// In ko, this message translates to:
  /// **'고객 언어'**
  String get cCountryLanguages;

  /// No description provided for @cCountryProviders.
  ///
  /// In ko, this message translates to:
  /// **'추천 서비스'**
  String get cCountryProviders;

  /// No description provided for @cCountryLegal.
  ///
  /// In ko, this message translates to:
  /// **'준비되는 약관·방침'**
  String get cCountryLegal;

  /// No description provided for @cCountryMaturity.
  ///
  /// In ko, this message translates to:
  /// **'준비 상태'**
  String get cCountryMaturity;

  /// No description provided for @cCountryDraftWarn.
  ///
  /// In ko, this message translates to:
  /// **'이 나라 설정은 아직 검토 전이에요. 결제를 받기 전에 현지 변호사에게 확인하세요.'**
  String get cCountryDraftWarn;

  /// No description provided for @cCountryDraftAck.
  ///
  /// In ko, this message translates to:
  /// **'읽었어요. 결제를 받기 전에 현지 변호사에게 확인할게요.'**
  String get cCountryDraftAck;

  /// No description provided for @cCountryConfirm.
  ///
  /// In ko, this message translates to:
  /// **'이 나라로 정하기'**
  String get cCountryConfirm;

  /// No description provided for @cCountrySaved.
  ///
  /// In ko, this message translates to:
  /// **'나라를 정했어요.'**
  String get cCountrySaved;

  /// No description provided for @cCountryChangeNote.
  ///
  /// In ko, this message translates to:
  /// **'첫 실제 결제 전까지는 설정에서 나라를 바꿀 수 있어요.'**
  String get cCountryChangeNote;

  /// No description provided for @cCountryDocTerms.
  ///
  /// In ko, this message translates to:
  /// **'이용약관'**
  String get cCountryDocTerms;

  /// No description provided for @cCountryDocPrivacy.
  ///
  /// In ko, this message translates to:
  /// **'개인정보처리방침'**
  String get cCountryDocPrivacy;

  /// No description provided for @cCountryDocLocation.
  ///
  /// In ko, this message translates to:
  /// **'위치기반서비스 이용약관'**
  String get cCountryDocLocation;

  /// No description provided for @err_site_in_preview.
  ///
  /// In ko, this message translates to:
  /// **'아직 결제를 받을 준비 중이에요. 잠시 후 다시 시도해 주세요.'**
  String get err_site_in_preview;

  /// No description provided for @err_country_locked.
  ///
  /// In ko, this message translates to:
  /// **'첫 실제 결제 이후에는 나라를 바꿀 수 없어요.'**
  String get err_country_locked;

  /// No description provided for @err_unknown_country.
  ///
  /// In ko, this message translates to:
  /// **'선택할 수 없는 나라예요.'**
  String get err_unknown_country;

  /// No description provided for @err_invalid_marketplace_model.
  ///
  /// In ko, this message translates to:
  /// **'이 나라에서는 쓸 수 없는 판매 방식이에요.'**
  String get err_invalid_marketplace_model;

  /// No description provided for @err_invalid_locale.
  ///
  /// In ko, this message translates to:
  /// **'쓸 수 없는 언어예요.'**
  String get err_invalid_locale;

  /// No description provided for @cGoLiveTitle.
  ///
  /// In ko, this message translates to:
  /// **'사이트가 미리보기 상태예요'**
  String get cGoLiveTitle;

  /// No description provided for @cGoLiveBody.
  ///
  /// In ko, this message translates to:
  /// **'테스트 결제는 돼요. 아래를 마치면 실제 결제가 시작돼요.'**
  String get cGoLiveBody;

  /// No description provided for @cGateCountry.
  ///
  /// In ko, this message translates to:
  /// **'나라 정하기'**
  String get cGateCountry;

  /// No description provided for @cGateDraft.
  ///
  /// In ko, this message translates to:
  /// **'검토 전 나라 설정 확인하기'**
  String get cGateDraft;

  /// No description provided for @cGateBusiness.
  ///
  /// In ko, this message translates to:
  /// **'사업자 정보 입력하기'**
  String get cGateBusiness;

  /// No description provided for @cGateModel.
  ///
  /// In ko, this message translates to:
  /// **'판매 방식 정하기'**
  String get cGateModel;

  /// No description provided for @cGateKeys.
  ///
  /// In ko, this message translates to:
  /// **'결제를 실제 결제 키로 바꾸기'**
  String get cGateKeys;

  /// No description provided for @cGateLegal.
  ///
  /// In ko, this message translates to:
  /// **'약관·방침 게시하기'**
  String get cGateLegal;

  /// No description provided for @cGatePortoneTest.
  ///
  /// In ko, this message translates to:
  /// **'포트원 채널이 테스트 채널이에요'**
  String get cGatePortoneTest;

  /// No description provided for @sgConsentHint.
  ///
  /// In ko, this message translates to:
  /// **'필수 항목에 동의해야 인증번호를 받을 수 있어요.'**
  String get sgConsentHint;

  /// No description provided for @err_required_consent.
  ///
  /// In ko, this message translates to:
  /// **'가입하려면 필수 약관에 모두 동의해 주세요'**
  String get err_required_consent;

  /// No description provided for @sgOverseasNote.
  ///
  /// In ko, this message translates to:
  /// **'서비스 가입에 꼭 필요한 동의예요. 동의하지 않으면 가입할 수 없어요. AI 상담을 쓰면 고객이 입력한 문장과 상담 맥락이 미국의 Anthropic, PBC에 전송되어 AI 답변을 만들어요. 가입 후에는 동의 관리에서 철회할 수 있지만, 철회하면 푸시 알림과 AI 상담을 쓸 수 없어요.'**
  String get sgOverseasNote;

  /// No description provided for @cStaffInvite.
  ///
  /// In ko, this message translates to:
  /// **'직원 초대'**
  String get cStaffInvite;

  /// No description provided for @cStaffInviteTitle.
  ///
  /// In ko, this message translates to:
  /// **'직원 초대하기'**
  String get cStaffInviteTitle;

  /// No description provided for @cStaffInviteBody.
  ///
  /// In ko, this message translates to:
  /// **'직원 휴대폰으로 인증번호를 보내요. 직원은 이 번호로 24시간 안에 비밀번호를 정하면 돼요.'**
  String get cStaffInviteBody;

  /// No description provided for @cStaffPhone.
  ///
  /// In ko, this message translates to:
  /// **'휴대폰 번호'**
  String get cStaffPhone;

  /// No description provided for @cStaffPhoneNeeded.
  ///
  /// In ko, this message translates to:
  /// **'이 직원은 휴대폰 번호가 없어요. 번호를 입력하면 저장하고 인증번호를 보내요.'**
  String get cStaffPhoneNeeded;

  /// No description provided for @cStaffChannel.
  ///
  /// In ko, this message translates to:
  /// **'인증번호 전달 방법'**
  String get cStaffChannel;

  /// No description provided for @cStaffChannelSms.
  ///
  /// In ko, this message translates to:
  /// **'문자로 보내기'**
  String get cStaffChannelSms;

  /// No description provided for @cStaffChannelCopy.
  ///
  /// In ko, this message translates to:
  /// **'직접 전달 (복사)'**
  String get cStaffChannelCopy;

  /// No description provided for @cStaffCodeTitle.
  ///
  /// In ko, this message translates to:
  /// **'인증번호'**
  String get cStaffCodeTitle;

  /// No description provided for @cStaffCodeBody.
  ///
  /// In ko, this message translates to:
  /// **'이 번호를 직원에게 전달하세요. 한 번만 쓸 수 있고 24시간 동안 유효해요. 이 화면을 닫으면 다시 볼 수 없어요.'**
  String get cStaffCodeBody;

  /// No description provided for @cStaffSentSms.
  ///
  /// In ko, this message translates to:
  /// **'문자를 보냈어요. 직원은 24시간 안에 입력해야 해요.'**
  String get cStaffSentSms;

  /// No description provided for @cStaffInvited.
  ///
  /// In ko, this message translates to:
  /// **'초대했어요'**
  String get cStaffInvited;

  /// No description provided for @cStaffInvitePending.
  ///
  /// In ko, this message translates to:
  /// **'초대 대기 중 (비밀번호 미설정)'**
  String get cStaffInvitePending;

  /// No description provided for @cStaffAdminOnly.
  ///
  /// In ko, this message translates to:
  /// **'관리자 권한은 관리자만 줄 수 있어요'**
  String get cStaffAdminOnly;

  /// No description provided for @cStaffInviteResend.
  ///
  /// In ko, this message translates to:
  /// **'인증번호 다시 보내기'**
  String get cStaffInviteResend;

  /// No description provided for @cStaffSendCode.
  ///
  /// In ko, this message translates to:
  /// **'보내기'**
  String get cStaffSendCode;

  /// No description provided for @cMfaTitle.
  ///
  /// In ko, this message translates to:
  /// **'2단계 인증'**
  String get cMfaTitle;

  /// No description provided for @cMfaCode.
  ///
  /// In ko, this message translates to:
  /// **'인증 앱의 6자리 코드'**
  String get cMfaCode;

  /// No description provided for @cMfaRecovery.
  ///
  /// In ko, this message translates to:
  /// **'복구 코드'**
  String get cMfaRecovery;

  /// No description provided for @cMfaUseRecovery.
  ///
  /// In ko, this message translates to:
  /// **'복구 코드 사용'**
  String get cMfaUseRecovery;

  /// No description provided for @cMfaUseCode.
  ///
  /// In ko, this message translates to:
  /// **'인증 앱 코드 사용'**
  String get cMfaUseCode;

  /// No description provided for @cMfaVerify.
  ///
  /// In ko, this message translates to:
  /// **'확인'**
  String get cMfaVerify;

  /// No description provided for @cMfaBack.
  ///
  /// In ko, this message translates to:
  /// **'로그인 화면으로'**
  String get cMfaBack;

  /// No description provided for @cMfaEnrolTitle.
  ///
  /// In ko, this message translates to:
  /// **'2단계 인증 설정'**
  String get cMfaEnrolTitle;

  /// No description provided for @cMfaEnrolBody.
  ///
  /// In ko, this message translates to:
  /// **'관리자는 인증 앱 사용이 필요해요. Google Authenticator, 1Password 같은 앱에 아래 키를 추가한 뒤 앱에 표시된 6자리 코드를 입력하세요.'**
  String get cMfaEnrolBody;

  /// No description provided for @cMfaSecret.
  ///
  /// In ko, this message translates to:
  /// **'설정 키'**
  String get cMfaSecret;

  /// No description provided for @cMfaLink.
  ///
  /// In ko, this message translates to:
  /// **'설정 링크 (otpauth)'**
  String get cMfaLink;

  /// No description provided for @cMfaCopy.
  ///
  /// In ko, this message translates to:
  /// **'복사'**
  String get cMfaCopy;

  /// No description provided for @cMfaCopied.
  ///
  /// In ko, this message translates to:
  /// **'복사했어요'**
  String get cMfaCopied;

  /// No description provided for @cMfaConfirm.
  ///
  /// In ko, this message translates to:
  /// **'확인하고 2단계 인증 켜기'**
  String get cMfaConfirm;

  /// No description provided for @cMfaCodesTitle.
  ///
  /// In ko, this message translates to:
  /// **'복구 코드를 저장하세요'**
  String get cMfaCodesTitle;

  /// No description provided for @cMfaCodesBody.
  ///
  /// In ko, this message translates to:
  /// **'인증 앱을 잃어버리면 각 코드를 한 번씩 쓸 수 있어요. 이 화면에서만 보여요.'**
  String get cMfaCodesBody;

  /// No description provided for @cMfaDownload.
  ///
  /// In ko, this message translates to:
  /// **'파일로 저장'**
  String get cMfaDownload;

  /// No description provided for @cMfaSaveFailed.
  ///
  /// In ko, this message translates to:
  /// **'이 기기에서 파일을 저장할 수 없어요. 복사해서 보관하세요.'**
  String get cMfaSaveFailed;

  /// No description provided for @cMfaContinue.
  ///
  /// In ko, this message translates to:
  /// **'콘솔로 들어가기'**
  String get cMfaContinue;

  /// No description provided for @cMfaInvalid.
  ///
  /// In ko, this message translates to:
  /// **'코드가 맞지 않아요. 휴대폰 시간이 맞는지 확인하고 다시 입력하세요.'**
  String get cMfaInvalid;

  /// No description provided for @cMfaExpired.
  ///
  /// In ko, this message translates to:
  /// **'로그인 시간이 지났어요. 비밀번호부터 다시 입력하세요.'**
  String get cMfaExpired;

  /// No description provided for @cMfaLocked.
  ///
  /// In ko, this message translates to:
  /// **'시도가 너무 많아요. 몇 분 뒤에 다시 시도하세요.'**
  String get cMfaLocked;

  /// No description provided for @cStaffReset.
  ///
  /// In ko, this message translates to:
  /// **'비밀번호 재설정'**
  String get cStaffReset;

  /// No description provided for @cStaffResetConfirm.
  ///
  /// In ko, this message translates to:
  /// **'이 직원의 비밀번호를 재설정할까요? 모든 기기에서 로그아웃돼요.'**
  String get cStaffResetConfirm;

  /// No description provided for @cStaffResetTitle.
  ///
  /// In ko, this message translates to:
  /// **'재설정 인증번호'**
  String get cStaffResetTitle;

  /// No description provided for @cStaffResetBody.
  ///
  /// In ko, this message translates to:
  /// **'이 인증번호는 24시간 동안 한 번만 쓸 수 있어요. 직원이 비밀번호를 정하면 모든 기기에서 로그아웃돼요.'**
  String get cStaffResetBody;

  /// No description provided for @cStepUpTitle.
  ///
  /// In ko, this message translates to:
  /// **'인증 앱 코드로 한 번 더 확인'**
  String get cStepUpTitle;

  /// No description provided for @cStepUpBody.
  ///
  /// In ko, this message translates to:
  /// **'이 작업은 인증 앱의 6자리 코드가 필요해요. 확인하면 5분 동안 이어서 쓸 수 있어요.'**
  String get cStepUpBody;

  /// No description provided for @cStepUpConfirm.
  ///
  /// In ko, this message translates to:
  /// **'확인하고 계속'**
  String get cStepUpConfirm;

  /// No description provided for @cStepUpCancel.
  ///
  /// In ko, this message translates to:
  /// **'취소'**
  String get cStepUpCancel;

  /// No description provided for @err_stepup_required.
  ///
  /// In ko, this message translates to:
  /// **'이 작업은 인증 앱 코드로 한 번 더 확인해야 해요.'**
  String get err_stepup_required;

  /// No description provided for @subTitle.
  ///
  /// In ko, this message translates to:
  /// **'정기 청소'**
  String get subTitle;

  /// No description provided for @subNew.
  ///
  /// In ko, this message translates to:
  /// **'정기 청소 신청'**
  String get subNew;

  /// No description provided for @subCadence.
  ///
  /// In ko, this message translates to:
  /// **'주기'**
  String get subCadence;

  /// No description provided for @subWeekly.
  ///
  /// In ko, this message translates to:
  /// **'매주'**
  String get subWeekly;

  /// No description provided for @subBiweekly.
  ///
  /// In ko, this message translates to:
  /// **'2주마다'**
  String get subBiweekly;

  /// No description provided for @subEvery4Weeks.
  ///
  /// In ko, this message translates to:
  /// **'4주마다'**
  String get subEvery4Weeks;

  /// No description provided for @subWeekday.
  ///
  /// In ko, this message translates to:
  /// **'요일'**
  String get subWeekday;

  /// No description provided for @subHour.
  ///
  /// In ko, this message translates to:
  /// **'시작 시간'**
  String get subHour;

  /// No description provided for @subDiscountNote.
  ///
  /// In ko, this message translates to:
  /// **'정기 청소는 방문마다 {percent}% 할인돼요'**
  String subDiscountNote(String percent);

  /// No description provided for @subChargeNote.
  ///
  /// In ko, this message translates to:
  /// **'방문 하루 전에 등록된 카드로 결제해요'**
  String get subChargeNote;

  /// No description provided for @subCreate.
  ///
  /// In ko, this message translates to:
  /// **'신청하기'**
  String get subCreate;

  /// No description provided for @subCreated.
  ///
  /// In ko, this message translates to:
  /// **'정기 청소를 신청했어요'**
  String get subCreated;

  /// No description provided for @subNeedAddress.
  ///
  /// In ko, this message translates to:
  /// **'방문할 주소를 먼저 등록해 주세요'**
  String get subNeedAddress;

  /// No description provided for @subListEmpty.
  ///
  /// In ko, this message translates to:
  /// **'아직 정기 청소가 없어요'**
  String get subListEmpty;

  /// No description provided for @subStatusActive.
  ///
  /// In ko, this message translates to:
  /// **'이용 중'**
  String get subStatusActive;

  /// No description provided for @subStatusPaused.
  ///
  /// In ko, this message translates to:
  /// **'일시 정지'**
  String get subStatusPaused;

  /// No description provided for @subStatusCancelled.
  ///
  /// In ko, this message translates to:
  /// **'해지됨'**
  String get subStatusCancelled;

  /// No description provided for @subNextVisit.
  ///
  /// In ko, this message translates to:
  /// **'다음 방문 {date}'**
  String subNextVisit(String date);

  /// No description provided for @subPause.
  ///
  /// In ko, this message translates to:
  /// **'일시 정지'**
  String get subPause;

  /// No description provided for @subResume.
  ///
  /// In ko, this message translates to:
  /// **'다시 시작'**
  String get subResume;

  /// No description provided for @subCancelSub.
  ///
  /// In ko, this message translates to:
  /// **'정기 청소 해지'**
  String get subCancelSub;

  /// No description provided for @subCancelConfirm.
  ///
  /// In ko, this message translates to:
  /// **'앞으로의 정기 방문이 취소돼요. 이미 예약된 방문은 따로 취소해 주세요.'**
  String get subCancelConfirm;

  /// No description provided for @subSkip.
  ///
  /// In ko, this message translates to:
  /// **'이번 방문 건너뛰기'**
  String get subSkip;

  /// No description provided for @subMove.
  ///
  /// In ko, this message translates to:
  /// **'날짜 변경'**
  String get subMove;

  /// No description provided for @subVisitLocked.
  ///
  /// In ko, this message translates to:
  /// **'방문 하루 전부터는 변경할 수 없어요'**
  String get subVisitLocked;

  /// No description provided for @subPausedPayment.
  ///
  /// In ko, this message translates to:
  /// **'결제가 계속 실패해 멈췄어요. 카드를 바꾼 뒤 다시 시작해 주세요.'**
  String get subPausedPayment;

  /// No description provided for @subStatePlanned.
  ///
  /// In ko, this message translates to:
  /// **'예정'**
  String get subStatePlanned;

  /// No description provided for @subStateBooked.
  ///
  /// In ko, this message translates to:
  /// **'예약됨'**
  String get subStateBooked;

  /// No description provided for @subStateSkipped.
  ///
  /// In ko, this message translates to:
  /// **'건너뜀'**
  String get subStateSkipped;

  /// No description provided for @subStateMissed.
  ///
  /// In ko, this message translates to:
  /// **'놓침'**
  String get subStateMissed;

  /// No description provided for @pSubsTitle.
  ///
  /// In ko, this message translates to:
  /// **'정기 고객'**
  String get pSubsTitle;

  /// No description provided for @pSubsEmpty.
  ///
  /// In ko, this message translates to:
  /// **'정기 고객이 아직 없어요'**
  String get pSubsEmpty;

  /// No description provided for @cSubsTitle.
  ///
  /// In ko, this message translates to:
  /// **'정기 청소 구독'**
  String get cSubsTitle;

  /// No description provided for @cSubsEdit.
  ///
  /// In ko, this message translates to:
  /// **'고객 대신 수정'**
  String get cSubsEdit;

  /// No description provided for @cMrr.
  ///
  /// In ko, this message translates to:
  /// **'월 반복 매출 (MRR)'**
  String get cMrr;

  /// No description provided for @cChurn.
  ///
  /// In ko, this message translates to:
  /// **'해지율'**
  String get cChurn;

  /// No description provided for @cActiveSubs.
  ///
  /// In ko, this message translates to:
  /// **'이용 중 구독'**
  String get cActiveSubs;

  /// No description provided for @cRecognized.
  ///
  /// In ko, this message translates to:
  /// **'기간 인식 매출'**
  String get cRecognized;

  /// No description provided for @cSubsLoadFailed.
  ///
  /// In ko, this message translates to:
  /// **'구독 목록을 불러오지 못했어요'**
  String get cSubsLoadFailed;

  /// No description provided for @tTaxSection.
  ///
  /// In ko, this message translates to:
  /// **'세무'**
  String get tTaxSection;

  /// No description provided for @tVatQuarter.
  ///
  /// In ko, this message translates to:
  /// **'{q}분기 부가세 CSV'**
  String tVatQuarter(String q);

  /// No description provided for @tVatYear.
  ///
  /// In ko, this message translates to:
  /// **'연도'**
  String get tVatYear;

  /// No description provided for @tExportWithholding.
  ///
  /// In ko, this message translates to:
  /// **'지급명세서 CSV'**
  String get tExportWithholding;

  /// No description provided for @tExportTaxInvoices.
  ///
  /// In ko, this message translates to:
  /// **'세금계산서 업로드 CSV'**
  String get tExportTaxInvoices;

  /// No description provided for @tReExport.
  ///
  /// In ko, this message translates to:
  /// **'다시 내보내기'**
  String get tReExport;

  /// No description provided for @tReExportTitle.
  ///
  /// In ko, this message translates to:
  /// **'다시 내보내기'**
  String get tReExportTitle;

  /// No description provided for @tReExportConfirm.
  ///
  /// In ko, this message translates to:
  /// **'이미 내보낸 세금계산서 요청을 같은 파일로 다시 받아요. 파일을 잃어버렸거나 손상됐을 때만 사용하세요.'**
  String get tReExportConfirm;

  /// No description provided for @tTaxLayoutNote.
  ///
  /// In ko, this message translates to:
  /// **'홈택스 실제 양식과 대조한 뒤 올려주세요. 열 구성은 아직 확인되지 않았어요.'**
  String get tTaxLayoutNote;

  /// No description provided for @tCashReceipts.
  ///
  /// In ko, this message translates to:
  /// **'현금영수증'**
  String get tCashReceipts;

  /// No description provided for @tCashIssued.
  ///
  /// In ko, this message translates to:
  /// **'발급 완료'**
  String get tCashIssued;

  /// No description provided for @tCashFailed.
  ///
  /// In ko, this message translates to:
  /// **'발급 실패'**
  String get tCashFailed;

  /// No description provided for @tCashPending.
  ///
  /// In ko, this message translates to:
  /// **'대기'**
  String get tCashPending;

  /// No description provided for @tCashCancelled.
  ///
  /// In ko, this message translates to:
  /// **'취소됨'**
  String get tCashCancelled;

  /// No description provided for @tReissue.
  ///
  /// In ko, this message translates to:
  /// **'재발급'**
  String get tReissue;

  /// No description provided for @tTaxInvoices.
  ///
  /// In ko, this message translates to:
  /// **'세금계산서'**
  String get tTaxInvoices;

  /// No description provided for @tApprovalNumber.
  ///
  /// In ko, this message translates to:
  /// **'승인번호'**
  String get tApprovalNumber;

  /// No description provided for @tIssuedOn.
  ///
  /// In ko, this message translates to:
  /// **'발행일'**
  String get tIssuedOn;

  /// No description provided for @tMarkIssued.
  ///
  /// In ko, this message translates to:
  /// **'발행 완료 표시'**
  String get tMarkIssued;

  /// No description provided for @tQueueEmpty.
  ///
  /// In ko, this message translates to:
  /// **'대기 중인 요청이 없어요'**
  String get tQueueEmpty;

  /// No description provided for @tWithholdingLabel.
  ///
  /// In ko, this message translates to:
  /// **'원천징수'**
  String get tWithholdingLabel;

  /// No description provided for @tGrossAmount.
  ///
  /// In ko, this message translates to:
  /// **'지급총액'**
  String get tGrossAmount;

  /// No description provided for @tIncomeTax.
  ///
  /// In ko, this message translates to:
  /// **'소득세'**
  String get tIncomeTax;

  /// No description provided for @tLocalTax.
  ///
  /// In ko, this message translates to:
  /// **'지방소득세'**
  String get tLocalTax;

  /// No description provided for @tNetAmount.
  ///
  /// In ko, this message translates to:
  /// **'실지급액'**
  String get tNetAmount;

  /// No description provided for @tNoWithholding.
  ///
  /// In ko, this message translates to:
  /// **'원천징수 없음 (사업자 등록)'**
  String get tNoWithholding;

  /// No description provided for @tEstWithholding.
  ///
  /// In ko, this message translates to:
  /// **'예상 원천징수 (미지급분 기준)'**
  String get tEstWithholding;

  /// No description provided for @tReceiptOptions.
  ///
  /// In ko, this message translates to:
  /// **'영수증 선택'**
  String get tReceiptOptions;

  /// No description provided for @tWantCashReceipt.
  ///
  /// In ko, this message translates to:
  /// **'현금영수증 받기'**
  String get tWantCashReceipt;

  /// No description provided for @tCashForIncome.
  ///
  /// In ko, this message translates to:
  /// **'소득공제용 (휴대폰 번호)'**
  String get tCashForIncome;

  /// No description provided for @tCashForBusiness.
  ///
  /// In ko, this message translates to:
  /// **'지출증빙용 (사업자번호)'**
  String get tCashForBusiness;

  /// No description provided for @tWantTaxInvoice.
  ///
  /// In ko, this message translates to:
  /// **'세금계산서 받기 (사업자)'**
  String get tWantTaxInvoice;

  /// No description provided for @tPhoneForReceipt.
  ///
  /// In ko, this message translates to:
  /// **'휴대폰 번호'**
  String get tPhoneForReceipt;

  /// No description provided for @tBusinessNumber.
  ///
  /// In ko, this message translates to:
  /// **'사업자등록번호'**
  String get tBusinessNumber;

  /// No description provided for @tCompanyName.
  ///
  /// In ko, this message translates to:
  /// **'상호'**
  String get tCompanyName;

  /// No description provided for @tRepresentative.
  ///
  /// In ko, this message translates to:
  /// **'대표자'**
  String get tRepresentative;

  /// No description provided for @tInvoiceEmail.
  ///
  /// In ko, this message translates to:
  /// **'세금계산서 받을 이메일'**
  String get tInvoiceEmail;

  /// No description provided for @tReceiptSave.
  ///
  /// In ko, this message translates to:
  /// **'저장하고 결제'**
  String get tReceiptSave;

  /// No description provided for @tReceiptSaveFailed.
  ///
  /// In ko, this message translates to:
  /// **'영수증 정보를 저장하지 못했어요'**
  String get tReceiptSaveFailed;

  /// No description provided for @tTaxType.
  ///
  /// In ko, this message translates to:
  /// **'세무 유형'**
  String get tTaxType;

  /// No description provided for @tTaxFreelancer.
  ///
  /// In ko, this message translates to:
  /// **'프리랜서 (원천징수)'**
  String get tTaxFreelancer;

  /// No description provided for @tTaxBusiness.
  ///
  /// In ko, this message translates to:
  /// **'사업자 등록 (원천징수 없음)'**
  String get tTaxBusiness;

  /// No description provided for @tReceiptSettings.
  ///
  /// In ko, this message translates to:
  /// **'영수증 설정'**
  String get tReceiptSettings;

  /// No description provided for @cIntTossPayments.
  ///
  /// In ko, this message translates to:
  /// **'결제 (토스페이먼츠)'**
  String get cIntTossPayments;

  /// No description provided for @cSetupGatewayLive.
  ///
  /// In ko, this message translates to:
  /// **'결제를 받는 곳: {name}'**
  String cSetupGatewayLive(String name);

  /// No description provided for @cSetupGatewayNone.
  ///
  /// In ko, this message translates to:
  /// **'지금 결제를 받는 곳이 없어요. PortOne이나 토스페이먼츠를 설정하거나, 토스페이먼츠의 사용을 켜세요.'**
  String get cSetupGatewayNone;

  /// No description provided for @cPayMethodGateway.
  ///
  /// In ko, this message translates to:
  /// **'결제사: {name}'**
  String cPayMethodGateway(String name);

  /// No description provided for @cSetupGatewayTestKeys.
  ///
  /// In ko, this message translates to:
  /// **'(테스트 키: 실제 돈이 오가지 않아요)'**
  String get cSetupGatewayTestKeys;

  /// No description provided for @cSetupBillingInvalidKey.
  ///
  /// In ko, this message translates to:
  /// **'자동결제(빌링) 키가 올바르지 않아요. 빌링 MID의 키를 확인해 주세요'**
  String get cSetupBillingInvalidKey;

  /// No description provided for @err_invalid_client_key.
  ///
  /// In ko, this message translates to:
  /// **'클라이언트 키는 test_ck_ 또는 live_ck_로 시작해야 해요.'**
  String get err_invalid_client_key;

  /// No description provided for @err_gateway_in_use.
  ///
  /// In ko, this message translates to:
  /// **'이 결제사에 진행 중인 결제, 저장된 카드나 남은 환불이 있어 연결을 끊을 수 없어요. 새 결제만 멈추려면 토스페이먼츠는 사용을 끄고, PortOne은 채널 키 칸을 지우세요.'**
  String get err_gateway_in_use;

  /// No description provided for @err_key_mode_mismatch.
  ///
  /// In ko, this message translates to:
  /// **'테스트 키와 라이브 키를 섞을 수 없어요. 같은 종류의 키를 넣어 주세요.'**
  String get err_key_mode_mismatch;

  /// No description provided for @reviewRuleLine.
  ///
  /// In ko, this message translates to:
  /// **'욕설, 개인정보, 허위·광고 내용은 금지되며 신고된 후기는 숨겨집니다.'**
  String get reviewRuleLine;

  /// No description provided for @reportAction.
  ///
  /// In ko, this message translates to:
  /// **'신고'**
  String get reportAction;

  /// No description provided for @reportSheetTitle.
  ///
  /// In ko, this message translates to:
  /// **'이 후기를 신고할까요?'**
  String get reportSheetTitle;

  /// No description provided for @reportReasonSpam.
  ///
  /// In ko, this message translates to:
  /// **'광고·스팸'**
  String get reportReasonSpam;

  /// No description provided for @reportReasonOffensive.
  ///
  /// In ko, this message translates to:
  /// **'욕설·혐오 표현'**
  String get reportReasonOffensive;

  /// No description provided for @reportReasonPersonal.
  ///
  /// In ko, this message translates to:
  /// **'개인정보 포함'**
  String get reportReasonPersonal;

  /// No description provided for @reportReasonOther.
  ///
  /// In ko, this message translates to:
  /// **'기타'**
  String get reportReasonOther;

  /// No description provided for @reportNoteHint.
  ///
  /// In ko, this message translates to:
  /// **'자세한 내용 (선택, 300자 이내)'**
  String get reportNoteHint;

  /// No description provided for @reportSubmit.
  ///
  /// In ko, this message translates to:
  /// **'신고하기'**
  String get reportSubmit;

  /// No description provided for @reportThanks.
  ///
  /// In ko, this message translates to:
  /// **'신고해 주셔서 감사해요. 운영팀이 확인할게요.'**
  String get reportThanks;

  /// No description provided for @reportAlready.
  ///
  /// In ko, this message translates to:
  /// **'이미 신고한 후기예요'**
  String get reportAlready;

  /// No description provided for @reportFailed.
  ///
  /// In ko, this message translates to:
  /// **'신고하지 못했어요. 다시 시도해 주세요.'**
  String get reportFailed;

  /// No description provided for @reviewBlocked.
  ///
  /// In ko, this message translates to:
  /// **'후기 작성이 제한된 계정이에요. 고객센터에 문의해 주세요.'**
  String get reviewBlocked;

  /// No description provided for @modTitle.
  ///
  /// In ko, this message translates to:
  /// **'후기 신고 관리'**
  String get modTitle;

  /// No description provided for @modEmpty.
  ///
  /// In ko, this message translates to:
  /// **'대기 중인 신고가 없어요'**
  String get modEmpty;

  /// No description provided for @modReports.
  ///
  /// In ko, this message translates to:
  /// **'신고 {count}건'**
  String modReports(String count);

  /// No description provided for @modKeep.
  ///
  /// In ko, this message translates to:
  /// **'유지'**
  String get modKeep;

  /// No description provided for @modHide.
  ///
  /// In ko, this message translates to:
  /// **'숨기기'**
  String get modHide;

  /// No description provided for @modDelete.
  ///
  /// In ko, this message translates to:
  /// **'삭제'**
  String get modDelete;

  /// No description provided for @modBlockAuthor.
  ///
  /// In ko, this message translates to:
  /// **'작성자 후기 제한'**
  String get modBlockAuthor;

  /// No description provided for @modUnblockAuthor.
  ///
  /// In ko, this message translates to:
  /// **'제한 해제'**
  String get modUnblockAuthor;

  /// No description provided for @modDone.
  ///
  /// In ko, this message translates to:
  /// **'처리했어요'**
  String get modDone;

  /// No description provided for @modFailed.
  ///
  /// In ko, this message translates to:
  /// **'처리하지 못했어요. 다시 시도해 주세요.'**
  String get modFailed;

  /// No description provided for @modHidden.
  ///
  /// In ko, this message translates to:
  /// **'숨겨진 후기'**
  String get modHidden;

  /// No description provided for @uUpdateBanner.
  ///
  /// In ko, this message translates to:
  /// **'새 버전 {version}이 나왔어요'**
  String uUpdateBanner(String version);

  /// No description provided for @uUpdateNow.
  ///
  /// In ko, this message translates to:
  /// **'업데이트'**
  String get uUpdateNow;

  /// No description provided for @uUpdateLater.
  ///
  /// In ko, this message translates to:
  /// **'나중에'**
  String get uUpdateLater;

  /// No description provided for @uUpdateRequiredTitle.
  ///
  /// In ko, this message translates to:
  /// **'새 버전이 필요해요'**
  String get uUpdateRequiredTitle;

  /// No description provided for @uUpdateRequiredBody.
  ///
  /// In ko, this message translates to:
  /// **'이 버전은 더 이상 쓸 수 없어요. 스토어에서 최신 버전으로 업데이트해 주세요.'**
  String get uUpdateRequiredBody;

  /// No description provided for @uUpdateStore.
  ///
  /// In ko, this message translates to:
  /// **'스토어에서 업데이트'**
  String get uUpdateStore;

  /// No description provided for @uUpdateStoreMissing.
  ///
  /// In ko, this message translates to:
  /// **'업데이트 주소를 준비 중이에요. 잠시 후 다시 열어 주세요.'**
  String get uUpdateStoreMissing;

  /// No description provided for @uCurrentVersion.
  ///
  /// In ko, this message translates to:
  /// **'현재 버전 {version}'**
  String uCurrentVersion(String version);

  /// No description provided for @uAppVersionTitle.
  ///
  /// In ko, this message translates to:
  /// **'앱 버전 관리'**
  String get uAppVersionTitle;

  /// No description provided for @uAppVersionHint.
  ///
  /// In ko, this message translates to:
  /// **'최소 버전보다 낮은 앱은 업데이트 화면에서 멈춰요. 최신 버전보다 낮으면 안내 배너가 떠요. 형식: 1.2.0'**
  String get uAppVersionHint;

  /// No description provided for @uMinVersion.
  ///
  /// In ko, this message translates to:
  /// **'최소 버전'**
  String get uMinVersion;

  /// No description provided for @uLatestVersion.
  ///
  /// In ko, this message translates to:
  /// **'최신 버전'**
  String get uLatestVersion;

  /// No description provided for @walletTitle.
  ///
  /// In ko, this message translates to:
  /// **'포인트 지갑'**
  String get walletTitle;

  /// No description provided for @walletBalance.
  ///
  /// In ko, this message translates to:
  /// **'사용 가능한 포인트'**
  String get walletBalance;

  /// No description provided for @walletPoints.
  ///
  /// In ko, this message translates to:
  /// **'{count} P'**
  String walletPoints(String count);

  /// No description provided for @walletExpiring.
  ///
  /// In ko, this message translates to:
  /// **'{days}일 안에 {count} P가 사라져요'**
  String walletExpiring(String days, String count);

  /// No description provided for @walletOff.
  ///
  /// In ko, this message translates to:
  /// **'포인트 적립은 아직 열리지 않았어요'**
  String get walletOff;

  /// No description provided for @walletEmpty.
  ///
  /// In ko, this message translates to:
  /// **'아직 포인트 내역이 없어요'**
  String get walletEmpty;

  /// No description provided for @walletHistory.
  ///
  /// In ko, this message translates to:
  /// **'최근 내역'**
  String get walletHistory;

  /// No description provided for @walletKindEarn.
  ///
  /// In ko, this message translates to:
  /// **'예약 적립'**
  String get walletKindEarn;

  /// No description provided for @walletKindWelcome.
  ///
  /// In ko, this message translates to:
  /// **'가입 환영 포인트'**
  String get walletKindWelcome;

  /// No description provided for @walletKindReferral.
  ///
  /// In ko, this message translates to:
  /// **'친구 추천 보상'**
  String get walletKindReferral;

  /// No description provided for @walletKindRefund.
  ///
  /// In ko, this message translates to:
  /// **'취소로 돌려받은 포인트'**
  String get walletKindRefund;

  /// No description provided for @walletKindSpend.
  ///
  /// In ko, this message translates to:
  /// **'예약 결제에 사용'**
  String get walletKindSpend;

  /// No description provided for @walletKindExpire.
  ///
  /// In ko, this message translates to:
  /// **'기간 만료로 소멸'**
  String get walletKindExpire;

  /// No description provided for @walletKindOther.
  ///
  /// In ko, this message translates to:
  /// **'포인트 조정'**
  String get walletKindOther;

  /// No description provided for @moreWallet.
  ///
  /// In ko, this message translates to:
  /// **'포인트 지갑'**
  String get moreWallet;

  /// No description provided for @payHistoryTitle.
  ///
  /// In ko, this message translates to:
  /// **'결제 내역'**
  String get payHistoryTitle;

  /// No description provided for @payHistoryEmpty.
  ///
  /// In ko, this message translates to:
  /// **'결제 내역이 없어요'**
  String get payHistoryEmpty;

  /// No description provided for @payStatusPaid.
  ///
  /// In ko, this message translates to:
  /// **'결제 완료'**
  String get payStatusPaid;

  /// No description provided for @payStatusRefunded.
  ///
  /// In ko, this message translates to:
  /// **'환불 완료'**
  String get payStatusRefunded;

  /// No description provided for @payStatusRefundPending.
  ///
  /// In ko, this message translates to:
  /// **'환불 진행 중'**
  String get payStatusRefundPending;

  /// No description provided for @payStatusPending.
  ///
  /// In ko, this message translates to:
  /// **'결제·입금 대기'**
  String get payStatusPending;

  /// No description provided for @payStatusClosed.
  ///
  /// In ko, this message translates to:
  /// **'결제되지 않음'**
  String get payStatusClosed;

  /// No description provided for @receiptTitle.
  ///
  /// In ko, this message translates to:
  /// **'전자 영수증'**
  String get receiptTitle;

  /// No description provided for @receiptLegal.
  ///
  /// In ko, this message translates to:
  /// **'상호'**
  String get receiptLegal;

  /// No description provided for @receiptRegNo.
  ///
  /// In ko, this message translates to:
  /// **'사업자등록번호'**
  String get receiptRegNo;

  /// No description provided for @receiptAddr.
  ///
  /// In ko, this message translates to:
  /// **'사업장 주소'**
  String get receiptAddr;

  /// No description provided for @receiptPhone.
  ///
  /// In ko, this message translates to:
  /// **'고객센터'**
  String get receiptPhone;

  /// No description provided for @receiptDate.
  ///
  /// In ko, this message translates to:
  /// **'결제일'**
  String get receiptDate;

  /// No description provided for @receiptCopy.
  ///
  /// In ko, this message translates to:
  /// **'영수증 내용 복사'**
  String get receiptCopy;

  /// No description provided for @receiptCopied.
  ///
  /// In ko, this message translates to:
  /// **'영수증 내용을 복사했어요'**
  String get receiptCopied;

  /// No description provided for @receiptNote.
  ///
  /// In ko, this message translates to:
  /// **'결제 확인용 영수증이에요. 세금계산서가 필요하면 예약 상세에서 따로 신청해 주세요.'**
  String get receiptNote;

  /// No description provided for @checkoutPointsUse.
  ///
  /// In ko, this message translates to:
  /// **'포인트 사용'**
  String get checkoutPointsUse;

  /// No description provided for @checkoutPointsAvail.
  ///
  /// In ko, this message translates to:
  /// **'보유 {count} P · 이번 결제에 최대 {max} P'**
  String checkoutPointsAvail(String count, String max);

  /// No description provided for @checkoutPointsNeedsWindow.
  ///
  /// In ko, this message translates to:
  /// **'포인트는 결제창으로 결제할 때 쓸 수 있어요'**
  String get checkoutPointsNeedsWindow;

  /// No description provided for @pointsLedgerTitle.
  ///
  /// In ko, this message translates to:
  /// **'포인트 원장'**
  String get pointsLedgerTitle;

  /// No description provided for @pointsAdjustAmount.
  ///
  /// In ko, this message translates to:
  /// **'포인트 (차감은 음수로 입력)'**
  String get pointsAdjustAmount;

  /// No description provided for @pointsAdjustReason.
  ///
  /// In ko, this message translates to:
  /// **'조정 사유'**
  String get pointsAdjustReason;

  /// No description provided for @pointsAdjustInvalid.
  ///
  /// In ko, this message translates to:
  /// **'0이 아닌 포인트와 사유를 입력해 주세요'**
  String get pointsAdjustInvalid;

  /// No description provided for @pointsAdjustDone.
  ///
  /// In ko, this message translates to:
  /// **'포인트를 조정했어요'**
  String get pointsAdjustDone;

  /// No description provided for @err_points_insufficient.
  ///
  /// In ko, this message translates to:
  /// **'포인트가 부족해요. 사용할 포인트를 줄여 주세요.'**
  String get err_points_insufficient;

  /// No description provided for @err_points_over_cap.
  ///
  /// In ko, this message translates to:
  /// **'이번 결제에 쓸 수 있는 포인트 한도를 넘었어요.'**
  String get err_points_over_cap;

  /// No description provided for @err_points_cover_total.
  ///
  /// In ko, this message translates to:
  /// **'포인트로 전액을 결제할 수는 없어요. 조금 줄여 주세요.'**
  String get err_points_cover_total;

  /// No description provided for @webBookNow.
  ///
  /// In ko, this message translates to:
  /// **'웹에서 바로 예약'**
  String get webBookNow;

  /// No description provided for @webBookSub.
  ///
  /// In ko, this message translates to:
  /// **'앱 설치 없이 바로 예약해요'**
  String get webBookSub;

  /// No description provided for @apPgBrowserNote.
  ///
  /// In ko, this message translates to:
  /// **'브라우저에서 결제를 마친 뒤 이 화면으로 돌아와 아래 버튼을 눌러 주세요.'**
  String get apPgBrowserNote;

  /// No description provided for @apPgBrowserDone.
  ///
  /// In ko, this message translates to:
  /// **'결제를 마쳤어요'**
  String get apPgBrowserDone;
}

class _TDelegate extends LocalizationsDelegate<T> {
  const _TDelegate();

  @override
  Future<T> load(Locale locale) {
    return SynchronousFuture<T>(lookupT(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'ko'].contains(locale.languageCode);

  @override
  bool shouldReload(_TDelegate old) => false;
}

T lookupT(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return TAr();
    case 'en':
      return TEn();
    case 'ko':
      return TKo();
  }

  throw FlutterError(
    'T.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
