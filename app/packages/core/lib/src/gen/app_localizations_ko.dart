// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class TKo extends T {
  TKo([String locale = 'ko']) : super(locale);

  @override
  String get cAdapterKeysLink => '키는 어디서 받나요?';

  @override
  String get cAdapterSignupLink => '계정 만들기';

  @override
  String get cAdapterRecommended => '추천';

  @override
  String get cAdapterNotSet => '입력 안 됨';

  @override
  String get cAdapterWebhook => '웹훅 주소 (이 서비스의 관리 화면에 붙여넣기)';

  @override
  String get cAdapterOtherServices => '다른 서비스';

  @override
  String get addressSearchHint => '도로명, 건물명, 지번으로 검색';

  @override
  String get addressSearchButton => '검색';

  @override
  String get addressSearchOffHint => '주소 검색은 아직 준비 중이에요. 주소를 직접 입력해 주세요.';

  @override
  String get addressSearchFailedHint => '주소 검색을 지금 쓸 수 없어요. 주소를 직접 입력해 주세요.';

  @override
  String get addressSearchMinChars => '두 글자 이상 입력해 주세요';

  @override
  String get addressNoResults => '검색 결과가 없어요. 다른 단어로 검색해 보세요.';

  @override
  String get cardRegisterTitle => '카드 등록';

  @override
  String get cIntJuso => '주소 검색 (도로명주소)';

  @override
  String get aiLabel => 'AI 상담원';

  @override
  String get aiBadge => 'AI';

  @override
  String get aiCardHint => '고객 채팅에 자동으로 답변해요. 메시지마다 API 요금이 발생해요.';

  @override
  String get aiModeOffline => '상담원이 없을 때만 답변';

  @override
  String get aiModeAlways => '항상 AI가 먼저 답변';

  @override
  String get aiPause => 'AI 일시중지';

  @override
  String get aiResume => 'AI 재개';

  @override
  String get aiPausedNote => 'AI가 이 대화에 답변하지 않아요';

  @override
  String aiUsageMonth(String count) {
    return '이번 달 AI 호출 $count회';
  }

  @override
  String get aiNotConfigured => 'AI 상담원이 꺼져 있어요';

  @override
  String get aiCapThreadLabel => '대화당 시간당 답변 한도';

  @override
  String get aiCapMemberLabel => '고객 한 명당 하루 답변 한도';

  @override
  String get aiCapDailyLabel => '하루 전체 답변 한도';

  @override
  String get aiCapHint => '숫자만 입력해요. 비워두면 기본값을 써요.';

  @override
  String get aiOutageBanner => 'AI 답변 연결에 문제가 있어요. 상담원이 직접 응대해 주세요.';

  @override
  String get cAppLinkTitle => '앱 링크';

  @override
  String get cAppLinkHint =>
      '네이버 로그인 후 앱으로 돌아오게 하는 연결 정보예요. 저장하면 바로 적용돼요. 잘 모르면 개발자에게 맡기세요.';

  @override
  String get cAppLinkAndroidLabel => '안드로이드 서명 지문 (SHA-256)';

  @override
  String get cAppLinkAndroidHint => '한 줄에 하나씩, 콜론(:)으로 나눈 32쌍의 값이에요. 최대 8개.';

  @override
  String get cAppLinkTeamLabel => '애플 팀 ID (10자리)';

  @override
  String get cAppLinkSourceDb => '콘솔에서 저장한 값을 쓰고 있어요';

  @override
  String get cAppLinkSourceEnv => '서버 설정 값을 쓰고 있어요';

  @override
  String get cAppLinkAndroidOn => '안드로이드 앱 링크: 켜짐';

  @override
  String get cAppLinkAndroidOff => '안드로이드 앱 링크: 꺼짐';

  @override
  String get cAppLinkIosOn => '아이폰 앱 링크: 켜짐';

  @override
  String get cAppLinkIosOff => '아이폰 앱 링크: 꺼짐';

  @override
  String get cAppLinkNone => '값이 없으면 두 연결이 꺼져요. 네이버 로그인 후 앱으로 돌아오지 않을 수 있어요.';

  @override
  String get cAppLinkChecked => '확인했어요. 아직 저장하지 않았어요.';

  @override
  String get cAppLinkCheck => '확인';

  @override
  String get cAudit => '활동 기록';

  @override
  String get audIntro => '누가 언제 무엇을 했는지 최신순으로 보여요. 기록은 지울 수 없어요.';

  @override
  String get audPeriodToday => '오늘';

  @override
  String get audPeriod7 => '최근 7일';

  @override
  String get audPeriod30 => '최근 30일';

  @override
  String get audPeriodAll => '전체 기간';

  @override
  String get audFilterWho => '누가';

  @override
  String get audFilterWhat => '무엇을';

  @override
  String get audWhoAll => '모두';

  @override
  String get audWhatAll => '모든 작업';

  @override
  String get audRoleStaff => '직원';

  @override
  String get audRoleCustomer => '고객';

  @override
  String get audRolePro => '파트너';

  @override
  String get audRoleSystem => '자동 처리';

  @override
  String get audCatCase => '사건·환불';

  @override
  String get audCatBooking => '예약';

  @override
  String get audCatCustomer => '고객 정보';

  @override
  String get audCatStaff => '직원 관리';

  @override
  String get audCatSettlement => '정산';

  @override
  String get audCatPoints => '포인트';

  @override
  String get audCatService => '서비스·가격';

  @override
  String get audActCaseRefund => '사건 환불';

  @override
  String get audActCaseUpdate => '사건 처리 변경';

  @override
  String get audActPointsAdjust => '포인트 조정';

  @override
  String get audActPiiView => '고객 연락처 조회';

  @override
  String get audActPiiList => '고객 검색';

  @override
  String get audActStaffCreate => '직원 추가';

  @override
  String get audActStaffActive => '직원 사용 여부 변경';

  @override
  String get audActSettlementHold => '정산 보류 변경';

  @override
  String get audActServiceUpdate => '서비스 수정';

  @override
  String get audUnknownActor => '알 수 없음';

  @override
  String get audOtherAction => '기타 작업';

  @override
  String get audTarget => '대상';

  @override
  String get audDetailTitle => '상세 내용';

  @override
  String get audActionCode => '작업 코드';

  @override
  String get audNoDetail => '기록된 내용이 없어요';

  @override
  String get audEmpty => '조건에 맞는 기록이 없어요';

  @override
  String get audLoadMore => '더 보기';

  @override
  String get audClose => '닫기';

  @override
  String get audRange => '기간 선택';

  @override
  String get apSocialOr => '또는';

  @override
  String get apSocialSignIn => '간편 로그인';

  @override
  String get apLoginKakao => '카카오로 계속하기';

  @override
  String get apLoginNaver => '네이버로 계속하기';

  @override
  String get apLoginGoogle => 'Google로 계속하기';

  @override
  String get apLoginApple => 'Apple로 계속하기';

  @override
  String get apDevSocialNote => '개발 모드예요. 실제 소셜 계정이 아니라 테스트 계정으로 로그인해요.';

  @override
  String get apSocialFailed => '간편 로그인에 실패했어요. 다시 시도해 주세요.';

  @override
  String get apProviderNotConfigured => '이 로그인 수단은 아직 준비 중이에요';

  @override
  String get apPhoneTaken => '이미 다른 계정에 등록된 번호예요';

  @override
  String get apPhoneAttachTitle => '휴대폰 번호를 인증해 주세요';

  @override
  String get apPhoneAttachBody => '예약과 기사 연락에 쓰는 번호예요. 한 번만 인증하면 돼요.';

  @override
  String get apPayAllTitle => '결제수단 선택';

  @override
  String get apPaySavedTitle => '저장한 결제수단';

  @override
  String get apPayMoreTitle => '모든 결제수단';

  @override
  String get apPayBillingHint => '한 번 등록하면 다음부터 한 번에 결제해요';

  @override
  String get apPayCheckoutHint => '결제창에서 마무리해요';

  @override
  String get apPayRegistering => '등록하는 중이에요';

  @override
  String get apPayManageHint => '등록한 결제수단으로 한 번에 결제해요. 간편결제는 여기서 추가할 수 있어요.';

  @override
  String get apMethodCard => '신용·체크카드';

  @override
  String get apMethodKakao => '카카오페이';

  @override
  String get apMethodNaver => '네이버페이';

  @override
  String get apMethodToss => '토스페이';

  @override
  String get apMethodPayco => '페이코';

  @override
  String get apMethodSamsung => '삼성페이';

  @override
  String get apMethodApple => '애플페이';

  @override
  String get apMethodTransfer => '계좌이체';

  @override
  String get apMethodVirtual => '가상계좌';

  @override
  String get apMethodPhone => '휴대폰 결제';

  @override
  String get apMethodUnknown => '기타 결제';

  @override
  String get apVaTitle => '입금 계좌가 준비됐어요';

  @override
  String get apVaWaiting => '입금 대기 중';

  @override
  String get apVaBody => '기한 안에 입금하면 예약이 확정돼요. 입금은 자동으로 확인돼요.';

  @override
  String get apVaBank => '은행';

  @override
  String get apVaAccount => '계좌번호';

  @override
  String get apVaHolder => '예금주';

  @override
  String get apVaAmount => '입금 금액';

  @override
  String apVaDue(String due) {
    return '$due까지 입금해 주세요';
  }

  @override
  String get apVaCopy => '복사';

  @override
  String get apVaCopied => '계좌번호를 복사했어요';

  @override
  String get apVaBannerTitle => '입금 대기 중인 예약이 있어요';

  @override
  String apVaBannerBody(String amount, String due) {
    return '$amount · $due까지';
  }

  @override
  String get apVaBannerAction => '계좌 보기';

  @override
  String get apPgTitle => '결제창';

  @override
  String get apPgDevNote => '개발 환경 전용 결제 시뮬레이션이에요. 실제 결제는 일어나지 않아요.';

  @override
  String apPgPay(String amount) {
    return '$amount 결제하기';
  }

  @override
  String get apPgIssue => '계좌 발급받기';

  @override
  String get apPgCancel => '결제 취소';

  @override
  String get apErrSlotFullRefunded => '방금 그 시간이 마감돼서 결제가 자동 취소됐어요';

  @override
  String get apErrCheckoutExpired => '결제 시간이 지났어요. 다시 시도해 주세요.';

  @override
  String get apIdentityTitle => '본인인증 (PASS)';

  @override
  String get apIdentityBody => '휴대폰 명의로 본인을 확인해요. 안전한 거래와 정산에 쓰여요.';

  @override
  String get apIdentityAction => '본인인증하기';

  @override
  String get apIdentityDone => '본인인증이 완료됐어요';

  @override
  String get apIdentityVerified => '인증 완료';

  @override
  String get apIdentityUnverified => '아직 인증하지 않았어요';

  @override
  String get apIdentityDevTitle => '테스트 본인인증';

  @override
  String get apIdentityDevBody => '개발 환경에서는 실제 인증 없이 통과해요.';

  @override
  String get apIdentityDevPass => '통과 처리';

  @override
  String get apPayManageTitle => '간편결제 등록';

  @override
  String get bankKdb => '산업은행';

  @override
  String get bankIbk => '기업은행';

  @override
  String get bankKookmin => '국민은행';

  @override
  String get bankSuhyup => '수협은행';

  @override
  String get bankSuhyupFederation => '수협중앙회';

  @override
  String get bankNonghyup => '농협은행';

  @override
  String get bankLocalNonghyup => '지역농축협';

  @override
  String get bankWoori => '우리은행';

  @override
  String get bankStandardChartered => 'SC제일은행';

  @override
  String get bankCiti => '한국씨티은행';

  @override
  String get bankDaegu => '대구은행(iM뱅크)';

  @override
  String get bankBusan => '부산은행';

  @override
  String get bankKwangju => '광주은행';

  @override
  String get bankJeju => '제주은행';

  @override
  String get bankJeonbuk => '전북은행';

  @override
  String get bankKyongnam => '경남은행';

  @override
  String get bankKfcc => '새마을금고';

  @override
  String get bankShinhyup => '신협';

  @override
  String get bankSavingsBank => '저축은행';

  @override
  String get bankNfcf => '산림조합';

  @override
  String get bankPost => '우체국';

  @override
  String get bankHana => '하나은행';

  @override
  String get bankShinhan => '신한은행';

  @override
  String get bankKBank => '케이뱅크';

  @override
  String get bankKakao => '카카오뱅크';

  @override
  String get bankToss => '토스뱅크';

  @override
  String get bizInfoTitle => '사업자 정보';

  @override
  String get bizInfoVerify => '사업자정보확인';

  @override
  String get cSetupHostingProvider => '호스팅 서비스 제공자';

  @override
  String cancelRefundCta(String amount) {
    return '취소하고 $amount 환불받기';
  }

  @override
  String get cancelNoRefund => '환불되는 금액이 없어요';

  @override
  String cancelTierLine(String days, String percent) {
    return '방문 $days일 전 취소 · 취소 수수료 $percent%';
  }

  @override
  String cancelFeeLine(String fee) {
    return '취소 수수료 $fee';
  }

  @override
  String cancelRefundLine(String refund) {
    return '환불 금액 $refund';
  }

  @override
  String get cancelMethodLine => '결제하신 수단으로 돌려드려요';

  @override
  String get cancelPolicyLink => '취소·환불 기준 보기';

  @override
  String get cancelPolicyTitle => '취소·환불 기준';

  @override
  String get cancelReasonTitle => '취소 이유 (선택)';

  @override
  String get cancelReasonSchedule => '일정이 맞지 않아요';

  @override
  String get cancelReasonProvider => '다른 곳으로 정했어요';

  @override
  String get cancelReasonPrice => '가격이 부담돼요';

  @override
  String get cancelReasonOther => '기타';

  @override
  String get bookingsEmptyDay => '이 날은 예약이 없어요';

  @override
  String get cntTitle => '수량 선택 가격';

  @override
  String get cntHelp =>
      '고객이 항목마다 수량을 골라요. 두 개 이상 고르면 할인이 적용돼요. 가격은 예시이니 자유롭게 바꿀 수 있어요';

  @override
  String get cntAddOption => '항목 추가';

  @override
  String get cntOptionName => '항목 이름';

  @override
  String get cntMaxEach => '항목당 최대 수량 (비우면 제한 없음)';

  @override
  String get cntDiscount => '두 개 이상 할인 (%)';

  @override
  String get cntPreview => '미리보기 (수량을 골라 보세요)';

  @override
  String cntPreviewTotal(String price, String time) {
    return '합계 $price · 약 $time';
  }

  @override
  String cntPreviewDiscount(String amount) {
    return '할인 −$amount';
  }

  @override
  String get cntMoveUp => '위로 옮기기';

  @override
  String get cntMoveDown => '아래로 옮기기';

  @override
  String get cntRemove => '항목 삭제';

  @override
  String get cntLess => '하나 줄이기';

  @override
  String get cntMore => '하나 더하기';

  @override
  String get cntNeedOption => '항목을 하나 이상 넣어 주세요';

  @override
  String get cntNeedName => '모든 항목에 이름을 적어 주세요';

  @override
  String get cntNeedPrice => '모든 항목의 가격과 시간을 0보다 크게 적어 주세요';

  @override
  String get cntMaxEachInvalid => '최대 수량은 1~20 사이로 적어 주세요';

  @override
  String get cntDiscountInvalid => '할인은 0~50% 사이로 적어 주세요';

  @override
  String get cgTabPeak => '피크 요금';

  @override
  String get cgTabQuality => '품질 기준';

  @override
  String get cgTabDemo => '샘플 데이터';

  @override
  String get cgNewService => '새 상품';

  @override
  String get cgNewServiceTitle => '새 상품 만들기';

  @override
  String get cgServiceCode => '상품 코드 (영문 소문자)';

  @override
  String get cgServiceCodeHint => '영문 소문자, 숫자, _ 만 쓸 수 있어요. 만든 뒤에는 바꿀 수 없어요';

  @override
  String get cgServiceName => '화면에 보이는 이름';

  @override
  String get cgPriceFixed => '정해진 가격';

  @override
  String get cgPriceQuote => '방문 후 견적';

  @override
  String get cgServiceCreated => '상품을 만들었어요';

  @override
  String get cgArchiveHint => '끄면 보관돼요. 고객 화면에서 사라져요';

  @override
  String get cgArchived => '보관됨';

  @override
  String get cgCodeTaken => '같은 코드의 상품이 이미 있어요';

  @override
  String get cgServiceInvalid => '상품 코드나 가격을 다시 확인해 주세요';

  @override
  String get cgCodeInvalid => '숫자를 다시 확인해 주세요';

  @override
  String get cgPeakWeekend => '주말 할증 (%)';

  @override
  String get cgPeakHoliday => '공휴일 할증 (%)';

  @override
  String get cgPeakLunar => '명절 할증 (%)';

  @override
  String get cgPeakEvening => '저녁 할증 (%)';

  @override
  String get cgPeakEveningFrom => '저녁 시작 시각 (0~23시)';

  @override
  String get cgPeakEveningTo => '저녁 끝 시각 (1~24시)';

  @override
  String get cgPeakMax => '할증 합계 상한 (%)';

  @override
  String get cgPeakHint => '새 견적과 새 예약부터 적용돼요';

  @override
  String get cgQualityWarning => '주의 기준 (이 점수보다 낮으면 경고)';

  @override
  String get cgQualityPause => '자동 중지 기준 (이 점수보다 낮으면 파트너 일시 중지)';

  @override
  String get cgQualityHint => '바꾸면 다음 점수 계산부터 적용돼요';

  @override
  String get cgSubEdit => '일정 수정';

  @override
  String get cgSubCadence => '주기';

  @override
  String get cgSubWeekday => '요일';

  @override
  String get cgSubStartHour => '시작 시각';

  @override
  String get cgSubEditHint => '내일 방문은 그대로 두고, 그 뒤 예정된 방문을 새 일정으로 다시 잡아요';

  @override
  String get cgWeekdayMon => '월';

  @override
  String get cgWeekdayTue => '화';

  @override
  String get cgWeekdayWed => '수';

  @override
  String get cgWeekdayThu => '목';

  @override
  String get cgWeekdayFri => '금';

  @override
  String get cgWeekdaySat => '토';

  @override
  String get cgWeekdaySun => '일';

  @override
  String get cgDemoTitle => '데모용 샘플 데이터';

  @override
  String get cgDemoBody =>
      '시연이나 교육용으로 가짜 고객, 파트너, 예약을 넣어요. 실제 예약이 있으면 넣을 수 없어요.';

  @override
  String get cgDemoLoad => '샘플 데이터 넣기';

  @override
  String get cgDemoClear => '샘플 데이터 지우기';

  @override
  String get cgDemoClearBody =>
      '샘플 데이터만 지워요. 실제 기록은 그대로 남아요. 인증 앱에 보이는 6자리 코드를 입력하세요.';

  @override
  String get cgDemoOwnerCode => '인증 앱 6자리 코드';

  @override
  String get cgDemoLoaded => '샘플 데이터를 넣었어요';

  @override
  String get cgDemoCleared => '샘플 데이터를 지웠어요';

  @override
  String get cgDemoRealData => '실제 예약이 있어서 샘플 데이터를 넣을 수 없어요';

  @override
  String get cgDemoAlready => '샘플 데이터가 이미 들어 있어요';

  @override
  String get cgCodeWrong => '코드가 맞지 않아요. 새 코드를 입력하세요';

  @override
  String get cgTabGroups => '상품 묶음';

  @override
  String get cgGroupsHelp => '앱 첫 화면의 큰 메뉴 4개예요. 제목, 순서, 들어가는 상품을 여기서 바꿀 수 있어요';

  @override
  String get cgGroupTitleKo => '제목 (한국어)';

  @override
  String get cgGroupTitleEn => '제목 (영어)';

  @override
  String get cgGroupOrder => '순서 (작은 숫자가 먼저)';

  @override
  String get cgGroupIcon => '그림';

  @override
  String get cgGroupChooser => '눌렀을 때';

  @override
  String get cgChooserMove => '이사 질문 먼저';

  @override
  String get cgChooserList => '상품 고르기';

  @override
  String get cgChooserDirect => '상품 바로 열기';

  @override
  String get cgChooserMoveHelp => '새 집인지 오래된 집인지 묻고, 집 크기를 물어요';

  @override
  String get cgChooserListHelp => '들어가 있는 상품 목록을 보여줘요';

  @override
  String get cgChooserDirectHelp => '상품이 하나뿐일 때 바로 그 상품 화면으로 가요';

  @override
  String get cgGroupMembers => '들어가는 상품 (누른 순서대로 보여요)';

  @override
  String get cgGroupMembersHelp => '다른 묶음에 있는 상품은 먼저 그 묶음에서 빼야 해요';

  @override
  String cgMemberOtherGroup(String group) {
    return '다른 묶음: $group';
  }

  @override
  String get cgMoveNewService => '새 집(신축)일 때 상품';

  @override
  String get cgMoveOldService => '오래된 집(구축)일 때 상품';

  @override
  String get cgMoveHomeTypes => '집 크기 선택지';

  @override
  String get cgHomeOneTwo => '원룸·투룸';

  @override
  String get cgHomeApartment => '아파트';

  @override
  String get cgHomeVilla => '빌라·주택';

  @override
  String cgGroupRowInfo(String chooser, String count) {
    return '$chooser · 상품 $count개';
  }

  @override
  String get cgGroupHidden => '숨김';

  @override
  String get cgGroupShown => '앱에 보임';

  @override
  String get cgGroupSaved => '묶음을 저장했어요';

  @override
  String get cgGroupErrTitle => '제목은 1~40자로 적어 주세요';

  @override
  String get cgGroupErrOrder => '순서는 0~99 사이로 적어 주세요';

  @override
  String get cgGroupErrMembers => '상품을 하나 이상 골라 주세요';

  @override
  String get cgGroupErrDirect => '바로 열기는 상품을 하나만 골라 주세요';

  @override
  String get cgGroupErrMove => '새 집과 오래된 집 상품, 집 크기 선택지를 골라 주세요';

  @override
  String get cgGroupErrOtherGroup => '상품이 다른 묶음에 들어 있어요. 그 묶음에서 먼저 빼 주세요';

  @override
  String get cgGroupErrIcon => '그림을 다시 골라 주세요';

  @override
  String get cgGroupErrUnknown => '저장하지 못했어요. 다시 확인해 주세요';

  @override
  String get checkoutPriceChanged => '결제 금액이 바뀌었어요. 바뀐 금액을 확인하고 다시 결제해 주세요.';

  @override
  String get cTitle => '운영 콘솔';

  @override
  String get cEmail => '이메일';

  @override
  String get cPassword => '비밀번호';

  @override
  String get cLogin => '로그인';

  @override
  String get cLoginFailed => '이메일 또는 비밀번호가 맞지 않아요';

  @override
  String get cDashboard => '대시보드';

  @override
  String get cBookings => '예약';

  @override
  String get cQuoteDesk => '견적 데스크';

  @override
  String get cInbox => '상담함';

  @override
  String get cCatalog => '카탈로그 · 가격';

  @override
  String get cMarketing => '쿠폰 · 콘텐츠';

  @override
  String get cPartners => '파트너';

  @override
  String get cSettlements => '정산';

  @override
  String get cCustomers => '고객';

  @override
  String get cStaff => '직원';

  @override
  String get cSearchCommand => '검색 · 명령';

  @override
  String get cPaletteHint => '메뉴 이름이나 예약번호를 입력하세요';

  @override
  String get cTodayJobs => '오늘 작업';

  @override
  String get cOpenQuotes => '견적 대기';

  @override
  String get cUnassigned => '미배정';

  @override
  String get cUnreadThreads => '안 읽은 상담';

  @override
  String get cRevenue30 => '30일 결제액';

  @override
  String get cBookings30 => '30일 예약';

  @override
  String get cByService => '서비스별 예약 (30일)';

  @override
  String get cAllStatus => '전체 상태';

  @override
  String get cAllServices => '전체 서비스';

  @override
  String get cSearch => '검색 (예약번호, 전화, 이름, 주소)';

  @override
  String get cNoResults => '결과가 없어요';

  @override
  String get cNumber => '예약번호';

  @override
  String get cVisit => '방문';

  @override
  String get cService => '서비스';

  @override
  String get cStatus => '상태';

  @override
  String get cTeam => '팀';

  @override
  String get cAmount => '금액';

  @override
  String get cCustomer => '고객';

  @override
  String get cPayments => '결제';

  @override
  String get cChangeStatus => '상태 변경';

  @override
  String get cTeamName => '배정 팀 이름';

  @override
  String get cAssign => '팀 배정';

  @override
  String get cMarkDone => '완료 처리';

  @override
  String get cMarkDoneAsk => '청소를 마친 예약만 완료 처리하세요. 완료한 예약은 되돌릴 수 없어요.';

  @override
  String get cConfirm => '확정 처리';

  @override
  String get cCancelRefund => '취소 · 환불';

  @override
  String get cRefundAmount => '환불 금액 (비우면 전액)';

  @override
  String get cDone => '처리했어요';

  @override
  String get cAnswers => '고객 답변';

  @override
  String get cEstimateCalc => '자동 산정';

  @override
  String get cBase => '기본';

  @override
  String get cExtras => '추가';

  @override
  String get cSurcharge => '할증';

  @override
  String get cBeforeVat => '부가세 전';

  @override
  String get cProQuotes => '파트너 견적';

  @override
  String get cNoProQuotes => '아직 받은 견적이 없어요';

  @override
  String get cFinalPrice => '고객 최종 금액';

  @override
  String get cQuoteNote => '고객에게 보낼 메모';

  @override
  String get cSendQuote => '고객에게 견적 보내기';

  @override
  String get cQuoteSent => '견적을 보냈어요';

  @override
  String get cCustomerChats => '고객';

  @override
  String get cPartnerChats => '파트너';

  @override
  String get cSelectBooking => '예약을 선택하세요';

  @override
  String get cRefunded => '환불됨';

  @override
  String get cPartRefunded => '부분 환불';

  @override
  String get cFailed => '실패';

  @override
  String get cSelectThread => '대화를 선택하세요';

  @override
  String get cReplyHint => '답장 입력 · Ctrl+Enter 전송';

  @override
  String get cOpenBooking => '예약 열기';

  @override
  String get cShortcuts => 'J/K 이동 · Ctrl+K 명령';

  @override
  String get cPricing => '가격';

  @override
  String get cMinutes => '소요(분)';

  @override
  String get cActive => '판매 중';

  @override
  String get cSaved => '저장했어요';

  @override
  String get cSlotCapacity => '시간대별 수용량';

  @override
  String get cUnlimited => '제한 없음';

  @override
  String get cFormula => '견적 산정식';

  @override
  String get cTabCancelPolicy => '취소 정책';

  @override
  String get cPolicyDefaultBanner => '기본값이에요. 아래 내용을 확인하고 저장해 주세요.';

  @override
  String get cPolicyDaysBefore => '방문 며칠 전부터 (일)';

  @override
  String get cPolicyPercent => '수수료 % (비우면 앱 취소 불가)';

  @override
  String get cPolicyMinFee => '최소 수수료 (원)';

  @override
  String get cPolicyReschedule => '일정 변경 가능 (방문 며칠 전부터)';

  @override
  String get cPolicyHint => '고객 앱 취소 화면에 바로 반영돼요. 이용약관은 빌드 후 갱신돼요.';

  @override
  String get f_base_studio => '원룸 기본';

  @override
  String get f_base_one_and_half => '1.5룸 기본';

  @override
  String get f_base_two_rooms => '방 2개 기본';

  @override
  String get f_base_three_rooms => '방 3개 기본';

  @override
  String get f_base_four_plus => '방 4개 이상 기본';

  @override
  String get f_per_extra_bathroom => '욕실 추가당';

  @override
  String get f_per_balcony => '발코니당';

  @override
  String get f_duplex => '복층';

  @override
  String get f_no_elevator_high_floor => '엘리베이터 없음 + 3층 이상';

  @override
  String get cIssueCoupon => '쿠폰 발급';

  @override
  String get cCouponName => '쿠폰 이름';

  @override
  String get cCouponPhones => '대상 전화번호 (줄바꿈으로 구분)';

  @override
  String get cAllCustomers => '전체 고객에게';

  @override
  String cIssued(String n) {
    return '$n장 발급했어요';
  }

  @override
  String get cContent => '콘텐츠';

  @override
  String get cKind_notice => '공지';

  @override
  String get cKind_tip => '팁';

  @override
  String get cKind_faq => 'FAQ';

  @override
  String get cKind_banner => '배너';

  @override
  String get cKind_legal => '약관';

  @override
  String get cNewContent => '새 콘텐츠';

  @override
  String get cTitleField => '제목';

  @override
  String get cBodyField => '본문';

  @override
  String get cCardLabel => '배너 카드 문구';

  @override
  String get cCardValue => '배너 카드 강조 값';

  @override
  String get cSlug => '식별자 (약관: privacy / terms)';

  @override
  String get cVerify => '승인';

  @override
  String get cSuspend => '중지';

  @override
  String get cPro_pending => '승인 대기';

  @override
  String get cPro_verified => '활동 중';

  @override
  String get cPro_suspended => '중지됨';

  @override
  String get cCompleted => '완료';

  @override
  String get cCancelledN => '취소';

  @override
  String get cRating => '평점';

  @override
  String cFeeRate(String rate) {
    return '수수료율 $rate%';
  }

  @override
  String get cProsEmpty => '아직 파트너가 없어요';

  @override
  String get cProsEmptyBody => '파트너는 파트너 앱에서 가입해요. 가입하면 여기에서 확인하고 승인할 수 있어요.';

  @override
  String get cRunPayouts => '정산 지급 실행';

  @override
  String get cPayoutDate => '지급 기준일';

  @override
  String cPayoutDone(String n) {
    return '$n명에게 지급 처리했어요';
  }

  @override
  String get cHold => '보류';

  @override
  String get cRelease => '보류 해제';

  @override
  String get cNet => '지급액';

  @override
  String get cAddStaff => '직원 추가';

  @override
  String get cRoleAdmin => '관리자';

  @override
  String get cRoleConsultant => '상담원';

  @override
  String get cDeactivate => '비활성화';

  @override
  String get cActivate => '활성화';

  @override
  String get cPasswordRule => '12자 이상';

  @override
  String get cAdminOnly => '관리자만 할 수 있어요';

  @override
  String cBookingsCount(String n) {
    return '예약 $n건';
  }

  @override
  String get cJoined => '가입';

  @override
  String get cNewBooking => '새 예약이 들어왔어요';

  @override
  String get cNewMessage => '새 메시지';

  @override
  String get cConfirmAsk => '정말 진행할까요?';

  @override
  String get cServerTitle => '서버 주소 입력';

  @override
  String get cServerBody =>
      '설치할 때 안내받은 https:// 로 시작하는 서버 주소를 입력하세요. 한 번만 입력하면 돼요.';

  @override
  String get cServerSave => '저장하고 계속';

  @override
  String get cServerInvalid => '올바른 주소가 아니에요. https:// 로 시작하는 서버 주소를 입력하세요.';

  @override
  String get cServerChange => '서버 주소 변경';

  @override
  String get svc_window => '창문 청소';

  @override
  String get svc_disinfection => '방역·소독';

  @override
  String get svcDesc_window => '창문 안팎을 창 크기별 개수대로 청소해요';

  @override
  String get svcDesc_disinfection => '필요한 방역과 소독을 골라 주세요';

  @override
  String get unitTitle_window => '창문 크기와 개수를\n골라 주세요.';

  @override
  String get unitTitle_disinfection => '방역 종류를\n골라 주세요.';

  @override
  String get unit_window_small => '작은 창 (1m 미만)';

  @override
  String get unit_window_large => '큰 창 (1m 이상)';

  @override
  String get unit_pest => '해충 방역';

  @override
  String get unit_mite_bedbug => '진드기·빈대 퇴치';

  @override
  String get unit_sanitize => '살균·바이러스 소독';

  @override
  String get unit_sick_house => '새집증후군 제거';

  @override
  String get unitShort_wall => '벽걸이';

  @override
  String get unitShort_stand => '스탠드';

  @override
  String get unitShort_two_in_one => '2in1';

  @override
  String get unitShort_ceiling => '천장형';

  @override
  String get unitShort_seat_1_2 => '1~2인용';

  @override
  String get unitShort_seat_3 => '3인용';

  @override
  String get unitShort_seat_4_plus => '4인용 이상';

  @override
  String get unitShort_l_shape => 'L자';

  @override
  String get unitShort_small => '작은 창 (1m 미만)';

  @override
  String get unitShort_large => '큰 창 (1m 이상)';

  @override
  String get unitShort_pest => '해충 방역';

  @override
  String get unitShort_mite_bedbug => '진드기·빈대';

  @override
  String get unitShort_sanitize => '살균·소독';

  @override
  String get unitShort_sick_house => '새집증후군';

  @override
  String get unitHint => '필요한 만큼 +, −로 골라 주세요';

  @override
  String countsDiscount(String percent) {
    return '$percent% 할인 적용 (2개 이상 선택)';
  }

  @override
  String get countMinus => '개수 줄이기';

  @override
  String get countPlus => '개수 늘리기';

  @override
  String get countSelect => '선택';

  @override
  String get svcNotes_disinfection =>
      '가격은 약 30평 기준이에요\n더 넓은 집은 채팅에서 금액을 조정해 드려요';

  @override
  String get ok => '확인';

  @override
  String get cancel => '취소';

  @override
  String get next => '다음';

  @override
  String get close => '닫기';

  @override
  String get save => '저장';

  @override
  String get delete => '삭제';

  @override
  String get edit => '수정';

  @override
  String get change => '변경';

  @override
  String get retry => '다시 시도';

  @override
  String get yes => '예';

  @override
  String get no => '아니요';

  @override
  String get required => '필수';

  @override
  String get viewAll => '전체 보기';

  @override
  String get today => '오늘';

  @override
  String get errorGeneric => '문제가 생겼어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get errorNetwork => '인터넷 연결을 확인해 주세요';

  @override
  String get err_invalid_phone => '휴대폰 번호를 확인해 주세요';

  @override
  String get err_otp_invalid => '인증번호가 맞지 않아요';

  @override
  String get err_otp_expired => '인증번호가 만료됐어요. 다시 받아 주세요.';

  @override
  String get err_rate_limited => '요청이 너무 많아요. 잠시 후 다시 시도해 주세요.';

  @override
  String get err_studio_too_large => '원룸 청소는 10평 이하만 가능해요.';

  @override
  String get err_date_out_of_range => '내일부터 60일 이내로 골라 주세요';

  @override
  String get err_slot_full => '그 시간은 마감됐어요. 다른 시간을 골라 주세요.';

  @override
  String get err_coupon_expired => '기간이 지난 쿠폰이에요';

  @override
  String get err_coupon_used => '이미 사용한 쿠폰이에요';

  @override
  String get err_coupon_wrong_service => '이 서비스에는 쓸 수 없는 쿠폰이에요';

  @override
  String get err_payment_failed => '결제가 승인되지 않았어요. 다른 결제수단을 써 주세요.';

  @override
  String get err_payment_method_required => '결제수단을 선택해 주세요';

  @override
  String get err_cancellation_window_closed =>
      '이 시점부터는 앱에서 취소할 수 없어요. 상담팀에 문의해 주세요';

  @override
  String get err_address_required => '방문할 주소를 등록해 주세요';

  @override
  String get err_already_taken => '다른 파트너가 먼저 수락했어요';

  @override
  String get err_invalid_address => '주소 정보를 모두 입력해 주세요';

  @override
  String get tabHome => '홈';

  @override
  String get tabBookings => '내 예약';

  @override
  String get tabChat => '상담';

  @override
  String get tabMore => '더보기';

  @override
  String get introTitle => '전문가의 청소를\n가장 쉽게 예약하세요';

  @override
  String get introBody => '정찰 가격 · 검증된 청소팀 · 실시간 진행 상황';

  @override
  String get introStart => '휴대폰 번호로 시작하기';

  @override
  String get loginPhoneTitle => '휴대폰 번호를 알려주세요';

  @override
  String get loginPhoneHint => '010-0000-0000';

  @override
  String get loginSendCode => '인증번호 받기';

  @override
  String get loginCodeTitle => '인증번호 6자리를 입력해 주세요';

  @override
  String loginCodeSentTo(String phone) {
    return '$phone(으)로 보냈어요';
  }

  @override
  String get loginResend => '다시 받기';

  @override
  String get loginVerify => '확인';

  @override
  String get loginTerms => '계속하면 이용약관과 개인정보 처리방침에 동의하게 돼요';

  @override
  String get profileTitle => '이름을 알려주세요';

  @override
  String get profileNameHint => '이름';

  @override
  String get profileDone => '시작하기';

  @override
  String get welcomeToast => '가입 축하 쿠폰 2장을 드렸어요';

  @override
  String get svc_studio => '원룸 청소';

  @override
  String get svc_kitchen => '주방 청소';

  @override
  String get svc_bathroom => '화장실 청소';

  @override
  String get svc_mattress => '매트리스 청소';

  @override
  String get svc_aircon => '에어컨 청소';

  @override
  String get svc_sofa => '소파 청소';

  @override
  String get svc_move_out => '이사 청소';

  @override
  String get svc_move_in => '입주 청소';

  @override
  String get svcShort_studio => '원룸';

  @override
  String get svcShort_kitchen => '주방';

  @override
  String get svcShort_bathroom => '화장실';

  @override
  String get svcShort_mattress => '매트리스';

  @override
  String get svcShort_aircon => '에어컨';

  @override
  String get svcShort_sofa => '소파';

  @override
  String get svcShort_move_out => '이사';

  @override
  String get svcShort_move_in => '입주';

  @override
  String get svcDesc_studio => '방 1개, 화장실 1개인 10평 이하 원룸을 2시간 동안 꼼꼼하게 청소해요.';

  @override
  String get svcDesc_kitchen => '싱크대, 가스레인지, 후드 겉면, 상판을 중심으로 주방을 집중 청소해요.';

  @override
  String get svcDesc_bathroom => '선반, 수전, 세면대와 변기의 안팎을 청소하고 바닥 물기까지 정리해요.';

  @override
  String get svcDesc_mattress => '전문 장비로 먼지, 진드기, 얼룩을 흡입하고 스팀으로 살균 세척해요.';

  @override
  String get svcDesc_aircon => '분해 후 열교환기, 송풍팬, 필터를 고압 세척하고 살균으로 마무리해요.';

  @override
  String get svcDesc_sofa => '소재에 맞는 세제로 오염을 분해하고 습식 추출 방식으로 세척해요.';

  @override
  String get svcDesc_move_out => '이사 나가기 전, 짐을 뺀 집을 전문 청소팀이 장비를 가지고 방문해 청소해요.';

  @override
  String get svcDesc_move_in => '새 집에 들어가기 전, 전문 청소팀이 장비를 가지고 방문해 실내를 청소해요.';

  @override
  String get svcNotes_bathroom =>
      '배수구·변기 막힘이 있으면 서비스가 제한될 수 있어요\n특수 약품이 필요한 청소, 천장·환풍기 청소는 제공하지 않아요\n오래된 곰팡이·찌든 때는 완전히 제거되지 않을 수 있어요';

  @override
  String get svcNotes_mattress =>
      '싱글부터 킹 사이즈까지 같은 금액이에요\n세척 후 완전 건조까지 4~6시간 걸려요\n스프링 손상, 꺼짐 등 구조적인 문제는 개선되지 않아요';

  @override
  String get svcNotes_aircon =>
      '제조 10년 이상 제품은 분해 세척이 어려울 수 있어요\n실외기 청소는 포함되지 않아요\n세척 전후 정상 작동 여부를 함께 확인해요';

  @override
  String get svcNotes_sofa =>
      '가죽 소파는 클리닝과 보습 코팅으로 진행돼요\n오래된 얼룩·이염은 완전히 제거되지 않을 수 있어요\n완전 건조까지 4~6시간 걸려요';

  @override
  String get unitTitle_bathroom => '화장실 개수';

  @override
  String get unitTitle_mattress => '매트리스 개수';

  @override
  String get unitTitle_aircon => '에어컨 종류를\n선택해 주세요.';

  @override
  String get unitTitle_sofa => '소파 크기';

  @override
  String unit_count(String n) {
    return '$n개';
  }

  @override
  String get unit_wall => '벽걸이 1대';

  @override
  String get unit_stand => '스탠드 1대';

  @override
  String get unit_two_in_one => '2in1 (스탠드+벽걸이)';

  @override
  String get unit_ceiling => '천장형 1대';

  @override
  String get unit_seat_1_2 => '1~2인용';

  @override
  String get unit_seat_3 => '3인용';

  @override
  String get unit_seat_4_plus => '4인용 이상';

  @override
  String get unit_l_shape => 'L자 · 카우치';

  @override
  String durH(String h) {
    return '$h시간';
  }

  @override
  String durHM(String h, String m) {
    return '$h시간 $m분';
  }

  @override
  String durM(String m) {
    return '$m분';
  }

  @override
  String about(String value) {
    return '약 $value';
  }

  @override
  String fromPrice(String price) {
    return '$price~';
  }

  @override
  String get quoteBadge => '견적';

  @override
  String get status0 => '상담 중';

  @override
  String get status1 => '예약 확정';

  @override
  String get status2 => '팀 배정 완료';

  @override
  String get status3 => '청소 완료';

  @override
  String get statusCancelled => '취소됨';

  @override
  String homeGreeting(String name) {
    return '$name님,\n오늘은 어디를 깨끗하게 할까요?';
  }

  @override
  String get homeGreetingAnon => '오늘은 어디를\n깨끗하게 할까요?';

  @override
  String get homeUpcoming => '다가오는 예약';

  @override
  String dDay(String days) {
    return 'D-$days';
  }

  @override
  String get homeServices => '어떤 청소가 필요하세요?';

  @override
  String get homeAddAddress => '주소를 등록하면 가능한 서비스와 가격을 바로 보여드려요';

  @override
  String get homeAddAddressCta => '주소 등록';

  @override
  String homeRebook(String service) {
    return '$service 다시 예약하기';
  }

  @override
  String get homeRebookBody => '지난번과 같은 조건으로 빠르게 예약해요';

  @override
  String get homeNotices => '새 소식';

  @override
  String get trustVat => '부가세 포함\n표시된 가격 그대로';

  @override
  String get trustCancel => '방문 2일 전까지\n무료 취소';

  @override
  String get trustCard => '카드 정보는\n결제사에만 보관';

  @override
  String stepOf(String current, String total) {
    return '$current / $total';
  }

  @override
  String get chooseDate => '날짜 고르기';

  @override
  String get notIncluded => '꼭 확인해 주세요';

  @override
  String studioBlockedTitle(String size) {
    return '$size평은 원룸 청소 대상이 아니에요';
  }

  @override
  String get studioBlockedBody => '상담팀이 집에 맞는 서비스를 추천해 드릴게요.';

  @override
  String get consultCta => '상담으로 문의하기';

  @override
  String get addressTitle => '어디로 방문할까요?';

  @override
  String get addressAdd => '주소 추가';

  @override
  String get addressLabel => '이름';

  @override
  String get addressLabelHint => '예: 우리집';

  @override
  String get addressDistrict => '구';

  @override
  String get addressRoad => '도로명 주소';

  @override
  String get addressDetail => '상세주소';

  @override
  String get addressSize => '집 크기 (평)';

  @override
  String get addressSizeHelp => '전용면적 기준 · 1평 ≈ 3.3㎡';

  @override
  String get addressHome => '집';

  @override
  String get addressOffice => '사무실';

  @override
  String get addressEmpty => '저장된 주소가 없어요';

  @override
  String get addressSaved => '주소를 저장했어요';

  @override
  String pyeong(String n) {
    return '$n평';
  }

  @override
  String get scheduleTitle => '언제 방문할까요?';

  @override
  String get scheduleArrival => '도착 시간';

  @override
  String get scheduleFull => '마감';

  @override
  String scheduleWindow(String start, String end) {
    return '$start–$end 도착';
  }

  @override
  String scheduleEnds(String duration, String time) {
    return '$duration 소요 · $time쯤 끝나요';
  }

  @override
  String get scheduleRange => '내일부터 60일 이내로 예약할 수 있어요';

  @override
  String get morning => '오전';

  @override
  String get afternoon => '오후';

  @override
  String get scheduleQuoteNote => '정확한 도착 시간은 상담에서 안내해 드려요';

  @override
  String get goToPayment => '결제하러 가기';

  @override
  String get prepTitle => '방문 전에 준비해 주세요';

  @override
  String get prepBody => '준비하지 않으면 일부 서비스가 제한될 수 있어요.';

  @override
  String get prepAsk => '준비가 어렵다면 상담으로 미리 알려 주세요';

  @override
  String get tool_vacuum => '청소기';

  @override
  String get tool_trash => '쓰레기봉투';

  @override
  String get tool_mop => '막대걸레';

  @override
  String get tool_cloth => '손걸레';

  @override
  String get tool_gloves => '고무장갑';

  @override
  String get tool_sponge => '수세미';

  @override
  String get tool_spray => '다목적세제';

  @override
  String get checkoutTitle => '결제';

  @override
  String get coupon => '쿠폰';

  @override
  String get couponNone => '사용 안 함';

  @override
  String couponAvailable(String count) {
    return '사용 가능 $count장';
  }

  @override
  String get paymentMethod => '결제수단';

  @override
  String get addPaymentMethod => '결제수단 등록';

  @override
  String get methodCard => '신용·체크카드';

  @override
  String get methodKakao => '카카오페이';

  @override
  String get methodNaver => '네이버페이';

  @override
  String get methodToss => '토스페이';

  @override
  String get methodRegistered => '등록됨';

  @override
  String get methodAdded => '결제수단을 등록했어요';

  @override
  String get listPrice => '서비스 금액';

  @override
  String get discount => '쿠폰 할인';

  @override
  String get total => '결제 금액';

  @override
  String get vatIncluded => '부가세 포함';

  @override
  String payAmount(String amount) {
    return '$amount 결제하기';
  }

  @override
  String get needMethod => '결제수단을 등록해 주세요';

  @override
  String get dfCancelNote =>
      '방문 2일 전까지 무료로 취소할 수 있어요. 결제시 이용약관 및 취소 규정에 동의한 것으로 간주합니다.';

  @override
  String get doneTitle => '예약이 완료됐어요';

  @override
  String get doneConfirmedTitle => '예약이 확정됐어요';

  @override
  String get doneBody => '매니저님이 배정되면 알림으로 알려드릴게요.';

  @override
  String get doneQuoteTitle => '상담 요청이 접수됐어요';

  @override
  String get doneQuoteBody => '상담팀이 확인 후 최종 견적을 보내드려요. 견적은 상담 탭에서 확인할 수 있어요.';

  @override
  String get goHome => '홈으로';

  @override
  String get viewBooking => '예약 보기';

  @override
  String get bookingsTitle => '예약';

  @override
  String get bookingsUpcoming => '다가오는 예약';

  @override
  String get bookingsPast => '지난 예약';

  @override
  String get bookingsEmpty => '아직 예약이 없어요';

  @override
  String get bookingsEmptyBody => '첫 예약에 쓸 수 있는 쿠폰이 준비돼 있어요';

  @override
  String get bookNow => '청소 예약하기';

  @override
  String get detailTitle => '예약 상세';

  @override
  String get stepRequested => '상담 접수';

  @override
  String get stepConfirmed => '예약 확정';

  @override
  String get stepAssigned => '청소팀 배정';

  @override
  String get stepCompleted => '청소 완료';

  @override
  String teamVisiting(String team) {
    return '$team이(가) 방문해요';
  }

  @override
  String get photosSoon => '끝나면 전후 사진이 여기에 올라와요';

  @override
  String photoThumb(String n) {
    return '사진 $n';
  }

  @override
  String get before => '청소 전';

  @override
  String get after => '청소 후';

  @override
  String get prepCheck => '준비물 체크';

  @override
  String get prepAllSet => '모두 준비됐어요';

  @override
  String get visitAddress => '방문 주소';

  @override
  String get paid => '결제';

  @override
  String get askTeam => '상담팀에 문의하기';

  @override
  String get cancelBooking => '예약 취소';

  @override
  String get cancelTitle => '예약을 취소할까요?';

  @override
  String get cancelFree => '지금 취소하면 결제 금액 전액이 환불되고 쿠폰도 돌려드려요.';

  @override
  String get cancelKeep => '유지하기';

  @override
  String cancelFeeNow(String fee, String refund) {
    return '지금 취소하면 취소 수수료 $fee이 적용되고 $refund이 환불돼요.';
  }

  @override
  String cancelFeeAccept(String fee) {
    return '수수료 $fee 확인하고 취소';
  }

  @override
  String get cancelled => '예약이 취소됐어요';

  @override
  String get reschedule => '일정 변경';

  @override
  String get rescheduled => '일정을 변경했어요';

  @override
  String get rescheduleRequested => '일정 변경을 요청했어요. 파트너가 확인하면 알려 드릴게요.';

  @override
  String get reschedulePending => '일정 변경 확인 중';

  @override
  String reschedulePendingTo(String when) {
    return '$when(으)로 변경을 요청했어요. 파트너가 확인하면 바뀌어요.';
  }

  @override
  String get visitNotes => '방문 요청사항';

  @override
  String get notesEntry => '출입 방법 (공동현관 비밀번호 등)';

  @override
  String get notesParking => '주차';

  @override
  String get notesOther => '기타';

  @override
  String get notesSaved => '요청사항을 저장했어요';

  @override
  String depositDue(String amount) {
    return '예약금 $amount을(를) 결제하면 예약이 확정돼요';
  }

  @override
  String get payDeposit => '예약금 결제하기';

  @override
  String get waitingQuote => '상담팀이 견적을 준비하고 있어요';

  @override
  String get estimate => '예상 금액';

  @override
  String get finalPrice => '최종 견적';

  @override
  String get deposit => '예약금';

  @override
  String get balance => '잔금';

  @override
  String balanceDue(String amount) {
    return '잔금 $amount을(를) 결제해 주세요';
  }

  @override
  String get payBalance => '잔금 결제하기';

  @override
  String get reviewTitle => '청소는 어떠셨나요?';

  @override
  String get reviewHint => '좋았던 점이나 아쉬운 점을 알려 주세요';

  @override
  String ratingStars(String n) {
    return '$n점';
  }

  @override
  String get reviewSubmit => '후기 남기기';

  @override
  String get reviewThanks => '소중한 후기 고마워요';

  @override
  String get bookAgain => '같은 조건으로 다시 예약';

  @override
  String get chatTitle => '상담';

  @override
  String get chatTeam => '상담팀';

  @override
  String get chatHours => '평일 09:00~18:00';

  @override
  String get chatEmpty => '궁금한 점이 있으면 언제든 물어보세요';

  @override
  String get chatAiNotice => 'AI 상담이 답변하면 입력한 대화 내용이 미국의 Anthropic, PBC로 전송돼요.';

  @override
  String get chatNew => '새 상담';

  @override
  String get chatTopicTitle => '무엇이 궁금하세요?';

  @override
  String get topicOther => '기타 문의';

  @override
  String get chatHint => '메시지를 입력하세요';

  @override
  String get chatSend => '보내기';

  @override
  String get chatPhoto => '사진 보내기';

  @override
  String get chatTyping => '상담팀이 입력 중';

  @override
  String get quick_confirm => '예약 확정할게요';

  @override
  String get quick_price => '가격이 궁금해요';

  @override
  String get quick_date => '날짜를 바꾸고 싶어요';

  @override
  String get quick_parking => '주차가 가능한가요?';

  @override
  String get quick_hello => '안녕하세요';

  @override
  String get quick_duration => '얼마나 걸리나요?';

  @override
  String get quoteArrived => '최종 견적이 도착했어요';

  @override
  String get quoteDepositNow => '지금 예약금 10%';

  @override
  String get quoteBalanceLater => '청소 후 잔금';

  @override
  String get quotePay => '예약금 결제하고 확정하기';

  @override
  String get quotePaid => '결제 완료';

  @override
  String get requestCard => '견적 요청';

  @override
  String get sys_consultation_received => '상담이 접수됐어요';

  @override
  String sys_deposit_paid(String amount) {
    return '예약금 $amount이 결제됐어요. 예약이 확정됐어요.';
  }

  @override
  String get sys_booking_cancelled => '예약이 취소됐어요';

  @override
  String sys_status_changed(String status) {
    return '예약 상태가 \'$status\'(으)로 바뀌었어요';
  }

  @override
  String get sys_job_completed => '청소가 끝났어요. 전후 사진을 확인해 보세요.';

  @override
  String sys_rescheduled(String date) {
    return '일정이 $date(으)로 변경됐어요';
  }

  @override
  String get sys_reschedule_declined => '파트너가 변경된 일정에 방문이 어려워요. 상담팀이 다시 조율할게요.';

  @override
  String get moreTitle => '더보기';

  @override
  String get moreScope => '서비스 범위';

  @override
  String get morePayments => '결제수단 관리';

  @override
  String get moreCoupons => '쿠폰';

  @override
  String get morePoints => '포인트';

  @override
  String get moreAccount => '계정정보';

  @override
  String get moreAddresses => '주소 관리';

  @override
  String get moreNotices => '공지사항';

  @override
  String get moreTips => '청소 팁';

  @override
  String get moreFaq => '자주 묻는 질문';

  @override
  String get morePartner => '제휴 문의';

  @override
  String get brandTagline => '집안일, 다 해드려요';

  @override
  String get moreLanguage => '언어';

  @override
  String get langSystem => '기기 설정 따르기';

  @override
  String moreVersion(String v) {
    return '버전 $v';
  }

  @override
  String get morePrivacy => '개인정보 처리방침';

  @override
  String get moreTerms => '이용약관';

  @override
  String get moreLicenses => '오픈소스 라이선스';

  @override
  String get logout => '로그아웃';

  @override
  String get deleteAccount => '회원 탈퇴';

  @override
  String get deleteAccountBody => '개인정보가 삭제되고 되돌릴 수 없어요. 진행 중인 예약은 먼저 취소해 주세요.';

  @override
  String get couponsEmpty => '보유한 쿠폰이 없어요';

  @override
  String couponUntil(String date) {
    return '$date까지';
  }

  @override
  String get couponUsed => '사용 완료';

  @override
  String get couponExpired => '기간 만료';

  @override
  String get couponAnyService => '모든 서비스';

  @override
  String get coupon_welcome_studio => '가입 축하 원룸 쿠폰';

  @override
  String get coupon_welcome_any => '가입 축하 쿠폰';

  @override
  String get pointsBalance => '보유 포인트';

  @override
  String get pointsEmpty => '포인트 내역이 없어요';

  @override
  String get accountName => '이름';

  @override
  String get accountPhone => '휴대폰 번호';

  @override
  String get accountEmail => '이메일';

  @override
  String get accountLogin => '로그인 방식';

  @override
  String get accountLoginPhone => '휴대폰 인증';

  @override
  String get methodsEmpty => '등록된 결제수단이 없어요';

  @override
  String get noContent => '아직 등록된 내용이 없어요';

  @override
  String get quoteTypeTitle => '어떤 청소가 필요하세요?';

  @override
  String get type_standard => '퇴거 청소';

  @override
  String get type_same_day_move => '이사 당일 청소';

  @override
  String get type_some_luggage_left => '짐 일부 남음';

  @override
  String get type_normal_move_in => '일반 입주';

  @override
  String get type_after_interior => '인테리어 후';

  @override
  String get type_lived_in_deep_clean => '거주 중 대청소';

  @override
  String get luggageTitle => '짐은 어떤 상태인가요?';

  @override
  String get luggage_empty => '짐 없음';

  @override
  String get luggage_partly_unpacked => '일부 정리 중';

  @override
  String get luggage_fully_lived_in => '생활 중';

  @override
  String get luggage_unknown => '잘 모르겠어요';

  @override
  String get quoteBasicTitle => '집 구조를 알려주세요';

  @override
  String get buildingType => '건물 유형';

  @override
  String get building_apartment => '아파트';

  @override
  String get building_villa => '빌라';

  @override
  String get building_officetel => '오피스텔';

  @override
  String get building_house => '단독주택';

  @override
  String get building_other => '기타';

  @override
  String get layoutTitle => '구조';

  @override
  String get layout_studio => '원룸';

  @override
  String get layout_one_and_half => '1.5룸';

  @override
  String get layout_two_rooms => '방 2개';

  @override
  String get layout_three_rooms => '방 3개';

  @override
  String get layout_four_plus => '방 4개 이상';

  @override
  String get duplexTitle => '복층인가요?';

  @override
  String get quoteSpaceTitle => '공간을 알려주세요';

  @override
  String get bathroomsLabel => '화장실';

  @override
  String get balconiesLabel => '발코니 · 다용도실';

  @override
  String get elevatorTitle => '엘리베이터가 있나요?';

  @override
  String get floor3Label => '3층 이상이에요';

  @override
  String get quoteEstimateTitle => '예상 견적이에요';

  @override
  String get quoteEstimateBody => '상담에서 사진과 상황을 확인한 뒤 최종 금액이 정해져요';

  @override
  String get quoteG1 => '최종 금액은 상담에서 확정해요';

  @override
  String get quoteG2 => '예약금 10%로 확정, 잔금은 청소 후';

  @override
  String get quoteG3 => '확정 전에는 언제든 무료 취소';

  @override
  String get quoteConfirmTitle => '요청 내용을 확인해 주세요';

  @override
  String get quoteRequest => '상담 요청하기';

  @override
  String get quoteNoPayNow => '지금은 결제하지 않아요';

  @override
  String get summaryType => '청소 종류';

  @override
  String get summaryHome => '집 정보';

  @override
  String get summaryDate => '방문 일정';

  @override
  String get cpTitle => '취소·변경 정책';

  @override
  String cpWhen(String days) {
    return '방문 $days일 이상 전';
  }

  @override
  String get cpWhenSameDay => '방문 당일';

  @override
  String get cpFree => '전액 환불';

  @override
  String cpFee(String percent, String fee, String refund) {
    return '수수료 $percent% ($fee), 환불 $refund';
  }

  @override
  String get cpClosed => '앱에서 취소 불가 (상담팀 확인)';

  @override
  String get hhTitle => '가구 정보';

  @override
  String get hhAddPet => '반려동물 추가';

  @override
  String get hhPetCount => '마리 수';

  @override
  String get hhFloorLabel => '층 (지하는 음수)';

  @override
  String get hhElevator => '엘리베이터 있음';

  @override
  String get hhNotes => '메모';

  @override
  String get hhHint => '주소에 저장되고, 예약마다 바꿀 수 있어요.';

  @override
  String get bkStepConsult => '상담요청';

  @override
  String get bkStepConfirmed => '예약확정';

  @override
  String get bkStepMatched => '매칭 완료';

  @override
  String get bkStepCompleted => '서비스 완료';

  @override
  String get bkViewWeek => '주간 보기';

  @override
  String get bkViewMonth => '월간 보기';

  @override
  String get chatHoursTitle => '상담 가능 시간';

  @override
  String get chatReplyFast => '보통 10분 안에 답변해요';

  @override
  String get quoteVisit => '방문 일정';

  @override
  String get quoteKind => '유형';

  @override
  String quotePayAmount(String amount) {
    return '예약금 결제 $amount';
  }

  @override
  String get quoteSuperseded => '새 견적으로 바뀌었어요';

  @override
  String get quick_quote => '견적이 궁금해요';

  @override
  String get cQuoteOverride => '예상 금액과 크게 다른 견적 보내기';

  @override
  String cQuoteOverrideBody(String price, String estimate, String ratio) {
    return '견적 $price · 예상 금액 $estimate · $ratio배. 그래도 보낼까요?';
  }

  @override
  String get cQuoteNeedsAdmin => '예상 금액과 차이가 커서 관리자 승인이 필요해요';

  @override
  String get quick_reschedule => '일정 변경할래요';

  @override
  String chatThreadConsult(String service) {
    return '$service 상담';
  }

  @override
  String chatThreadAsk(String service) {
    return '$service 문의';
  }

  @override
  String get chatYesterday => '어제';

  @override
  String get chatDayReceived => '상담이 접수됐어요';

  @override
  String chatRequestTitle(String service) {
    return '$service 예약 요청';
  }

  @override
  String get quoteConfirmedTitle => '확정 견적';

  @override
  String quoteDepositLine(String pct, String amount) {
    return '예약금 $pct% · $amount을 결제하면 예약이 확정돼요.';
  }

  @override
  String get quotePayDeposit => '예약금 결제하기';

  @override
  String get dfScopeDusting => '가구 위 먼지 제거';

  @override
  String get dfScopeVacuum => '청소기 및 막대걸레로 바닥 청소';

  @override
  String get dfScopeDishes => '식기 설거지 및 싱크볼 세척';

  @override
  String get dfScopeBathroom => '수전, 세면대, 변기 내/외부 청소';

  @override
  String get dfScopeTrash => '분리수거 및 쓰레기 배출';

  @override
  String get dfScopeBedding => '침구 정리정돈';

  @override
  String get dfScopeTidy => '물건 제자리 정리정돈';

  @override
  String get dfScopeStove => '가스레인지·상판 닦기';

  @override
  String get dfScopeFridge => '냉장고 외부 닦기';

  @override
  String get dfScopeTiles => '욕실 바닥·벽 타일 청소';

  @override
  String get dfScopeMold => '곰팡이·물때 제거';

  @override
  String get dfScopeHood => '후드·가스레인지 기름때 제거';

  @override
  String get dfScopeCabinets => '붙박이장·수납장 내부 청소';

  @override
  String get dfScopeWindows => '창틀·샷시 먼지 제거';

  @override
  String get dfScopeShoes => '신발장 내부 청소';

  @override
  String get dfScopeEntrance => '현관 바닥 청소';

  @override
  String get dfScopePest => '해충 방역 약제 살포';

  @override
  String get dfScopeMite => '진드기·빈대 퇴치';

  @override
  String get dfScopeSanitize => '살균·바이러스 소독';

  @override
  String get dfScopeSickHouse => '새집증후군 제거 작업';

  @override
  String get dfScopeWholeHomeGroup => '집 전체 청소';

  @override
  String get dfScopeWindowGroup => '창문 청소';

  @override
  String get dfScopeDisinfGroup => '방역·소독';

  @override
  String get dfBasicService => '기본 서비스';

  @override
  String get dfNotProvided => '제공하지 않는 서비스';

  @override
  String get dfNp1 => '세탁 및 빨래 정리';

  @override
  String get dfNp2 => '손이 닿지 않는 곳';

  @override
  String get dfNp3 => '특수 청소';

  @override
  String get dfNp4 => '청소 외의 가사 업무';

  @override
  String get dfRoom => '방';

  @override
  String get dfKitchen => '주방';

  @override
  String get dfBath => '화장실';

  @override
  String get dfEntrance => '현관';

  @override
  String get dfEntranceTrash => '현관/쓰레기';

  @override
  String get dfScopeMove => '이사/입주 청소';

  @override
  String get dfScopeBathKitchen => '화장실·주방';

  @override
  String get dfDuration => '소요 시간';

  @override
  String get dfPriceVat => '금액 (VAT 포함)';

  @override
  String get dfDetails => '자세히';

  @override
  String dfStudioNote(String max) {
    return '※ $max평을 넘는 집은 원룸 청소를 예약할 수 없어요. 상담으로 맞는 서비스를 안내해 드려요.';
  }

  @override
  String get dfBookNow => '예약하기';

  @override
  String get dfMustCheck => '꼭 확인해 주세요';

  @override
  String get dfAddressTitle => '예약할 주소를 선택해 주세요.';

  @override
  String get dfEdit => '수정';

  @override
  String dfStudioToast(String service, String max) {
    return '$service는 $max평 이하만 가능해요.';
  }

  @override
  String dfOverPyeong(String max) {
    return '$max평 이하만 예약할 수 있어요';
  }

  @override
  String get dfDateTitle => '날짜/시간을 선택해 주세요.';

  @override
  String get dfManagerIntro => '교육받은 매니저님이 방문합니다.';

  @override
  String get dfTrainingLink => '어떤 교육을 받나요?';

  @override
  String get dfServiceTime => '서비스 시간';

  @override
  String get dfChange => '변경';

  @override
  String get dfVisitDay => '방문 일';

  @override
  String get dfVisitTime => '방문 시간';

  @override
  String get dfConsultNote => '상담으로 안내해 드릴게요.';

  @override
  String get dfSelect => '선택';

  @override
  String get dfSlotClosed => '마감';

  @override
  String get dfSelectDone => '선택 완료';

  @override
  String get dfDateNote => '날짜와 시간에 따라 금액이 추가될 수 있어요.';

  @override
  String get dfAmVisit => '오전 방문';

  @override
  String get dfPmVisit => '오후 방문';

  @override
  String dfArrive(String range) {
    return '$range 도착';
  }

  @override
  String dfPrepHeader(String name) {
    return '$name님\n서비스 전 꼭 준비해 주세요!';
  }

  @override
  String get dfPrepTools => '준비할 청소도구';

  @override
  String get dfNoTools => '도구가 없으신가요?';

  @override
  String get dfNoToolsBody => '상담팀에 준비물을 물어보세요';

  @override
  String get dfPayTitle => '할인 및 결제 수단을 선택해 주세요.';

  @override
  String get dfPoints => '포인트';

  @override
  String get dfPointsFirst => '포인트 우선 사용';

  @override
  String get dfPointsOff => '미적용';

  @override
  String get dfPointsNone => '사용 가능한 포인트가 없어요';

  @override
  String get dfPayMethod => '결제수단';

  @override
  String dfBaseAmount(String duration) {
    return '기본금액 ($duration)';
  }

  @override
  String get dfCouponDiscount => '쿠폰 할인';

  @override
  String get dfDue => '결제 예정 금액';

  @override
  String get dfPgNotice => '결제는 전자결제대행사(PG)를 통해 처리돼요.';

  @override
  String get dfRefundPolicy => '취소·환불 규정';

  @override
  String get dfSummaryService => '서비스';

  @override
  String get dfSummaryWhen => '방문 일시';

  @override
  String get dfSummaryAddress => '주소';

  @override
  String get dfSummaryPaid => '결제 금액';

  @override
  String get luggage_not_unpacked => '이삿짐을 풀지 않은 상태';

  @override
  String get luggage_out_partly_unpacked => '이삿짐을 일부 푼 상태';

  @override
  String get luggage_out_fully_lived_in => '짐을 다 풀었거나 생활 중인 상태';

  @override
  String get luggage_out_unknown => '짐 상태를 잘 모르겠어요';

  @override
  String get dfReviewsTitle => '생생한 이용 후기를 확인하세요.';

  @override
  String get dfBefore => 'BEFORE';

  @override
  String get dfAfter => 'AFTER';

  @override
  String get dfBasicBody => '선택한 내용은 서비스에 필요한 필수정보예요. 서비스 가격에 영향을 줄 수 있어요.';

  @override
  String get building_commercial => '상업공간';

  @override
  String get dfBldVillaHouse => '빌라/주택';

  @override
  String get dfLayoutOneHalf => '1.5룸 (분리형 원룸 / 거실+방 1개)';

  @override
  String get dfLayoutTwo => '거실+방 2개';

  @override
  String get dfLayoutThree => '거실+방 3개';

  @override
  String get dfLayoutFour => '거실+방 4개 이상';

  @override
  String get dfDuplexTitle => '복층 유무';

  @override
  String get dfNone => '없음';

  @override
  String get dfHas => '있음';

  @override
  String get dfPleaseSelect => '선택해 주세요';

  @override
  String get dfBathCount => '화장실 개수';

  @override
  String get dfBalconyCount => '베란다/다용도실 개수';

  @override
  String dfCountN(String n) {
    return '$n개';
  }

  @override
  String get dfElevatorTitle => '엘리베이터 유무';

  @override
  String get dfFloor3 => '서비스 받을 공간이 3층 이상입니다';

  @override
  String get dfAcAddonBanner => '에어컨 청소도 함께하면 할인돼요';

  @override
  String get dfAcAddonBody => '새 집 에어컨까지 깨끗하게 맞이하세요.';

  @override
  String get dfAcAddonAdd => '추가하기';

  @override
  String dfAcAddonAdded(String count) {
    return '에어컨 $count대 추가됨';
  }

  @override
  String get dfAcAddonNote => '할인된 금액은 견적에서 확인할 수 있어요';

  @override
  String get dfAcCouponCta => '쿠폰받기';

  @override
  String dfAcCouponTitle(String amount) {
    return '에어컨 청소 $amount 할인';
  }

  @override
  String get dfAcCouponClaimed => '쿠폰이 쿠폰함에 담겼어요. 에어컨 청소를 예약할 때 쓸 수 있어요.';

  @override
  String dfEstAddons(String pct) {
    return '에어컨 청소 추가 ($pct% 할인)';
  }

  @override
  String dfCountUnits(String count) {
    return '$count대';
  }

  @override
  String get f_ac_addon_discount_bps => '에어컨 추가 할인 (bps, 1000 = 10%)';

  @override
  String get dfQuoteMethodTitle => '견적 방식을 확인하고\n예약을 진행해 주세요.';

  @override
  String dfSafeBooking(String brand) {
    return '$brand 안심예약';
  }

  @override
  String get dfRecommended => '추천!';

  @override
  String get dfEstimateVat => '예상 견적 (VAT 포함) · 상담 후 변경될 수 있어요';

  @override
  String get dfBenefit1 => '교육 인증을 받은 전문 청소팀이 진행';

  @override
  String get dfBenefit2 => '서비스 후 7일 무상 AS 제공';

  @override
  String get dfBenefit3 => '상담 채팅으로 진행 상황 실시간 확인';

  @override
  String get dfBenefit4 => '친환경 세제 사용';

  @override
  String get dfBenefit5 => '후기 작성 시 포인트 증정';

  @override
  String dfDepositNote(String pct) {
    return '※ 지금은 결제되지 않아요. 상담으로 금액을 확정한 뒤 예약금 $pct%를 결제하면 예약이 확정돼요.';
  }

  @override
  String dfReviewHeader(String date) {
    return '$date\n예약을 완료해 주세요.';
  }

  @override
  String dfVisitTimeLine(String slot) {
    return '방문 시간 : $slot';
  }

  @override
  String get dfReviewNote =>
      '※ 예약 신청 후 상담 채팅방이 열려요. 상담팀과 견적·일정을 확정한 뒤 예약금을 결제하면 예약이 확정돼요.';

  @override
  String get dfHomeInfo => '집 정보';

  @override
  String get dfName => '이름';

  @override
  String get dfBasicInfo => '기본 정보';

  @override
  String get dfCleanType => '청소 유형';

  @override
  String get dfBuilding => '건물';

  @override
  String get dfSpaceInfo => '공간 정보';

  @override
  String get dfPayInfo => '결제 정보';

  @override
  String get dfEstAmount => '예상 서비스 금액';

  @override
  String get dfDepositOnConfirm => '예약금 (확정 시 결제)';

  @override
  String get dfNotes => '유의사항';

  @override
  String get dfNote1 => '상담 중이거나 방문 2일 전까지는 무료로 취소할 수 있어요.';

  @override
  String get dfNote2 => '최종 금액은 상담 채팅에서 확정되며, 잔금은 서비스 후 결제해요.';

  @override
  String get dfNote3 =>
      '방문 당일 연락이 닿지 않아 입실하지 못하면 30분 대기 후 철수해요. 출입 방법을 미리 확인해 주세요.';

  @override
  String get dfNoteWarn => '매니저가 직거래를 요구하면 피해가 생길 수 있어요. 바로 고객센터로 알려주세요.';

  @override
  String get dfSubmitRequest => '예약 신청하기';

  @override
  String get dfRequested => '상담을 요청했습니다.';

  @override
  String get dfStatusNote => '※ 상담팀이 채팅으로 확정 견적을 보내드려요. 예약금을 결제하면 예약이 확정됩니다.';

  @override
  String dfPayInfoBody(String pct) {
    return '서비스 금액은 상담 후 변경될 수 있어요. 예약금은 확정 금액의 $pct%예요.';
  }

  @override
  String get dfQuoteMethod => '견적 방식';

  @override
  String get dfDeposit => '예약금';

  @override
  String get dfAwaitingPay => '결제 대기';

  @override
  String get dfServiceInfo => '서비스 정보';

  @override
  String get dfSpace => '공간';

  @override
  String get dfChat => '상담 채팅';

  @override
  String get dfRequestDone => '예약 신청 완료';

  @override
  String get dfRequestDoneBody => '상담 채팅방이 열렸어요.\n상담팀이 확정 견적을 보내드릴게요.';

  @override
  String get dfAcUpsell => '이사 후 에어컨도 청소할까요?';

  @override
  String get dfAcUpsellCta => '에어컨 청소 예약하기';

  @override
  String get dfViewChat => '상담 채팅 보기';

  @override
  String get dhHomeRecommended => '추천 서비스';

  @override
  String dhHomeNews(String brand) {
    return '$brand 소식';
  }

  @override
  String get dhHomeAll => '전체';

  @override
  String dhHomePick(String brand) {
    return '$brand PICK';
  }

  @override
  String get dhBadgeNew => 'N';

  @override
  String get dhBadgeHot => 'HOT';

  @override
  String get dhNoticeTag => '공지';

  @override
  String dhBannerPage(String n, String total) {
    return '$n/$total';
  }

  @override
  String get cKind_news => '소식';

  @override
  String get cLink => '링크 (coupons, service/move_in, https://…)';

  @override
  String get welcomePackTitle => '가입 웰컴쿠폰';

  @override
  String get welcomePackBody => '가입을 마친 고객에게 한 번 발급돼요. 모두 지우면 발급하지 않아요.';

  @override
  String get welcomePackAmount => '쿠폰 금액 (원)';

  @override
  String get welcomePackAdd => '쿠폰 추가';

  @override
  String get welcomePackRemove => '쿠폰 삭제';

  @override
  String moreGreeting(String brand) {
    return '오늘도 집안일은 $brand에 맡기세요.';
  }

  @override
  String moreBrandTips(String brand) {
    return '$brand 팁';
  }

  @override
  String get moreContact => '상담하기';

  @override
  String get moreVersionInfo => '버전 정보';

  @override
  String get payAvailableTitle => '사용할 수 있는 결제수단';

  @override
  String get accountLoginKakao => '카카오';

  @override
  String get accountLoginNaver => '네이버';

  @override
  String get accountLoginApple => 'Apple';

  @override
  String get accountLoginGoogle => 'Google';

  @override
  String moreNameSuffix(String name) {
    return '$name님';
  }

  @override
  String moreCouponCount(String n) {
    return '$n장';
  }

  @override
  String get couponsAvailableTitle => '사용 가능한 쿠폰';

  @override
  String get couponsUsedTitle => '사용한 쿠폰';

  @override
  String get couponsNote => '※ 예약 1건에 쿠폰 1장만 쓸 수 있어요.';

  @override
  String payCardNote(String brand) {
    return '※ 카드 번호는 $brand에 저장되지 않고 결제대행사가 안전하게 보관해요.';
  }

  @override
  String accountJoined(String date) {
    return '$date 가입';
  }

  @override
  String addressPyeongNote(String max) {
    return '평수는 꼭 입력해 주세요. 원룸 청소는 $max평 이하만 예약할 수 있어요.';
  }

  @override
  String get faqAll => '전체';

  @override
  String get faqCat_booking => '예약·변경';

  @override
  String get faqCat_payment => '결제·쿠폰';

  @override
  String get faqCat_move => '이사·입주';

  @override
  String get themeTitle => '테마';

  @override
  String get themeDark => '다크';

  @override
  String get themeLight => '라이트';

  @override
  String get themeSystem => '시스템 설정';

  @override
  String get themeTip => '테마 바꾸기';

  @override
  String get ednTitle => '업데이트 판 (Edition)';

  @override
  String ednBody(String current) {
    return '지금 판: $current. 판을 바꾸면 이 서버가 다른 릴리스의 업데이트를 받아요. 사장님 코드와 서버 승인 코드가 필요해요.';
  }

  @override
  String ednSwitch(String name) {
    return '$name(으)로 바꾸기';
  }

  @override
  String ednConfirm(String name) {
    return '먼저 백업해요. 그다음부터 서버가 $name의 릴리스를 따라가요. 데이터, 키, 도메인, 스토어 앱은 그대로예요. \'이전 버전으로 되돌리기\'는 계속 쓸 수 있어요. 몇 분 동안 서비스가 다시 시작돼요.';
  }

  @override
  String get ednRunning =>
      '판을 바꾸고 있어요: 백업, 확인, 바꾸기, 응답 확인 순서예요. 이 화면을 닫아도 서버에서 계속돼요.';

  @override
  String ednDone(String name) {
    return '$name(으)로 바꿨어요.';
  }

  @override
  String ednRolledBack(String current) {
    return '새 판이 응답하지 않아 되돌렸어요. 그대로 $current이에요.';
  }

  @override
  String ednFailed(String reason) {
    return '판을 바꾸지 못했어요: $reason';
  }

  @override
  String get ednNoSummary =>
      '서버가 보낸 요약이 판 바꾸기가 아니어서 승인 코드를 보내지 않았어요. 아래 최근 작업을 확인해 주세요.';

  @override
  String get ednCancelled =>
      '서버 승인 코드를 넣지 않아서 판을 바꾸지 않았어요. 기다리던 작업은 10분 뒤에 저절로 취소돼요.';

  @override
  String get ednToolsStale => '관리 도구는 아직 예전 것이에요. 위의 \'지금 업데이트\'를 한 번 눌러 주세요.';

  @override
  String get ednKind => '업데이트 판 바꾸기';

  @override
  String get err_price_changed => '가격이 바뀌었어요. 새 견적을 확인하고 다시 시도해 주세요.';

  @override
  String get err_checkout_closed => '이 결제는 이미 종료됐어요. 다시 시작해 주세요.';

  @override
  String get err_checkout_refunded => '이 결제는 취소되어 환불됐어요.';

  @override
  String get err_checkout_refund_pending =>
      '결제를 취소하고 환불을 진행하고 있어요. 환불이 끝나면 알려드릴게요.';

  @override
  String get err_payment_not_for_checkout => '이 결제는 지금 주문과 맞지 않아요. 다시 결제해 주세요.';

  @override
  String get err_already_paid => '이미 결제가 끝났어요.';

  @override
  String get err_quote_not_payable => '아직 결제할 수 없는 견적이에요. 상담팀에 확인해 주세요.';

  @override
  String get err_payment_method_disabled => '지금은 이 결제수단을 쓸 수 없어요.';

  @override
  String get err_payment_methods_empty =>
      '결제 수단을 하나 이상 켜 주세요. 모두 끄면 고객이 결제할 수 없어요.';

  @override
  String get err_invalid_payment_method => '선택한 결제수단을 쓸 수 없어요. 다른 방법을 골라 주세요.';

  @override
  String get err_balance_not_due => '잔금은 아직 결제할 시기가 아니에요.';

  @override
  String get err_invalid_slot => '이 서비스에서는 고를 수 없는 시간이에요.';

  @override
  String get err_booking_changed => '예약 내용이 바뀌었어요. 새로고침 후 다시 확인해 주세요.';

  @override
  String get err_booking_closed => '이 예약은 더 이상 바꿀 수 없어요.';

  @override
  String get err_reschedule_closed => '방문 날짜는 지금 변경할 수 없어요. 상담팀에 문의해 주세요.';

  @override
  String get err_reschedule_changed => '고객이 일정 변경 요청을 바꿨어요. 새 요청을 확인해 주세요.';

  @override
  String get err_reschedule_expired =>
      '요청한 날짜로는 이제 옮길 수 없어요. 거절한 뒤 고객과 다시 조율해 주세요.';

  @override
  String get err_too_many_open_requests =>
      '진행 중인 요청이 너무 많아요. 하나를 마무리한 뒤 다시 시도해 주세요.';

  @override
  String get err_already_reviewed => '이미 후기를 남긴 방문이에요.';

  @override
  String get err_identity_not_verified => '본인인증을 먼저 완료해 주세요.';

  @override
  String get err_email_taken => '이미 사용 중인 이메일이에요.';

  @override
  String get err_invalid_email => '이메일 주소를 확인해 주세요.';

  @override
  String get err_file_too_large => '파일이 너무 커요. 더 작은 파일을 올려 주세요.';

  @override
  String get err_unsupported_image => '지원하지 않는 사진 형식이에요. JPG나 PNG로 올려 주세요.';

  @override
  String get err_upload_quota => '오늘은 업로드 한도에 도달했어요. 내일 다시 시도해 주세요.';

  @override
  String get err_provider_unreachable => '서비스에 연결할 수 없어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get err_invalid_token => '로그인 정보가 올바르지 않아요. 다시 시도해 주세요.';

  @override
  String get err_invalid_transition => '지금은 이 상태로 바꿀 수 없어요.';

  @override
  String get err_job_not_started => '먼저 작업을 시작해 주세요.';

  @override
  String get err_not_checked_in => '도착 기록이 없어요. 먼저 도착을 기록하거나 사유를 적어 주세요.';

  @override
  String get err_override_reason_too_long => '사유는 200자 이하로 적어 주세요.';

  @override
  String get err_job_not_active => '지금은 진행할 수 없는 작업이에요.';

  @override
  String get err_quote_locked => '확정된 견적이라 수정할 수 없어요.';

  @override
  String get err_request_closed => '이미 마감된 요청이에요.';

  @override
  String get err_team_full => '팀 인원이 가득 찼어요.';

  @override
  String get err_invalid_store_id => '상점 아이디는 store-로 시작해야 해요.';

  @override
  String get err_invalid_api_secret =>
      'V2 API Secret 형식이 맞지 않아요. 공백 없이 전체를 붙여넣어 주세요.';

  @override
  String get err_invalid_channel_key => '채널 키는 channel-key-로 시작해야 해요.';

  @override
  String get err_unknown_channel_key => '이 결제수단 칸은 알 수 없어요.';

  @override
  String get err_invalid_secret_key => '시크릿 키는 test_sk_ 또는 live_sk_로 시작해야 해요.';

  @override
  String get err_invalid_security_key =>
      '보안 키는 0~9, a~f 글자 64개예요. 토스 개발자센터에서 그대로 복사해 붙여넣어 주세요.';

  @override
  String get err_invalid_webhook_secret => '웹훅 시크릿은 whsec_로 시작해야 해요.';

  @override
  String get err_invalid_endpoint => '엔드포인트는 https://로 시작해야 해요.';

  @override
  String get err_invalid_bucket => '버킷 이름이 올바르지 않아요.';

  @override
  String get err_invalid_region => '리전 값이 올바르지 않아요.';

  @override
  String get err_invalid_retention => '보관 기간 값이 범위를 벗어났어요.';

  @override
  String get err_invalid_service_account => '서비스 계정 파일이 올바르지 않아요.';

  @override
  String get err_invalid_mode => 'AI 응답 모드를 다시 골라 주세요.';

  @override
  String get err_invalid_model => 'AI 모델 이름이 올바르지 않아요.';

  @override
  String get err_missing_field => '필수 항목을 모두 입력해 주세요.';

  @override
  String get err_invalid_amount => '금액을 올바르게 입력해 주세요.';

  @override
  String get err_cannot_deactivate_self => '본인 계정은 비활성화할 수 없어요.';

  @override
  String get err_invalid_coupon => '쿠폰 정보가 올바르지 않아요.';

  @override
  String get err_settlement_state => '지금은 정산 상태를 바꿀 수 없어요.';

  @override
  String get err_deposit_required => '예약금을 먼저 받아야 해요.';

  @override
  String get err_payout_state => '정산 상태가 바뀌었어요. 새로고침 후 다시 확인해 주세요.';

  @override
  String get err_payout_provider => '이 지급 방식은 지금 쓸 수 없어요.';

  @override
  String get err_payout_in_transfer =>
      '이 정산은 이미 송금되었을 수 있어 지금 바꿀 수 없어요. 상태를 확인해 주세요.';

  @override
  String get err_payout_checked => '토스에서 답을 받아 상태를 새로 반영했어요. 목록을 확인해 주세요.';

  @override
  String get err_settlement_in_transfer => '이 예약의 정산이 송금 중이라 취소할 수 없어요.';

  @override
  String get err_checkout_not_open => '결제가 이미 진행되었거나 끝나서 지금은 바꿀 수 없어요.';

  @override
  String get err_unsupported_bank => '이 은행은 지급을 지원하지 않아요.';

  @override
  String get err_toss_unverified => '토스 지급대행은 아직 연결할 수 없어요. 직접 이체를 써 주세요.';

  @override
  String get err_invalid_cap => '한도는 정해진 범위 안의 숫자로 입력해 주세요.';

  @override
  String get err_invalid_capacity => '정원은 숫자로 입력해 주세요.';

  @override
  String get err_seller_declined => '토스가 판매자 등록을 승인하지 않았어요. 사업자 정보를 확인해 주세요.';

  @override
  String get err_payout_account_unverified => '확인된 정산 계좌가 없어요. 먼저 계좌를 확인해 주세요.';

  @override
  String get err_sms_required =>
      '인증 앱을 아직 등록하지 않은 직원은 본인 휴대폰으로 가는 문자로만 재설정할 수 있어요.';

  @override
  String get err_invite_pending => '아직 비밀번호를 정하지 않은 초대예요. 직원이 인증번호를 입력하면 켜져요.';

  @override
  String get err_phone_taken => '이 휴대폰 번호는 다른 직원이 쓰고 있어요.';

  @override
  String get err_code_invalid => '인증번호가 맞지 않거나 시간이 지났어요. 관리자에게 새 번호를 받아 주세요.';

  @override
  String get err_no_phone => '휴대폰 번호가 없어요. 번호를 입력해 주세요.';

  @override
  String get guestSheetTitle => '계속하려면 전화번호로 로그인하세요';

  @override
  String get guestSheetBody => '입력하신 내용은 그대로 남아 있어요. 인증 후 바로 이어서 진행됩니다.';

  @override
  String get greetMorning => '좋은 아침이에요';

  @override
  String get greetAfternoon => '좋은 오후예요';

  @override
  String get greetEvening => '좋은 저녁이에요';

  @override
  String get feedHeading => '회원님을 위한 추천';

  @override
  String get feedTitleDue => '다음 청소 시기가 됐어요';

  @override
  String get feedTitleRebook => '지난번 파트너를 다시 예약하세요';

  @override
  String get feedTitleDraft => '작성 중이던 견적을 이어서 보세요';

  @override
  String get feedTitleSeasonal => '지금 계절에 꼭 필요한 청소예요';

  @override
  String get feedTitleSize => '저장된 집 크기로 바로 견적 보기';

  @override
  String get feedTitleSubscription => '정기 구독으로 더 저렴하게';

  @override
  String get feedTitleDistrict => '우리 동네에서도 예약이 이어지고 있어요';

  @override
  String feedWhyCadence(String days) {
    return '마지막 청소 후 $days일이 지났어요';
  }

  @override
  String feedWhyRated(String days) {
    return '$days일 전 5점을 드린 파트너예요';
  }

  @override
  String get feedWhyDraft => '이 기기에서 견적을 끝내지 않았어요';

  @override
  String get feedWhySummer => '여름 전에 에어컨을 청소하기 좋은 때예요';

  @override
  String get feedWhyMoving => '입주·이사가 몰리는 시기예요';

  @override
  String feedWhyHoliday(String days) {
    return '명절 대청소까지 $days일 남았어요';
  }

  @override
  String feedWhySize(String pyeong) {
    return '저장된 $pyeong평 기준으로 바로 견적을 볼 수 있어요';
  }

  @override
  String get feedWhyRepeat => '자주 예약하신다면 구독이 더 저렴해요';

  @override
  String feedWhyDistrict(String district, String count) {
    return '이번 주 $district에서 $count집이 예약했어요';
  }

  @override
  String get fFinance => '재무';

  @override
  String get fPeriodDay => '일';

  @override
  String get fPeriodWeek => '주';

  @override
  String get fPeriodMonth => '월';

  @override
  String get fPeriodCustom => '기간';

  @override
  String get fFrom => '시작';

  @override
  String get fTo => '종료';

  @override
  String get fGross => '총결제액';

  @override
  String get fRefunds => '환불';

  @override
  String get fNetRevenue => '순매출';

  @override
  String get fPlatformFee => '플랫폼 수수료';

  @override
  String get fPaidOut => '파트너 지급 완료';

  @override
  String get fPendingOut => '지급 예정';

  @override
  String get fHeldOut => '보류';

  @override
  String get fVatEstimate => '부가세 추정';

  @override
  String get fVatNote => '플랫폼 수수료의 10%로 계산한 추정치예요. 세무사와 확인하세요.';

  @override
  String get fAov => '평균 주문액';

  @override
  String get fBookings => '예약';

  @override
  String get fCancelRate => '취소율';

  @override
  String get fDiscounts => '할인·쿠폰';

  @override
  String get fMethods => '결제수단';

  @override
  String get fTrend => '추이';

  @override
  String fRangeDays(String n) {
    return '최근 $n일';
  }

  @override
  String get fRangeWeeks => '최근 12주';

  @override
  String get fRangeMonths => '최근 12개월';

  @override
  String get fByPartner => '파트너별 정산';

  @override
  String get fByService => '서비스별 매출';

  @override
  String get fExportTitle => '회계 자료 내려받기';

  @override
  String get fExportLedger => '결제 원장 CSV';

  @override
  String get fExportSettlements => '정산 내역 CSV';

  @override
  String get fExportMonthly => '월별 요약 CSV (세무사용)';

  @override
  String get fDownload => 'CSV 내려받기';

  @override
  String get fDownloadWebOnly => 'CSV 내려받기는 웹 콘솔에서 할 수 있어요';

  @override
  String get fDownloadFailed => '내려받지 못했어요';

  @override
  String get fNoRecords => '이 기간에 기록이 없어요';

  @override
  String get fLoadFailed => '재무 자료를 불러오지 못했어요';

  @override
  String get fRetry => '다시 시도';

  @override
  String get fColPartner => '파트너';

  @override
  String get fColJobs => '건수';

  @override
  String get fColSettled => '정산 총액';

  @override
  String get fColFee => '수수료';

  @override
  String get fColNet => '지급액';

  @override
  String get pEarnings => '수입';

  @override
  String get pNextPayout => '다음 지급';

  @override
  String pNextPayoutOn(String date) {
    return '$date 지급 예정';
  }

  @override
  String get pNoPayout => '예정된 지급이 없어요';

  @override
  String get pPendingTotal => '지급 대기';

  @override
  String get pPaidTotal => '지급 완료';

  @override
  String get pWeekly => '주간';

  @override
  String get pMonthly => '월간';

  @override
  String proofHomes(String count) {
    return '이번 달 $count집을 청소했어요';
  }

  @override
  String proofRating(String rating, String count) {
    return '평균 평점 $rating점 · 후기 $count개';
  }

  @override
  String get proofReviewsTitle => '최근 후기';

  @override
  String get rebookTitle => '지난번 서비스를 다시 예약할까요?';

  @override
  String rebookBody(String service, String date) {
    return '$service · 지난 방문 $date';
  }

  @override
  String get rebookButton => '다시 예약하기';

  @override
  String seatsLeft(String count) {
    return '$count자리 남음';
  }

  @override
  String get reviewSheetTitle => '이번 청소는 어떠셨나요?';

  @override
  String get reviewPhotosAdd => '사진 추가';

  @override
  String get reviewPhotosHint => '사진은 최대 5장까지 올릴 수 있어요';

  @override
  String get reviewSaved => '후기를 남겨 주셔서 고마워요';

  @override
  String get reviewPhotoFailed => '사진을 올리지 못했어요. 다시 시도해 주세요.';

  @override
  String get referralTitle => '친구를 초대하면 쿠폰을 드려요';

  @override
  String referralBody(String amount) {
    return '친구가 첫 예약을 마치면 두 분 모두 $amount 쿠폰을 받아요';
  }

  @override
  String get referralCopy => '코드 복사';

  @override
  String get referralCopied => '추천 코드를 복사했어요';

  @override
  String get referralClaimTitle => '추천 코드가 있나요?';

  @override
  String get referralClaimField => '추천 코드 입력';

  @override
  String get referralClaimButton => '등록';

  @override
  String get referralClaimed => '추천 코드가 등록됐어요';

  @override
  String referralStats(String invited, String rewarded) {
    return '초대 $invited명 · 보상 $rewarded건';
  }

  @override
  String get err_self_referral => '내 추천 코드는 쓸 수 없어요';

  @override
  String get err_referee_already_booked => '예약 이후에는 추천 코드를 등록할 수 없어요';

  @override
  String get err_already_referred => '이미 추천 코드를 등록했어요';

  @override
  String get err_invalid_referral_code => '추천 코드를 확인해 주세요';

  @override
  String get err_referral_disabled => '지금은 친구 추천을 받지 않아요';

  @override
  String get err_invalid_photos => '사진은 이 앱에서 올린 파일만 첨부할 수 있어요';

  @override
  String get welcomeOfferTitle => '첫 예약 할인';

  @override
  String get welcomeOfferBody => '신규 고객의 첫 예약에 자동으로 적용돼요. 쿠폰과는 중복되지 않아요.';

  @override
  String get offerKindAmount => '정액(원)';

  @override
  String get offerKindPercent => '정률(%)';

  @override
  String get offerValue => '할인 값';

  @override
  String get offerEnabled => '사용';

  @override
  String get offerSaved => '저장했어요';

  @override
  String get referralSettingsTitle => '친구 추천 보상';

  @override
  String get referralSettingsBody =>
      '친구가 첫 예약을 완료하고 결제까지 끝나면 지급돼요. 본인 추천, 같은 번호 중복은 막아요.';

  @override
  String get referralRewardAmount => '보상 금액(원)';

  @override
  String get reviewsModerationTitle => '후기 관리';

  @override
  String get reviewHide => '숨기기';

  @override
  String get reviewShow => '다시 보이기';

  @override
  String get reviewHiddenTag => '숨김';

  @override
  String get growthAverageRating => '평균 평점';

  @override
  String growthReviewCount(String count) {
    return '후기 $count개';
  }

  @override
  String get growthReferralConversion => '친구 추천 전환';

  @override
  String get growthTab => '성장';

  @override
  String growthReferralValue(String rewarded, String invited) {
    return '$rewarded/$invited명';
  }

  @override
  String get guestReasonQuote => '견적을 저장하고 예약하려면 로그인하세요';

  @override
  String get guestReasonBook => '예약을 확정하려면 로그인하세요';

  @override
  String get guestReasonChat => '상담원과 대화하려면 로그인하세요';

  @override
  String get guestReasonAccount => '내 쿠폰·포인트·예약은 로그인 후 볼 수 있어요';

  @override
  String get guestAccountHint => '로그인하면 확인할 수 있어요';

  @override
  String guestPriceLine(String amount) {
    return '예상 금액 $amount · 가입 없이 확인한 견적이에요';
  }

  @override
  String get guestPeakNote => '방문 시간대에 따라 피크 요금이 더해질 수 있어요';

  @override
  String get guestBookWithQuote => '이 견적으로 예약하기';

  @override
  String get guestSeePrices => '가입 없이 가격 확인';

  @override
  String get guestFlowTitle => '예약 후 이렇게 진행돼요';

  @override
  String get guestFlowQuote => '견적';

  @override
  String get guestFlowQuoteBody => '집 조건을 알려주면 가격을 바로 보여드려요';

  @override
  String get guestFlowConfirm => '예약 확정';

  @override
  String get guestFlowConfirmBody => '날짜와 시간을 고르면 예약이 확정돼요';

  @override
  String get guestFlowVisit => '방문';

  @override
  String get guestFlowVisitBody => '약속한 시간에 담당 전문가가 방문해요';

  @override
  String get guestFlowDone => '완료·리뷰';

  @override
  String get guestFlowDoneBody => '작업 사진을 확인하고 후기를 남길 수 있어요';

  @override
  String get guestFirstQuoteCta => '첫 청소 견적 보기';

  @override
  String get guestFaqTitle => '자주 묻는 질문';

  @override
  String get guestChatCta => '상담원과 대화하기 (로그인 필요)';

  @override
  String welcomeOfferLine(String value, String days) {
    return '첫 예약 $value 할인 · 가입 후 첫 예약 1회 · 발급일로부터 $days일';
  }

  @override
  String referralOfferLine(String amount) {
    return '친구 초대 시 둘 다 $amount';
  }

  @override
  String get hgMoveQuestion => '어떤 집으로 입주하시나요?';

  @override
  String get hgNewBuild => '신축';

  @override
  String get hgNewBuildBody => '새로 지은 집 · 입주 청소';

  @override
  String get hgOldBuild => '구축';

  @override
  String get hgOldBuildBody => '오래된 집 · 이사 청소';

  @override
  String get hgSizeQuestion => '집 크기는 어떻게 되나요?';

  @override
  String get hgHomeOneTwo => '원룸·투룸';

  @override
  String get hgHomeApartment => '아파트';

  @override
  String get hgHomeVilla => '빌라·주택';

  @override
  String get hgEstimateOnly => '예상 견적';

  @override
  String get hgEstimateNote => '가격은 예상 견적이에요. 상담 후 확정 견적을 드려요.';

  @override
  String get hgFloorTitle => '몇 층인가요?';

  @override
  String get hgFloorLow => '1~2층';

  @override
  String get hgFloorHigh => '3층 이상';

  @override
  String get hgAddressAlias => '주소 별칭';

  @override
  String get inboxSummaryTitle => '예약 요약';

  @override
  String get inboxSummaryService => '서비스';

  @override
  String get inboxSummaryVisit => '방문 일시';

  @override
  String get inboxSummaryAddress => '주소';

  @override
  String get inboxSummaryAmount => '금액';

  @override
  String get inboxSummaryStatus => '상태';

  @override
  String get inboxSummaryCustomer => '고객';

  @override
  String get inboxSummaryNoBooking => '예약 정보를 불러오지 못했어요';

  @override
  String quoteSentEntry(String amount, String time) {
    return '견적 발송됨 · $amount · $time';
  }

  @override
  String get quoteResend => '재발송';

  @override
  String get quoteRevise => '수정';

  @override
  String get quoteResent => '견적을 다시 보냈어요';

  @override
  String get quoteSentChip => '견적 발송';

  @override
  String get legalCopyright =>
      '다해 소프트웨어 © 2026 Eric Wijesinghe. All rights reserved.';

  @override
  String get lgiTitle => '약관·방침 문서함';

  @override
  String get lgiIntro =>
      '이 나라에 맞춰 준비된 약관과 개인정보처리방침이에요. 새 문구는 여기에 먼저 오고, 게시를 눌러야 고객에게 적용돼요.';

  @override
  String lgiPublished(String version, String date) {
    return '게시됨 · $version · $date';
  }

  @override
  String get lgiNotPublished => '아직 게시하지 않았어요';

  @override
  String get lgiPending => '새 문구';

  @override
  String get lgiPreview => '미리보기';

  @override
  String get lgiVersions => '게시 기록';

  @override
  String get lgiNoVersions => '게시된 버전이 없어요.';

  @override
  String get lgiPublish => '게시';

  @override
  String lgiPublishAsk(String title, String version) {
    return '$title $version 버전을 게시할까요? 게시하면 바로 적용돼요.';
  }

  @override
  String get lgiReconsent => '이 버전을 게시하면 고객에게 다시 동의를 받아요.';

  @override
  String get lgiPublishedDone => '게시했어요.';

  @override
  String get locUseCurrent => '현재 위치로 찾기';

  @override
  String get locConsentTitle => '위치기반서비스 이용약관 동의';

  @override
  String get locConsentBody =>
      '현재 위치로 주소를 찾으려면 위치기반서비스 이용약관에 동의해 주세요. 위치는 \'현재 위치로 찾기\'를 누를 때 한 번만 확인하고, 주소를 제안하는 데만 써요. 위치 좌표는 서버에 저장하지 않아요. 동의는 동의 관리에서 언제든지 철회할 수 있어요.';

  @override
  String get locConsentAgree => '동의하고 계속';

  @override
  String get locSuggestionTitle => '이 주소가 맞나요?';

  @override
  String get locUseAddress => '이 주소 사용';

  @override
  String get locDenied => '위치 권한이 없어요. 주소를 직접 입력해 주세요.';

  @override
  String get locServicesOff => '기기의 위치 서비스가 꺼져 있어요. 주소를 직접 입력해 주세요.';

  @override
  String get locTimeout => '위치를 확인하는 데 시간이 너무 오래 걸려요. 주소를 직접 입력해 주세요.';

  @override
  String get locNoAddress => '현재 위치의 주소를 찾지 못했어요. 주소를 직접 입력해 주세요.';

  @override
  String get uMaintenanceTitle => '점검 중이에요';

  @override
  String get uMaintenanceBody => '더 나은 서비스를 위해 점검하고 있어요. 잠시 후 다시 열어 주세요.';

  @override
  String get uMaintenanceBookingPaused => '점검 중에는 새 예약을 받지 않아요.';

  @override
  String get cmTab => '캠페인';

  @override
  String get cmNew => '새 캠페인';

  @override
  String get cmAudience => '대상 고객';

  @override
  String get cmSegAll => '전체 고객';

  @override
  String get cmSegNever => '예약 이력 없음';

  @override
  String cmSegLapsed(String days) {
    return '마지막 예약 $days일 이상 전';
  }

  @override
  String get cmDays => '일 수';

  @override
  String cmConsentCount(String total, String consented) {
    return '전체 $total명 중 마케팅 동의 $consented명';
  }

  @override
  String get cmChannel => '발송 채널';

  @override
  String get cmPush => '앱 푸시';

  @override
  String get cmSms => '문자(SMS)';

  @override
  String get cmTitle => '제목';

  @override
  String get cmBody => '내용';

  @override
  String get cmOptout => '수신거부 번호 (080)';

  @override
  String get cmPreview => '미리보기';

  @override
  String get cmSchedule => '발송 시각';

  @override
  String get cmSendNow => '바로 발송';

  @override
  String get cmTestSend => '내 번호로 테스트 발송';

  @override
  String get cmCreate => '캠페인 저장';

  @override
  String get cmNeedOptout => '문자 발송에는 080 수신거부 번호가 필요해요';

  @override
  String get cmLog => '발송 기록';

  @override
  String cmStatSent(String count) {
    return '발송 $count';
  }

  @override
  String cmStatSkipped(String count) {
    return '동의 없음 $count';
  }

  @override
  String cmStatFailed(String count) {
    return '실패 $count';
  }

  @override
  String get cmSaved => '캠페인을 만들었어요';

  @override
  String anFunnel(String days) {
    return '가입 후 퍼널 (최근 $days일)';
  }

  @override
  String get anInstalls => '앱 실행 (동의)';

  @override
  String get anSignedUp => '가입';

  @override
  String get anQuoted => '견적 요청';

  @override
  String get anBooked => '예약';

  @override
  String get anPaid => '결제';

  @override
  String get anRepeat => '재구매 (2회 이상)';

  @override
  String get anCohorts => '주간 코호트 (가입 주 기준 예약률)';

  @override
  String anCohortSize(String count) {
    return '가입 $count';
  }

  @override
  String anWeekAfter(String n) {
    return '$n주 후 예약';
  }

  @override
  String get err_gateway_has_refundable_payments =>
      '이 결제사로 받은 결제 중 아직 환불할 수 있는 결제(결제 후 1년 이내)가 있어 연결을 끊을 수 없어요. 연결을 끊으면 그 환불이 실패해요. 새 결제만 멈추려면 토스페이먼츠는 사용을 끄고, PortOne은 채널 키 칸을 지우세요.';

  @override
  String get err_gateway_account_changed =>
      '이 결제사로 받은 결제, 저장된 카드나 남은 환불이 아직 지금 계정(PortOne 상점, 토스페이먼츠 MID)에 있어서 다른 계정으로 바꿀 수 없어요. 바꾸면 그 조회와 환불이 새 계정으로 가서 실패해요. 같은 계정에서 새로 받은 키로 바꾸는 건 돼요.';

  @override
  String get oRuleTestChannel => 'PortOne 테스트 채널로 들어온 결제';

  @override
  String get oCheckTestChannel => 'PortOne 테스트 채널 결제';

  @override
  String get oActTestChannel =>
      'PortOne 테스트 채널로 결제나 카드 저장이 들어왔어요. 실제 돈은 오가지 않았어요. 이 서버의 키가 아닌 테스트 채널로 들어온 건은 거절해서 예약되지 않았어요. 테스트 키로 시험 중이면 괜찮아요. 운영 중이라면 설정 > 결제 (PortOne)의 채널 키가 라이브 채널 키인지 확인하고, PortOne 관리자 화면에서 이 상점의 테스트 채널을 삭제한 뒤, 테스트 결제 내역에서 그 결제를 찾아 예약을 고객과 다시 확인하세요.';

  @override
  String get cSetupAwsAuto => 'AWS S3 (자동)';

  @override
  String get cSetupNoInstanceRole =>
      '서버 역할로 AWS 저장소에 접속하지 못했어요. AWS 템플릿으로 만든 서버인지, AWS 관리자가 launch.sh --admin 을 한 번 다시 실행했는지 확인하세요.';

  @override
  String get srTitle => '복구';

  @override
  String get srRollbackBody =>
      '업데이트 뒤에 문제가 생기면 바로 전 버전으로 돌아가요. 먼저 백업하고, 데이터는 그대로예요. 토스 결과를 기다리는 정산이 있으면 되돌리지 않아요. 되돌린 뒤에는 새 버전이 나올 때까지 자동 업데이트가 그 버전을 다시 올리지 않아요. 사장님 코드와 서버 승인 코드가 필요해요.';

  @override
  String get srRollbackButton => '이전 버전으로 되돌리기';

  @override
  String get srRollbackConfirm => '이전 버전으로 되돌릴까요? 몇 분 동안 서비스가 다시 시작돼요.';

  @override
  String get srRunning => '진행 중이에요. 이 화면을 닫아도 서버에서 계속돼요.';

  @override
  String get srRollbackDone =>
      '이전 버전으로 되돌렸어요. 새 버전이 나올 때까지 자동 업데이트는 이 버전을 지켜요.';

  @override
  String get srApprovalCancelled =>
      '서버 승인 코드를 넣지 않아서 되돌리지 않았어요. 기다리던 작업은 10분 뒤에 저절로 취소돼요.';

  @override
  String get srApprovalNoSummary =>
      '서버가 보낸 요약이 되돌리기가 아니어서 승인 코드를 보내지 않았어요. 아래 최근 작업을 확인해 주세요.';

  @override
  String get srStillRunning => '아직 진행 중이에요. 결과는 아래 최근 작업에서 보세요.';

  @override
  String get srOldTools =>
      '서버의 관리 도구가 예전 버전이라 이 작업을 몰라요. 설치 줄을 한 번 다시 실행하세요 (안내서 10 C-5).';

  @override
  String srFailed(String reason) {
    return '되돌리지 못했어요: $reason';
  }

  @override
  String get srKeysTitle => '비밀 키 사본 내려받기';

  @override
  String get srKeysBody =>
      '서버를 잃어도 외부 백업을 풀 수 있게, 서버의 비밀 키를 비밀번호로 잠근 파일을 내려받아요. 파일과 비밀번호는 서버 밖에 따로 보관하세요. 만든 파일은 한 번만 내려받을 수 있어요.';

  @override
  String get srKeysPass => '잠금 비밀번호 (12자 이상)';

  @override
  String get srKeysPassAgain => '잠금 비밀번호 한 번 더';

  @override
  String get srKeysPassShort => '12자 이상 입력하세요';

  @override
  String get srKeysPassMismatch => '두 비밀번호가 달라요';

  @override
  String get srKeysButton => '만들고 내려받기';

  @override
  String get srKeysRunning => '비밀 키 사본을 만들고 있어요';

  @override
  String get srKeysDone => '서버 밖에 보관했다고 기록했어요.';

  @override
  String get srKeysKept => '서버 밖에 보관했어요';

  @override
  String get srKeysKeptConfirm =>
      '내려받은 파일을 USB 나 비밀번호 관리자처럼 서버 밖에 옮겨 두었고, 비밀번호도 따로 적어 두었나요? 그래야 서버를 잃어도 백업을 풀 수 있어요.';

  @override
  String get srKeysNotKept =>
      '내려받았어요. 서버 밖 보관은 아직 기록하지 않았어요: 옮겨 둔 뒤 사본을 다시 만들어 확인해 주세요.';

  @override
  String get srKeysSaveFailed => '파일을 저장하지 못했어요. 사본을 다시 만들어 주세요.';

  @override
  String srKeysFailed(String reason) {
    return '사본을 만들지 못했어요: $reason';
  }

  @override
  String get srKindRollback => '이전 버전으로 되돌리기';

  @override
  String get srKindKeysBackup => '비밀 키 사본';

  @override
  String get srKindKeysConfirm => '비밀 키 사본 보관 기록';

  @override
  String get ntNavLabel => '알림 문구';

  @override
  String get ntIntro =>
      '고객과 청소팀이 앱 알림과 알림함에서 보는 문구를 바꿀 수 있어요. 비워 두면 기본 문구를 써요.';

  @override
  String get ntLangKo => '한국어';

  @override
  String get ntLangEn => '영어';

  @override
  String get ntBuiltIn => '기본 문구';

  @override
  String get ntUsingCustom => '직접 고친 문구를 쓰고 있어요';

  @override
  String get ntUsingBuiltIn => '기본 문구를 쓰고 있어요';

  @override
  String ntVars(String names) {
    return '넣을 수 있는 값: $names';
  }

  @override
  String get ntTitleField => '제목';

  @override
  String get ntBodyField => '내용';

  @override
  String get ntPreview => '미리 보기';

  @override
  String get ntPreviewResult => '이렇게 보여요';

  @override
  String get ntSave => '저장';

  @override
  String get ntRestore => '기본 문구로 되돌리기';

  @override
  String get ntRestored => '기본 문구로 되돌렸어요';

  @override
  String get ntErrVar => '허용되지 않은 값이 들어 있어요. 중괄호 안에는 위에 적힌 값만 넣어 주세요.';

  @override
  String get ntErrBraces => '중괄호가 짝이 맞지 않아요.';

  @override
  String get ntErrEmpty => '제목과 내용을 모두 입력해 주세요.';

  @override
  String get ntErrLong => '글자 수가 너무 많아요. 제목은 40자, 내용은 120자까지예요.';

  @override
  String get ntErrChars => '줄바꿈이나 조절 문자는 넣을 수 없어요.';

  @override
  String get unit_mattress => '매트리스';

  @override
  String get unitShort_mattress => '매트리스';

  @override
  String get svc_whole_home => '집 전체 청소';

  @override
  String get svcShort_whole_home => '집 전체';

  @override
  String get svcShort_window => '창문';

  @override
  String get svcShort_disinfection => '방역·소독';

  @override
  String get svcNote_studio_limit =>
      '※ 10평을 넘는 집은 원룸 청소를 예약할 수 없어요. 상담으로 맞는 서비스를 안내해 드려요.';

  @override
  String get cOps => '시스템 상태';

  @override
  String get oLevelGreen => '정상';

  @override
  String get oLevelYellow => '확인 필요';

  @override
  String get oLevelRed => '조치 필요';

  @override
  String get oOverall => '서버 상태';

  @override
  String get oRefresh => '새로고침';

  @override
  String get oVersion => '버전';

  @override
  String get oUptime => '가동 시간';

  @override
  String oUptimeValue(String hours, String minutes) {
    return '$hours시간 $minutes분';
  }

  @override
  String get oChecks => '점검 항목';

  @override
  String get oCheckDb => '데이터베이스';

  @override
  String oCheckDbValue(String ms, String mb) {
    return '응답 ${ms}ms · 용량 ${mb}MB';
  }

  @override
  String get oCheckDisk => '서버 디스크';

  @override
  String oCheckDiskValue(String pct) {
    return '여유 $pct%';
  }

  @override
  String get oCheckBackup => '자동 백업';

  @override
  String oCheckBackupValue(String hours) {
    return '마지막 백업 $hours시간 전';
  }

  @override
  String get oCheckBackupNone => '백업 기록이 없어요';

  @override
  String get oCheckErrors => '서버 오류 (24시간)';

  @override
  String oCheckErrorsValue(String count) {
    return '$count건';
  }

  @override
  String get oCheckPayments => '결제 확인 필요';

  @override
  String oCheckPaymentsValue(String count) {
    return '$count건 (24시간)';
  }

  @override
  String get oCheckWebhook => '결제 알림 (웹훅)';

  @override
  String oCheckWebhookValue(String count) {
    return '서명 실패 $count건 (24시간)';
  }

  @override
  String get oIntegrations => '외부 서비스';

  @override
  String get oIntNotSet => '설정 안 됨';

  @override
  String oIntLastOk(String at) {
    return '마지막 성공 $at';
  }

  @override
  String oIntLastFail(String at, String code) {
    return '마지막 실패 $at ($code)';
  }

  @override
  String get oIntNever => '아직 사용 기록이 없어요';

  @override
  String get oActDb => '데이터베이스에 연결하지 못했어요. 계속되면 개발사에 연락해 서버 상태를 확인해 달라고 하세요.';

  @override
  String get oActDisk => '디스크 여유 공간이 10% 아래예요. 오래된 백업 파일을 지우거나 서버 디스크를 늘려 주세요.';

  @override
  String get oActBackup =>
      '자동 백업이 오래됐어요. 개발사에 백업 확인을 요청하세요. 외부 백업을 켜 두었다면 설정 > 외부 백업 (S3 호환)에서 연결 상태를 확인하세요.';

  @override
  String get oActErrors => '서버 오류가 많아요. 반복되면 오류 내용을 개발사에 전달하세요.';

  @override
  String get oActPayments =>
      '결제는 됐지만 자동 처리가 안 됐을 수 있어요. PortOne 또는 토스페이먼츠 관리자 화면에서 해당 결제를 확인하고 필요하면 직접 환불하세요.';

  @override
  String get oActWebhook =>
      '결제 알림의 서명 검사가 실패했어요. PortOne은 설정 > 결제 (PortOne)의 웹훅 시크릿, 토스페이먼츠는 설정 > 결제 (토스페이먼츠)의 보안 키를 다시 넣어 주세요.';

  @override
  String get oActIntegration =>
      '연동이 실패하고 있어요. 설정 화면에서 키를 다시 확인하고 [연결 확인] 을 누르세요.';

  @override
  String get oActNotSet => '아직 설정되지 않았어요. 설정 화면에서 키를 입력하세요.';

  @override
  String get oAlerts => '알림 설정';

  @override
  String get oAlertsHint =>
      '문제가 생기면 상담함과 사장님 휴대폰(문자)으로 알려 드려요. 같은 문제는 6시간에 한 번만 보내요.';

  @override
  String get oRuleSms => '문자(SMS) 발송 실패';

  @override
  String get oRulePush => '앱 알림(푸시) 실패';

  @override
  String get oRulePayment => '결제 연동 실패';

  @override
  String get oRuleStuck => '결제 자동 처리 실패';

  @override
  String get oRuleMismatch => '결제사(PortOne/토스페이먼츠) 내역 불일치';

  @override
  String get oRuleSocial => '소셜 로그인 실패';

  @override
  String get oRuleBackup => '자동 백업 누락';

  @override
  String get oRuleBackupPhotos => '사진 외부 백업 실패';

  @override
  String get oRuleBackupOffsite => '데이터베이스 외부 백업 실패';

  @override
  String get oRuleBackupOffsiteNotConfigured => '외부 백업 미설정';

  @override
  String get oRuleDisk => '디스크 부족';

  @override
  String get oRuleOtp => '인증 번호 발송이 평소보다 많음(문자 비용)';

  @override
  String get oRuleAuth => '계정 보안 이상(로그인 잠금 등)';

  @override
  String get oRuleUnassigned => '기사님 미배정 예약 (오래 방치)';

  @override
  String get oRuleSameDayCancel => '당일 취소가 많음';

  @override
  String get oRuleTaxDeadline => '부가가치세 신고 기한 임박';

  @override
  String get oRulePayoutUnconfirmed => '토스 정산 송금 결과 확인 안 됨 (30분 이상)';

  @override
  String get oQuietHours => '조용한 시간';

  @override
  String get oQuietFrom => '시작';

  @override
  String get oQuietTo => '끝';

  @override
  String oHour(String hour) {
    return '$hour시';
  }

  @override
  String get oQuietHint => '이 시간에는 알림을 보내지 않고, 끝난 뒤에 한 번 알려 드려요.';

  @override
  String get oAlertPhone => '알림 받을 휴대폰';

  @override
  String get oAlertPhoneHint => '비워 두면 사업자 정보의 고객센터 번호로 보내요.';

  @override
  String get oSave => '저장';

  @override
  String get oSaved => '알림 설정을 저장했어요';

  @override
  String get oSaveFailed => '저장하지 못했어요. 입력값을 확인해 주세요.';

  @override
  String get oLoadFailed => '상태를 불러오지 못했어요';

  @override
  String get oBackupOffsite => '외부 백업 (S3)';

  @override
  String get oBackupOffsiteOff => '꺼져 있어요. 설정 > 외부 백업 에서 켤 수 있어요.';

  @override
  String get oLastBackup => '마지막 백업';

  @override
  String get oDiskFree => '여유 공간';

  @override
  String get oNoData => '아직 데이터가 없어요';

  @override
  String get cIntBackup => '외부 백업 (S3 호환)';

  @override
  String get cIntBackupPhotos => '사진 외부 백업 (S3 호환)';

  @override
  String get oJobs => '백그라운드 작업';

  @override
  String oJobLastOk(String time) {
    return '마지막 성공 $time';
  }

  @override
  String get oJobNever => '아직 성공한 적 없음';

  @override
  String get oJobStalled => '멈춤';

  @override
  String oJobErrors(String count) {
    return '오류 $count회';
  }

  @override
  String oJobDeadLetters(String count) {
    return '발송 실패 $count건 (재시도 끝)';
  }

  @override
  String get oJob_settings_refresh => '설정 새로고침';

  @override
  String get oJob_reconciler => '결제 대사';

  @override
  String get oJob_ops_alerts => '운영 알림';

  @override
  String get oJob_payout_sync => '지급 상태 동기화';

  @override
  String get oJob_retention => '보관 기간 정리';

  @override
  String get oJob_noshow => '미도착 확인';

  @override
  String get oJob_points => '포인트 만료';

  @override
  String get oJob_marketing => '마케팅 발송';

  @override
  String get oJob_quality => '품질 점수';

  @override
  String get oJob_waitlist => '대기 예약';

  @override
  String get oJob_subscription_engine => '정기 청소';

  @override
  String get oJob_notify_outbox => '알림 발송함';

  @override
  String get oFlowTitle => '예약 흐름 (최근 30일)';

  @override
  String get oFlowUnavailable => '흐름 지표를 지금 불러올 수 없어요';

  @override
  String get oFlowAssign => '기사님 배정까지 걸린 시간 (중앙값)';

  @override
  String oFlowAssignValue(String hours) {
    return '$hours시간';
  }

  @override
  String get oFlowNoAssignYet => '배정된 예약이 아직 없어요';

  @override
  String get oFlowUnassigned => '24시간 넘게 기사님이 없는 예약';

  @override
  String oFlowUnassignedValue(String count) {
    return '$count건';
  }

  @override
  String get oFlowSameDay => '오늘 당일 취소';

  @override
  String oFlowSameDayValue(String cancelled, String booked) {
    return '$cancelled건 / 오늘 예약 $booked건';
  }

  @override
  String get oFlowNoShow => '서비스별 미도착(노쇼) 비율';

  @override
  String oFlowNoShowValue(String noShows, String bookings, String pct) {
    return '$noShows건 / $bookings건 ($pct%)';
  }

  @override
  String get oFlowNoBookings => '예약이 없어요';

  @override
  String get hjTitle => '서버 업데이트';

  @override
  String get hjBody =>
      '새 버전을 받아 설치해요. 설치하는 동안 잠깐 접속이 끊길 수 있어요. 실패하면 이전 버전으로 자동으로 되돌아가요.';

  @override
  String get hjUpdateNow => '지금 업데이트';

  @override
  String get hjQueued => '업데이트를 시작했어요. 아래에서 진행 상황을 볼 수 있어요';

  @override
  String get hjRecent => '최근 서버 작업';

  @override
  String get hjKindUpdate => '업데이트';

  @override
  String get hjStateQueued => '대기 중';

  @override
  String get hjStateUnclaimed => '서버 작업 실행기가 가져가지 않았어요';

  @override
  String get hjAgentSilent =>
      '서버 작업 실행기가 몇 분째 이 작업을 가져가지 않아요. 다른 작업(백업 등)이 끝나기를 기다리는 중이거나 실행기가 멈췄을 수 있어요. 결과는 아래 최근 서버 작업에서 보세요.';

  @override
  String get hjStateRunning => '진행 중';

  @override
  String get hjStateOk => '완료';

  @override
  String get hjStateFailed => '실패';

  @override
  String get hjStateRolledBack => '실패해서 이전 버전으로 되돌렸어요';

  @override
  String get hjStateCheck => '확인이 필요해요';

  @override
  String get hjEmpty => '아직 서버 작업이 없어요';

  @override
  String get err_owner_exists => '이미 소유자가 있어요';

  @override
  String get err_second_factor_required => '2단계 인증과 복구 코드 저장을 먼저 마쳐 주세요';

  @override
  String get err_recovery_unconfirmed =>
      '복구 코드 저장 확인이 아직이에요. 내 계정에서 \'복구 코드를 종이에 적어 보관했어요\'를 눌러 코드 한 개를 입력해 주세요';

  @override
  String get err_owner_transfer_self => '자기 자신에게는 소유자를 넘길 수 없어요';

  @override
  String get err_owner_target_invalid => '넘겨받을 사람은 사용 중인 관리자여야 해요';

  @override
  String get err_wrong_password => '현재 비밀번호가 맞지 않아요';

  @override
  String get err_mfa_not_enabled => '2단계 인증을 먼저 설정해 주세요';

  @override
  String get err_reset_code_invalid => '초기화 코드가 맞지 않거나 만료됐어요';

  @override
  String get err_sms_failed => '문자를 보내지 못해 번호를 바꾸지 않았어요. 잠시 후 다시 해 주세요';

  @override
  String get oaTitle => '내 계정';

  @override
  String get oaOwnerBadge => '소유자';

  @override
  String get oaNotOwner => '소유자만 계정 보안과 서버 설정을 바꿀 수 있어요.';

  @override
  String get oaClaimTitle => '소유자 지정';

  @override
  String get oaClaimBody =>
      '지금은 소유자가 없어요. 본인이 소유자가 되면 계정 보안과 서버 설정을 관리할 수 있어요.';

  @override
  String get oaClaim => '내가 소유자 되기';

  @override
  String get oaClaimDone => '이제 소유자예요';

  @override
  String get oaTwoFactorHint => '2단계 인증 설정과 복구 코드 저장을 마쳐야 소유자 기능을 쓸 수 있어요.';

  @override
  String get oaConfirmCodes => '복구 코드를 종이에 적어 보관했어요';

  @override
  String get oaCodesConfirmed => '복구 코드 저장을 확인했어요';

  @override
  String get oaAlertPhone => '알림 받을 휴대폰';

  @override
  String get oaAlertPhoneNone => '아직 없어요. 등록하면 중요한 알림을 문자로 받아요.';

  @override
  String get oaChangePhone => '번호 바꾸기';

  @override
  String get oaPhoneHint => '010으로 시작하는 휴대폰 번호';

  @override
  String get oaPhoneNote => '바꾸면 지금 번호로 변경 안내 문자가 가요.';

  @override
  String get oaPhoneSaved => '알림 번호를 바꿨어요';

  @override
  String get oaPassword => '비밀번호 바꾸기';

  @override
  String get oaPasswordNote => '바꾸면 모든 기기에서 로그아웃돼요. 새 비밀번호로 다시 로그인해 주세요.';

  @override
  String get oaCurrentPassword => '현재 비밀번호';

  @override
  String get oaNewPassword => '새 비밀번호';

  @override
  String get oaPasswordChanged => '비밀번호를 바꿨어요. 다시 로그인해 주세요.';

  @override
  String get oaSignOutAll => '모든 기기에서 로그아웃';

  @override
  String get oaSignOutAllBody => '이 기기를 포함해 모든 기기에서 로그아웃돼요. 되돌릴 수 없어요.';

  @override
  String get oaSessions => '로그인된 기기 수';

  @override
  String get oaRecoveryCodes => '복구 코드 다시 만들기';

  @override
  String get oaRecoveryBody =>
      '기존 복구 코드는 모두 쓸 수 없게 돼요. 새 코드를 종이에 적어 안전한 곳에 보관하세요.';

  @override
  String get oaRecoveryShown => '새 복구 코드';

  @override
  String get oaTransfer => '소유자 넘기기';

  @override
  String get oaTransferBody =>
      '넘겨받을 관리자가 본인 인증 번호도 입력해야 해요. 넘기면 이 계정은 소유자 기능을 잃어요.';

  @override
  String get oaTransferTarget => '넘겨받을 관리자';

  @override
  String get oaTransferCode => '넘겨받을 사람의 인증 번호';

  @override
  String get oaTransferNone => '넘겨받을 수 있는 다른 관리자가 없어요';

  @override
  String get oaTransferDone => '소유자를 넘겼어요. 이 계정은 더 이상 소유자 기능을 쓸 수 없어요.';

  @override
  String get oaTotpTitle => '인증 번호 입력';

  @override
  String get oaTotpBody => '인증 앱에 보이는 6자리 번호를 입력하세요. 번호는 한 번만 쓸 수 있어요.';

  @override
  String get oaTotpLabel => '인증 번호 6자리';

  @override
  String get oaTotpInvalid => '숫자 6자리를 입력해 주세요';

  @override
  String get oaContinue => '계속';

  @override
  String get oaCancel => '취소';

  @override
  String get oaSignInAgain => '다시 로그인해 주세요';

  @override
  String get oaRecoveryTypeTitle => '저장 확인';

  @override
  String get oaRecoveryTypeBody => '저장을 확인하려고 방금 보신 복구 코드 한 개를 입력해 주세요.';

  @override
  String get oaRecoveryTypeLabel => '복구 코드 한 개';

  @override
  String get err_recovery_code_invalid => '입력한 코드가 방금 받은 복구 코드와 맞지 않아요';

  @override
  String get err_totp_invalid => '인증 번호가 맞지 않아요. 앱에 보이는 6자리 번호를 입력해 주세요';

  @override
  String get err_totp_required => '인증 번호를 입력해 주세요';

  @override
  String get err_totp_reused => '이 인증 번호는 이미 썼어요. 30초쯤 뒤 새로 나온 번호를 입력해 주세요';

  @override
  String get err_owner_cannot_deactivate =>
      '소유자 계정은 끌 수 없어요. 먼저 소유자를 다른 관리자에게 넘겨 주세요';

  @override
  String get pTabJobs => '일감';

  @override
  String get pTabQuotes => '내 견적';

  @override
  String get pTabSchedule => '일정';

  @override
  String get pIntroTitle => '청소 전문가를 위한\n일감 · 일정 · 정산';

  @override
  String get pIntroBody => '원하는 지역과 시간에만 일하고, 매주 정산 받으세요';

  @override
  String get pOnbTitle => '파트너 정보를 알려주세요';

  @override
  String get pOnbName => '대표자 이름';

  @override
  String get pOnbTeam => '팀 이름';

  @override
  String get pOnbServices => '할 수 있는 서비스';

  @override
  String get pOnbAreas => '활동 지역';

  @override
  String get pOnbDone => '가입 신청';

  @override
  String get pPendingTitle => '승인을 기다리고 있어요';

  @override
  String get pPendingBody => '운영팀이 확인 후 승인하면 알림을 보내드려요. 그동안 정산 계좌를 등록해 주세요.';

  @override
  String get pSuspended => '계정이 일시 중지됐어요. 운영팀에 문의해 주세요.';

  @override
  String get pDirect => '바로 예약';

  @override
  String get pQuoteReq => '견적 요청';

  @override
  String get pShowClosed => '마감된 일감도 보기';

  @override
  String get pSortNewest => '최신 요청순';

  @override
  String get pSortVisit => '가까운 방문일순';

  @override
  String get pSortAmount => '금액 높은순';

  @override
  String get pNoJobs => '지금 맞는 일감이 없어요';

  @override
  String get pNoJobsBody => '서비스·지역·근무 시간을 넓히면 더 많은 일감을 볼 수 있어요';

  @override
  String get pPayout => '예상 정산';

  @override
  String get pCustomerEstimate => '고객 예상가';

  @override
  String get pHomeOneTwo => '원룸·투룸';

  @override
  String get pHomeApartment => '아파트';

  @override
  String get pHomeVillaHouse => '빌라·주택';

  @override
  String get pCountsTitle => '수량';

  @override
  String get pUnitWall => '벽걸이';

  @override
  String get pUnitStand => '스탠드';

  @override
  String get pUnitTwoInOne => '2in1';

  @override
  String get pUnitCeiling => '천장형';

  @override
  String get pUnitSeat12 => '1~2인용';

  @override
  String get pUnitSeat3 => '3인용';

  @override
  String get pUnitSeat4Plus => '4인용 이상';

  @override
  String get pUnitLShape => 'L자';

  @override
  String get pUnitMattress => '매트리스';

  @override
  String get pUnitWindowSmall => '작은 창';

  @override
  String get pUnitWindowLarge => '큰 창';

  @override
  String get pUnitPest => '해충 방제';

  @override
  String get pUnitMiteBedbug => '진드기·베드버그';

  @override
  String get pUnitSanitize => '살균';

  @override
  String get pUnitSickHouse => '새집 증후군';

  @override
  String get pLogoutConfirm => '로그아웃할까요?';

  @override
  String get pLogoutBody => '다시 로그인하면 일감과 일정을 그대로 볼 수 있어요.';

  @override
  String get pNew => 'NEW';

  @override
  String get pClosed => '마감';

  @override
  String get pPrivacyNote => '정확한 주소와 고객 정보는 수락 후에 보여요';

  @override
  String get pAccept => '수락하기';

  @override
  String get pAcceptConfirm => '이 일감을 수락할까요?';

  @override
  String get pAcceptBody =>
      '수락하면 일정에 추가되고 고객에게 팀 배정 알림이 가요. 방문 2일 전부터는 취소가 어려워요.';

  @override
  String get pAccepted => '일감을 수락했어요';

  @override
  String get pSendQuote => '견적 보내기';

  @override
  String get pQuotePrice => '고객 결제 금액';

  @override
  String get pQuoteNote => '상담팀에 전할 메모';

  @override
  String get pQuoteSent => '견적을 보냈어요';

  @override
  String pFee(String rate) {
    return '수수료 $rate%';
  }

  @override
  String get pYouGet => '받을 금액';

  @override
  String get pQuoteAll => '전체';

  @override
  String get pQ_waiting => '대기';

  @override
  String get pQ_selected => '선택됨';

  @override
  String get pQ_rejected => '미선택';

  @override
  String get pQ_closed => '종료';

  @override
  String get pUnseenOnly => '새 결과만';

  @override
  String get pNoQuotes => '보낸 견적이 없어요';

  @override
  String get pMyQuote => '내 견적';

  @override
  String get pWithdraw => '견적 철회';

  @override
  String get pWithdrawn => '견적을 철회했어요';

  @override
  String get pOnlyMine => '내 일정만';

  @override
  String pJobsCount(String n) {
    return '$n건';
  }

  @override
  String get pNoSchedule => '이 날은 일정이 없어요';

  @override
  String get pCancelledBanner => '고객이 취소한 일감이에요. 완료 처리할 수 없어요.';

  @override
  String pRescheduleBanner(String from, String to) {
    return '일정 변경 요청: $from → $to';
  }

  @override
  String get pRescheduleOk => '가능해요';

  @override
  String get pRescheduleNo => '어려워요';

  @override
  String get pCustomer => '고객';

  @override
  String get pCall => '안심번호로 전화';

  @override
  String get pCallSoon => '안심번호 연결은 서비스 개시 시 활성화돼요';

  @override
  String get pQuietHours => '20시 이후에는 전화하지 말아 주세요';

  @override
  String get pAssignee => '담당자';

  @override
  String get pChangeAssignee => '담당자 변경';

  @override
  String get pCustomerRequests => '고객 요청사항';

  @override
  String get pHousehold => '가구 정보';

  @override
  String get pPets => '반려동물';

  @override
  String get pPetDog => '강아지';

  @override
  String get pPetCat => '고양이';

  @override
  String get pPetBird => '새';

  @override
  String get pPetFish => '물고기';

  @override
  String get pPetOther => '기타 동물';

  @override
  String get pAllergies => '알레르기·민감 사항';

  @override
  String get pPreferredProducts => '선호 제품';

  @override
  String get pParking => '주차';

  @override
  String pFloor(String floor) {
    return '$floor층';
  }

  @override
  String get pElevatorYes => '엘리베이터 있음';

  @override
  String get pElevatorNo => '엘리베이터 없음';

  @override
  String get pTeamMemo => '팀 메모 (고객에게 보이지 않아요)';

  @override
  String get pMemoSaved => '메모를 저장했어요';

  @override
  String get pPayoutBreakdown => '정산 내역';

  @override
  String get pAfterBalance => '고객 잔금 결제 후 정산돼요';

  @override
  String get pChatOps => '운영팀과 채팅';

  @override
  String get pComplete => '작업 완료 체크';

  @override
  String get pBeforePhotos => '청소 전 사진';

  @override
  String get pAfterPhotos => '청소 후 사진';

  @override
  String get pAddPhoto => '사진 추가';

  @override
  String get pChecklist => '확인 항목';

  @override
  String get pCheckInReasonTitle => '도착 기록 없이 완료하는 이유';

  @override
  String get pCheckInReasonHint => '예: 앱에서 도착을 누르지 못했어요 (전화로 확인)';

  @override
  String get pCheck1 => '요청한 모든 공간을 청소했어요';

  @override
  String get pCheck2 => '쓰레기를 정리하고 도구를 회수했어요';

  @override
  String get pCheck3 => '창문·전기·수도를 확인했어요';

  @override
  String get pCheck4 => '고객 요청사항을 반영했어요';

  @override
  String get pCompleteCta => '완료 처리';

  @override
  String get pCompleteNeed => '사진을 각 1장 이상 올리고 모든 항목을 체크해 주세요';

  @override
  String get pCompleted => '수고하셨어요!';

  @override
  String pPayoutOn(String date, String amount) {
    return '$date에 $amount 정산 예정';
  }

  @override
  String get pPayoutWaiting => '고객 잔금 결제 후 정산일이 정해져요';

  @override
  String get pPendingPayout => '정산 예정 금액';

  @override
  String get pSettlements => '정산 내역';

  @override
  String get pS_waiting_balance => '잔금 대기';

  @override
  String get pS_pending => '정산 예정';

  @override
  String get pS_paid => '지급 완료';

  @override
  String get pS_held => '보류';

  @override
  String get pReviews => '고객 리뷰';

  @override
  String get pNoReviews => '아직 리뷰가 없어요';

  @override
  String get pReplyLater => '답글 기능은 곧 열려요';

  @override
  String get pServicesAreas => '서비스 · 지역';

  @override
  String get pPayoutAccount => '정산 계좌';

  @override
  String get pBank => '은행';

  @override
  String get pAccountNumber => '계좌번호';

  @override
  String get pHolder => '예금주';

  @override
  String get pVerified => '확인 완료';

  @override
  String get pUnverified => '확인 중';

  @override
  String get pAccountSaved => '계좌를 저장했어요. 변경 시 다시 확인돼요.';

  @override
  String get pWorkSchedule => '근무 일정';

  @override
  String get pWeekdays => '근무 요일';

  @override
  String get pDayParts => '근무 시간대';

  @override
  String get pDaysOff => '쉬는 날';

  @override
  String get pAddDayOff => '쉬는 날 추가';

  @override
  String get pSaved => '저장했어요';

  @override
  String get pTeam => '팀원';

  @override
  String get pOwner => '대표';

  @override
  String get pInvited => '초대됨';

  @override
  String get pInvite => '팀원 초대';

  @override
  String get pInviteSent => '초대 문자를 보냈어요';

  @override
  String get pRemove => '내보내기';

  @override
  String get pNotifications => '알림 설정';

  @override
  String get pNotifyDirect => '새 바로 예약 일감';

  @override
  String get pNotifyQuotes => '견적 요청 · 결과';

  @override
  String get pNotifyChat => '운영팀 메시지';

  @override
  String get pQuietNight => '야간 방해 금지 (22–08시)';

  @override
  String get pNewInquiry => '새 문의';

  @override
  String get pTopic_settlement => '정산';

  @override
  String get pTopic_reschedule => '일정 변경 · 취소';

  @override
  String get pTopic_app => '앱 사용';

  @override
  String get pOpsTeam => '운영팀';

  @override
  String get pViewJob => '일감 보기';

  @override
  String pBookingNo(String n) {
    return '예약번호 $n';
  }

  @override
  String get pSize => '면적';

  @override
  String get pSchedule => '일정';

  @override
  String get pSpace => '공간 정보';

  @override
  String get pNavigate => '길찾기';

  @override
  String get pNavHint => '방문 주소를 지도 앱에서 열어요. 앱이 없으면 웹 지도가 열려요.';

  @override
  String get pOfflineSaved => '신호가 없어요. 저장해 두고 연결되면 자동으로 보낼게요.';

  @override
  String get pPhotoRetry => '다시 올리기';

  @override
  String get pPhotoWaiting => '올리지 못한 사진은 신호가 돌아오면 자동으로 올라가요.';

  @override
  String pUploadedCount(String total, String done) {
    return '$total장 중 $done장 업로드됨';
  }

  @override
  String get payConfirmingTitle => '결제 확인 중';

  @override
  String get payConfirmingBody =>
      '결제가 카드사에 접수되어 확인하고 있어요. 다시 결제하지 마세요. 이 화면을 나가도 확인이 끝나면 예약 내역에 표시돼요.';

  @override
  String get apPgPickMethod => '결제 수단을 골라 주세요';

  @override
  String get apPgConfirmTitle => '결제 내용 확인';

  @override
  String get apPgConfirmBtn => '결제 확인';

  @override
  String get apPgProcessing => '결제를 처리하고 있어요';

  @override
  String get apPgDoneTitle => '결제가 완료됐어요';

  @override
  String get apPgReceiptTitle => '전자 영수증';

  @override
  String get apPgReceiptApproval => '승인번호';

  @override
  String get apPgReceiptMethod => '결제 수단';

  @override
  String get apPgReceiptAmount => '결제 금액';

  @override
  String get apPgReceiptDone => '확인';

  @override
  String get apPgVaIssued => '가상계좌가 발급됐어요 (테스트 계좌)';

  @override
  String get apPgTestBadge => '테스트 결제';

  @override
  String get cIntPayout => '파트너 지급';

  @override
  String get poTabSettlements => '정산';

  @override
  String get poTabPayouts => '지급 내역';

  @override
  String get poState_requested => '요청됨';

  @override
  String get poState_sent => '전송됨';

  @override
  String get poState_paid => '지급 완료';

  @override
  String get poState_failed => '실패';

  @override
  String get poProviderManual => '직접 이체';

  @override
  String get poProviderToss => '토스 지급대행';

  @override
  String get poShowAccount => '계좌 보기';

  @override
  String get poAccountTitle => '이체 정보';

  @override
  String poAccountBody(
    String holder,
    String bank,
    String account,
    String amount,
  ) {
    return '$holder · $bank · $account\n$amount원을 위 계좌로 보낸 뒤 확인을 눌러 주세요.';
  }

  @override
  String get poConfirmPaid => '이체 완료로 표시';

  @override
  String get poMarkFailed => '실패로 표시';

  @override
  String get poReasonTitle => '실패 사유';

  @override
  String get poReasonHint => '예: 계좌 오류, 이체 취소';

  @override
  String get poSend => '토스로 지급 요청';

  @override
  String get poSync => '상태 확인';

  @override
  String get poRetry => '다시 시도';

  @override
  String get poNoPayouts => '지급 내역이 없어요';

  @override
  String poRequestedToast(String n) {
    return '지급 요청 $n건을 만들었어요';
  }

  @override
  String get poReasonRequired => '사유를 입력해 주세요';

  @override
  String get poRevealNote => '계좌 정보는 조회 기록에 남아요';

  @override
  String get poSellerAction => '판매자 등록';

  @override
  String get poSellerTitle => '토스 판매자 등록';

  @override
  String get poSellerHint => '이 파트너의 확인된 정산 계좌로 등록해요. 사업자 정보만 입력해 주세요.';

  @override
  String get poSellerIndividual => '개인';

  @override
  String get poSellerCompany => '사업자';

  @override
  String get poSellerName => '이름';

  @override
  String get poSellerRepresentative => '대표자명';

  @override
  String get poSellerRegNo => '사업자등록번호 (숫자 10자리)';

  @override
  String get poSellerEmail => '정산 이메일';

  @override
  String get poSellerPhone => '연락처';

  @override
  String get poSellerSubmit => '등록하기';

  @override
  String poSellerDone(String status) {
    return '판매자 상태: $status';
  }

  @override
  String get poCheckToss => 'Toss에서 확인하기';

  @override
  String get poCheckPending =>
      '토스 기록에서 이 송금을 찾지 못했어요. 몇 분 뒤 다시 확인하거나, 토스 상점관리자를 직접 확인해 주세요.';

  @override
  String get poNotSent => '송금되지 않았음을 확인';

  @override
  String get poNotSentTitle => '정말 송금되지 않았나요?';

  @override
  String poNotSentBody(String name, String amount) {
    return '토스가 응답하지 않거나 기록에서 찾지 못해, 이 지급이 실제로 나갔는지 자동으로 확인할 수 없어요.\n\n토스페이먼츠 상점관리자에 로그인해 지급대행 내역에서 $name 님, $amount 건을 찾아 주세요.\n\n• 내역이 없거나 \'실패\' 또는 \'취소\'로 보이면 송금되지 않은 거예요. 아래에서 확인하면 이 지급이 실패로 바뀌고 다시 보낼 수 있어요. 이 지급에 묶인 예약은 다시 보낸 결과를 토스가 알려 줄 때까지 취소할 수 없어요.\n• \'요청됨\', \'처리 중\', \'완료\'로 보이면 돈이 나갔거나 나가는 중이에요. 확인하지 말고 나중에 \'Toss에서 확인하기\'를 다시 눌러 주세요.';
  }

  @override
  String get poNotSentWarning => '잘못 확인하면 같은 정산이 파트너에게 두 번 지급될 수 있어요.';

  @override
  String get poNotSentChecked => '토스 상점관리자에서 직접 확인했어요';

  @override
  String get poNotSentConfirm => '송금되지 않음으로 표시';

  @override
  String get poNotSentDone => '실패로 표시했어요. 이제 다시 시도할 수 있어요.';

  @override
  String get cgPeakFixedScope => '정해진 가격·정기 청소에도 할증 적용';

  @override
  String get cgPeakFixedScopeHint =>
      '끄면 정해진 가격과 정기 청소는 기본 가격으로 예약돼요. 견적은 항상 할증을 보여줘요';

  @override
  String get popularServices => '인기 서비스';

  @override
  String get reviewsSeeAll => '후기 전체 보기';

  @override
  String get reviewsAllTitle => '후기';

  @override
  String get reviewsEmpty => '아직 후기가 없어요';

  @override
  String get reviewMenu => '후기 메뉴';

  @override
  String get oFlags => '기능 스위치';

  @override
  String get oFlagBooking => '예약';

  @override
  String get oFlagChat => '채팅';

  @override
  String get oFlagAi => 'AI 상담';

  @override
  String get oFlagPayments => '결제';

  @override
  String get oMaintenance => '점검 모드';

  @override
  String get oMaintenanceHint => '켜면 고객·파트너 앱이 점검 화면을 보여줘요. 콘솔은 계속 쓸 수 있어요.';

  @override
  String get oMaintenanceMessage => '점검 안내 문구';

  @override
  String get oClientErrors => '앱 오류 보고';

  @override
  String get oClientErrorsHint =>
      '웹·Windows·콘솔에서 보고된 최근 오류예요. 개인정보는 자동으로 가려져요.';

  @override
  String get oClientErrorsEmpty => '최근 오류가 없어요';

  @override
  String get oHeartbeat => '업타임 하트비트';

  @override
  String get oHeartbeatOn => '연결됨. 서버가 살아 있으면 외부에서 알려줘요.';

  @override
  String get oHeartbeatOff => '설정 필요: 개발사에 업타임 하트비트 연결을 요청하세요.';

  @override
  String get pvManage => '동의 관리';

  @override
  String get pvOptional => '선택';

  @override
  String get pvTerms => '이용약관 동의';

  @override
  String get pvPrivacy => '개인정보 수집·이용 동의';

  @override
  String get pvOverseas => '개인정보 국외 이전 동의';

  @override
  String get pvMarketing => '마케팅 정보 수신 동의';

  @override
  String get pvMarketingHint => '쿠폰과 이벤트 소식을 문자, 알림톡, 앱 푸시로 받아요. 언제든지 끌 수 있어요.';

  @override
  String get pvReconsent => '개인정보 처리방침이 바뀌었어요. 다시 확인하고 동의해 주세요.';

  @override
  String get pvSaved => '동의 내용을 저장했어요';

  @override
  String get pvExport => '내 데이터 내려받기';

  @override
  String get pvExportHint => '회원님의 정보를 JSON 형식으로 보여 드려요. 복사해서 보관할 수 있어요.';

  @override
  String get pvCopy => '복사';

  @override
  String get pvCopied => '복사했어요';

  @override
  String get pvExportFailed => '데이터를 불러오지 못했어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get prqTitle => '탈퇴·개인정보 요청';

  @override
  String get prqIntro =>
      '고객이 자료 사본을 받고 싶다거나 탈퇴를 원하면 전화번호로 찾아 처리하세요. 모든 처리는 기록에 남아요. 탈퇴는 되돌릴 수 없어요.';

  @override
  String get prqPhone => '고객 전화번호';

  @override
  String get prqFind => '찾기';

  @override
  String get prqNotFound => '이 번호로 등록된 고객이 없어요.';

  @override
  String get prqBookings => '예약 수';

  @override
  String get prqExport => '자료 사본 받기 (CSV)';

  @override
  String get prqExported => '자료 사본을 저장했어요.';

  @override
  String get prqDelete => '탈퇴 처리';

  @override
  String get prqDeleteAdminOnly => '탈퇴 처리는 관리자만 할 수 있어요.';

  @override
  String get prqDeleteAsk =>
      '고객 전화번호를 다시 입력하면 탈퇴가 처리돼요. 이름과 연락처 등 개인 정보는 지워지고, 되돌릴 수 없어요. 예약·결제 기록은 법에 따라 남아요.';

  @override
  String get prqPhoneAgain => '고객 전화번호 다시 입력';

  @override
  String get prqPhoneMismatch => '전화번호가 맞지 않아요.';

  @override
  String get prqDeleteDone => '탈퇴 처리가 끝났어요.';

  @override
  String get prqFailed => '처리하지 못했어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get prqLog => '처리 기록';

  @override
  String get prqLogEmpty => '아직 처리한 요청이 없어요.';

  @override
  String get prqKindExport => '자료 사본';

  @override
  String get prqKindDelete => '탈퇴';

  @override
  String get prqStatusDone => '완료';

  @override
  String get prqStatusFailed => '실패';

  @override
  String get prqBy => '처리한 직원';

  @override
  String get cPfTitle => '직원 프로필 · 검증';

  @override
  String get cPfTabChecklist => '검증 체크리스트';

  @override
  String get cPfTabProfile => '프로필';

  @override
  String get cPfChecklistHelp => '모든 항목을 체크해야 활동 중으로 승인할 수 있어요.';

  @override
  String get cPfItemIdentity => '신분증 확인';

  @override
  String get cPfItemTaxType => '세금 유형 확인 (사업소득·근로소득)';

  @override
  String get cPfItemExperience => '경력 확인';

  @override
  String get cPfItemEmergency => '비상연락처 확인';

  @override
  String get cPfLegacyNote => '이전에 승인된 직원이라 체크 기록이 없어요. 항목을 확인하고 저장해 주세요.';

  @override
  String get cPfIncomplete => '체크리스트를 모두 채워야 승인할 수 있어요.';

  @override
  String get cPfSaveChecklist => '체크리스트 저장';

  @override
  String get cPfApprove => '활동 중으로 승인';

  @override
  String get cPfPhoto => '사진';

  @override
  String get cPfPickPhoto => '사진 올리기';

  @override
  String get cPfBio => '소개';

  @override
  String get cPfEmployment => '고용 형태';

  @override
  String get cPfEmpFreelance => '프리랜서';

  @override
  String get cPfEmpEmployee => '직원';

  @override
  String get cPfEmpContract => '위탁';

  @override
  String get cPfEmergency => '비상연락처';

  @override
  String get cPfEmergencyHelp => '숫자와 - 만 입력해요. 암호화되어 저장되고, 열람할 때마다 기록이 남아요.';

  @override
  String get cPfHiredOn => '입사일';

  @override
  String get cPfNoDate => '입력 안 함';

  @override
  String get cPfPayee => '주민등록번호 또는 사업자등록번호';

  @override
  String get cPfPayeeHelp =>
      '지급명세서 작성에만 쓰며 암호화하여 보관해요. 파트너 동의를 받은 뒤 입력하세요. 열람할 때마다 기록이 남아요.';

  @override
  String cPfPayeeSaved(String masked) {
    return '등록됨: $masked';
  }

  @override
  String get cPfPayeeReveal => '원본 보기 (본인 인증 필요)';

  @override
  String get cPfPayeeRevealTitle => '식별번호';

  @override
  String get cPfPayeeRevealBody => '열람 기록이 남았어요. 화면을 닫은 뒤에는 다시 볼 수 없어요.';

  @override
  String get err_invalid_payee_identifier =>
      '주민등록번호(13자리) 또는 사업자등록번호(10자리)를 확인해 주세요.';

  @override
  String get cPfSaveProfile => '프로필 저장';

  @override
  String get err_checklist_incomplete => '체크리스트 항목을 모두 체크해야 승인할 수 있어요.';

  @override
  String get err_invalid_checklist => '체크리스트 항목이 올바르지 않아요. 화면을 새로고침해 주세요.';

  @override
  String get err_invalid_emergency_contact => '비상연락처는 숫자와 - 만 넣어 주세요. (30자 이내)';

  @override
  String get err_invalid_employment_type => '고용 형태를 목록에서 골라 주세요.';

  @override
  String get err_invalid_photo => '사진은 직접 올린 파일만 쓸 수 있어요. 다시 올려 주세요.';

  @override
  String get err_invalid_bio => '소개는 500자 이내로 적어 주세요.';

  @override
  String get pQualityScore => '품질 점수';

  @override
  String get pQualityNone => '아직 점수가 없어요. 일감을 진행하면 점수가 만들어져요';

  @override
  String get pQualityReadOnly => '점수는 주기적으로 다시 계산돼요. 이 화면에서는 보기만 할 수 있어요';

  @override
  String get pQualityOk => '정상';

  @override
  String get pQualityWarning => '주의 필요';

  @override
  String get pQualityPaused => '일시 중지 · 새 일감을 받을 수 없어요';

  @override
  String get pQualityOverridden => '운영팀이 중지를 풀었어요';

  @override
  String get pQualityComponents => '항목별 점수';

  @override
  String get pQualityRating => '고객 별점';

  @override
  String get pQualityCompletion => '배정 일감 완료';

  @override
  String get pQualityOnTime => '정시 도착';

  @override
  String get pQualityReliability => '취소·노쇼 관리';

  @override
  String get pQualityComplaints => '불만 관리';

  @override
  String get pQualityTips => '개선 팁';

  @override
  String get pTipImproveRating => '고객 별점을 올리려면 마무리 점검을 꼼꼼히 해 보세요';

  @override
  String get pTipCompleteAssigned => '배정받은 일감은 끝까지 완료해 주세요';

  @override
  String get pTipCheckInOnTime => '약속 시간에 맞춰 도착 체크인을 해 주세요';

  @override
  String get pTipAvoidCancellations => '취소와 노쇼를 줄여 주세요';

  @override
  String get pTipReduceComplaints => '접수된 불만을 줄여 주세요';

  @override
  String get err_quality_paused =>
      '이 파트너는 품질 점수 때문에 일감을 받을 수 없어요. 다른 파트너를 골라 주세요.';

  @override
  String get err_training_required =>
      '필수 교육을 마치지 않은 파트너예요. 교육을 끝낸 파트너를 골라 주세요.';

  @override
  String get err_no_partner_available => '지금 이 일감을 맡을 수 있는 파트너가 없어요.';

  @override
  String get err_reassign_closed => '이 일감은 지금 배정을 바꿀 수 없어요. 상태를 확인해 주세요.';

  @override
  String get cQualityScore => '품질 점수';

  @override
  String get cQualityNone => '점수 없음';

  @override
  String get cQualityOk => '정상';

  @override
  String get cQualityWarning => '주의';

  @override
  String get cQualityPaused => '배정 중지';

  @override
  String get cQualityOverridden => '중지 해제';

  @override
  String get cQualityTips => '개선 팁';

  @override
  String get cQualityLastCalc => '자동 계산 결과예요';

  @override
  String get qaHomeType => '집 유형';

  @override
  String get homeType_one_two_room => '원룸·투룸';

  @override
  String get homeType_apartment => '아파트';

  @override
  String get homeType_villa_house => '빌라·주택';

  @override
  String get qaCleaningType => '청소 종류';

  @override
  String get qaLuggage => '짐 상태';

  @override
  String get qaLayout => '집 구조';

  @override
  String get qaFloor => '층수';

  @override
  String get qaFloorLow => '1~2층';

  @override
  String get qaFloorHigh => '3층 이상';

  @override
  String get quoteUnknown => '미입력';

  @override
  String get qaPeak => '주말·공휴일·저녁 할증';

  @override
  String get previewRequestCard => '예약 요청 카드';

  @override
  String previewQuoteCard(String amount) {
    return '견적 카드 · $amount';
  }

  @override
  String get nameNone => '이름 없음';

  @override
  String get qaTotal => '합계';

  @override
  String get qaVat => '부가세 10%';

  @override
  String get quoteSizeTitle => '선택한 구조와 저장된 평수가 달라요';

  @override
  String quoteSizeBody(String size, String layout) {
    return '이 주소는 $size이라 $layout 구조와 맞지 않을 수 있어요.';
  }

  @override
  String get quoteSizeChangeLayout => '구조 바꾸기';

  @override
  String get quoteSizeChangeSize => '평수 고치기';

  @override
  String partnerAppTitle(String brand) {
    return '$brand 파트너';
  }

  @override
  String get rbLegalOpenWeb => '웹 페이지로 보기';

  @override
  String get cRbNameEn => '영문 이름';

  @override
  String get cRbShortName =>
      '짧은 이름 (12자 이내: 문자 맨 앞 [ ] 안의 이름, 결제 이름(○○ 예약금)·알림 채널 이름, 홈 화면 이름)';

  @override
  String get cRbTagline => '한 줄 소개';

  @override
  String get cRbTaglineEn => '영문 한 줄 소개';

  @override
  String get cRbPrivacyEmail => '개인정보 문의 이메일';

  @override
  String get cRbLetterMark => '글자 로고 만들기';

  @override
  String get cRbNoLogoWarn =>
      '로고가 없어서 기본 로고가 보여요. 로고를 올리거나 이름 첫 글자로 글자 로고를 만드세요.';

  @override
  String get cRbPreviewTitle => '이렇게 보여요';

  @override
  String get cRbPreviewBody => '저장하면 이 이미지들을 올리고 모든 화면에 바로 적용해요.';

  @override
  String get cRbSlotFavicon => '브라우저 탭';

  @override
  String get cRbSlotAppIcon => '앱 아이콘';

  @override
  String get cRbSlotMaskable => '홈 화면 아이콘';

  @override
  String get cRbSlotShare => '공유 카드';

  @override
  String get cRbMaking => '이미지를 만들고 있어요';

  @override
  String cRbUploading(String done, String total) {
    return '이미지 올리는 중 ($done/$total)';
  }

  @override
  String get cRbDeriveFailed => '로고로 이미지를 만들지 못했어요. 다른 PNG나 JPG 파일로 해 보세요.';

  @override
  String get cRbAppliedTitle => '저장했어요. 이렇게 적용돼요';

  @override
  String get cRbAppliedList =>
      '· 바로: 문자·알림톡·결제 이름, 검색 페이지\n· 다음에 열 때: 홈페이지·약관 페이지, 아이콘, 공유 이미지, 예전 버전 앱\n· 다음 요청 때: 웹 앱과 이번 버전 이후 앱 (고객·파트너·관리)\n· 스토어 빌드 후: 앱 이름·아이콘·앱 ID (스토어 앱 빌드 카드)\n· 직접 바꿔야 해요: PG 가맹점 이름, 카카오 채널 이름, 스토어 등록 정보';

  @override
  String get cRbStoreTitle => '스토어 앱 빌드';

  @override
  String get cRbStoreBody => '앱 이름·아이콘·앱 ID·네이버 로그인 주소는 스토어에 새 빌드를 올려야 바뀌어요.';

  @override
  String get cRbStoreNone => '마지막 빌드 이후 바뀐 것이 없어요';

  @override
  String cRbStoreChanged(String items) {
    return '마지막 빌드 이후 바뀐 것: $items';
  }

  @override
  String get cRbStoreItemName => '이름';

  @override
  String get cRbStoreItemIcon => '아이콘';

  @override
  String get cRbStoreItemColor => '색';

  @override
  String get cRbStoreItemAppIds => '앱 ID';

  @override
  String get cRbStoreItemDomain => '도메인';

  @override
  String get cRbStoreBuildUrl => '빌드 페이지 주소';

  @override
  String get cRbStoreOpen => '빌드 페이지 열기';

  @override
  String get cRbStoreAck => '빌드했어요';

  @override
  String get cRbStoreAcked => '빌드했다고 기록했어요';

  @override
  String cRbStoreLastAck(String date) {
    return '마지막 빌드 기록: $date';
  }

  @override
  String get cRbStoreBuildTimeTitle => '새 빌드를 올려야 바뀌는 것';

  @override
  String get cRbStoreBuildTimeList =>
      '· 앱 ID (새 ID는 새 스토어 앱이에요)\n· 홈 화면 이름, 앱 아이콘, 시작 화면\n· 스토어 등록 문구, 스크린샷, 개인정보 주소\n· 서명 키와 애플 팀\n· Firebase 설정 파일 (콘솔의 FCM 키와 같은 프로젝트)\n· 카카오·네이버·구글 앱 키\n· 앱 링크 주소 (네이버 로그인)\n· 처음 접속하는 서버 주소 (이후 이동은 앱이 알아서 따라가요)\n· 처음 열 때 잠깐 보이는 기본 브랜드\n· 앱에 들어 있는 언어';

  @override
  String get cRbStoreOutsideTitle => '다른 곳에서 직접 바꿔야 하는 것';

  @override
  String get cRbStoreOutsideList =>
      '· 카드 명세서의 가맹점 이름 (포트원·토스)\n· 카카오 채널 이름과 알림톡 문구 (카카오 승인)\n· 문자 발신번호 등록\n· 소셜 로그인 동의 화면의 앱 이름\n· 스토어 등록 이름';

  @override
  String get cRbDomainTitle => '도메인';

  @override
  String cRbDomainCurrent(String host) {
    return '지금 주소: $host';
  }

  @override
  String get cRbDomainAliases => '예전 주소 (계속 연결돼요)';

  @override
  String get cRbDomainChange => '도메인 바꾸기';

  @override
  String get cRbDomainNew => '새 도메인 (예: example.co.kr)';

  @override
  String get cRbDomainInvalid =>
      '도메인 형식이 아니거나 지금 주소와 같아요. https:// 없이 example.co.kr 처럼 넣어 주세요. 한글 도메인은 xn--로 시작하는 주소로 넣어 주세요';

  @override
  String get cRbDomainCheck => 'DNS 확인';

  @override
  String get cRbDomainChecking => 'DNS를 확인하고 있어요';

  @override
  String cRbDomainDnsOk(String ip) {
    return 'A 레코드가 이 서버($ip)를 가리켜요';
  }

  @override
  String cRbDomainDnsBad(String ip, String found) {
    return 'A 레코드를 이 서버 IP $ip로 바꿔 주세요. 지금 값: $found';
  }

  @override
  String get cRbDomainDnsAaaa => 'AAAA 레코드가 다른 곳을 가리켜요. 지우거나 이 서버 주소로 바꿔 주세요.';

  @override
  String get cRbDomainDnsNone => '없음';

  @override
  String get cRbDomainWhatTitle => '무엇이 바뀌나요';

  @override
  String get cRbDomainWhatList =>
      '· 홈페이지와 웹 앱 주소가 새 도메인으로 옮겨가요\n· 서비스가 30초쯤 멈춰요\n· 설치된 앱은 예전 주소로 계속 작동해요. 다음 스토어 빌드부터 나오는 앱은 다음 실행 때 새 주소로 자동으로 옮겨가요\n· 바깥 서비스(결제·로그인·검색)에 새 주소를 넣어야 해요. 옮긴 뒤 목록을 보여 드려요\n· 예전 주소는 직접 닫을 때까지 계속 연결돼요\n· 웹에서는 새 주소에서 다시 로그인해야 해요';

  @override
  String get cRbDomainApply => '바꾸기';

  @override
  String get cRbDomainRunning => '바꾸는 중이에요. 서비스가 30초쯤 멈춰요.';

  @override
  String cRbDomainDone(String domain) {
    return '$domain(으)로 바꿨어요';
  }

  @override
  String get cRbDomainOpenNew => '새 주소로 열기';

  @override
  String cRbDomainRolledBack(String reason) {
    return '되돌렸어요: $reason';
  }

  @override
  String cRbDomainRejected(String reason) {
    return '서버가 거절했어요: $reason';
  }

  @override
  String cRbDomainFailed(String reason) {
    return '바꾸지 못했어요: $reason';
  }

  @override
  String get cRbDomainOldAgent =>
      '서버 프로그램이 예전 버전이에요. 설치 명령을 한 번 다시 실행한 뒤 바꿔 주세요 (클라우드 콘솔의 브라우저 SSH에서, 설치 안내서 00번 명령. 데이터는 그대로예요).';

  @override
  String get cRbDomainNoReason => '이유를 받지 못했어요';

  @override
  String get cRbDomainRetire => '닫기';

  @override
  String cRbRetireTitle(String host) {
    return '$host 닫기';
  }

  @override
  String cRbRetireBody(String customer, String partner) {
    return '닫으면 이 주소로 접속하는 앱이 더는 연결되지 않아요. 지금 최소 앱 버전: 고객 $customer, 파트너 $partner.';
  }

  @override
  String get cRbRetireConfirm => '새 주소로 만든 스토어 앱이 나왔고 최소 앱 버전을 올렸어요';

  @override
  String get cRbRetired => '예전 주소를 닫았어요';

  @override
  String get cRbApprovalTitle => '서버 승인 코드';

  @override
  String get cRbApprovalBody => '인증 앱의 서버 승인 코드 6자리를 넣으세요. 사장님 코드와 달라요.';

  @override
  String get cRbApprovalNoSummary =>
      '서버가 쓴 작업 내용을 읽지 못했거나 입력한 도메인과 달라요. 승인하지 마세요.';

  @override
  String get cRbApprovalEnter => '승인 코드 넣기';

  @override
  String get cRbChecklistTitle => '옮긴 뒤 할 일';

  @override
  String get cRbChecklistHint => '바깥 서비스마다 새 값을 복사해 넣고 체크하세요.';

  @override
  String get cRbCheck_portone_webhook => '포트원 콘솔 → 웹훅 주소';

  @override
  String get cRbCheck_toss_payments_webhook => '토스페이먼츠 개발자센터 → 웹훅';

  @override
  String get cRbCheck_toss_payouts_webhook => '토스 지급대행 웹훅';

  @override
  String get cRbCheck_pg_site_url => 'PG 계약의 사이트 주소 (다시 심사할 수 있어요)';

  @override
  String get cRbCheck_naver_callback =>
      '네이버 개발자센터 → Callback URL 추가 (예전 앱이 있는 동안 예전 값도 두세요)';

  @override
  String get cRbCheck_naver_service_url => '네이버 개발자센터 → 서비스 URL';

  @override
  String get cRbCheck_kakao_site_domain => '카카오 개발자센터 → 플랫폼 → Web (등록했다면)';

  @override
  String get cRbCheck_google_consent =>
      'Google Cloud 동의 화면: 홈페이지·개인정보 주소 (설정했다면)';

  @override
  String get cRbCheck_search_console =>
      'Google Search Console: 새 속성, 인증 코드는 사업자 정보에';

  @override
  String get cRbCheck_naver_search_advisor =>
      '네이버 서치어드바이저: 새 사이트, 인증 코드는 사업자 정보에';

  @override
  String get cRbCheck_apple_notifications =>
      'Apple Developer → Sign in with Apple → 서버 알림 주소 (설정했다면)';

  @override
  String get cRbCheck_app_store_urls => 'App Store Connect: 지원·개인정보·계정 삭제 주소';

  @override
  String get cRbCheck_play_urls => 'Play Console: 개인정보·계정 삭제 주소';

  @override
  String get cRbCheck_ms_store_urls =>
      'Microsoft Partner Center: 개인정보·계정 삭제 주소';

  @override
  String get cRbCheck_github_store_vars => 'GitHub store 환경 변수, 그다음 스토어 빌드';

  @override
  String get cRbCheck_alimtalk_links => '웹 링크 버튼이 있는 알림톡 템플릿 (다시 승인 받아야 해요)';

  @override
  String get cRbCheck_dns_keep_old => '예전 A/AAAA 레코드는 닫을 때까지 두고, www.새도메인 추가';

  @override
  String get cRbCheck_version_floor => '새 스토어 앱이 나온 뒤: 사업자 정보에서 최소 앱 버전 올리기';

  @override
  String cRbServerMoved(String base) {
    return '서버 주소가 $base(으)로 바뀌었어요. 이 앱의 서버 주소도 바꿔 주세요.';
  }

  @override
  String get cRbServerMovedAction => '서버 주소 바꾸기';

  @override
  String get cRbHostTitle => '서버 설정';

  @override
  String get cRbChannel => '업데이트 채널';

  @override
  String get cRbChannelStable => '안정';

  @override
  String get cRbChannelBeta => '베타';

  @override
  String get cRbSchedule => '자동 업데이트';

  @override
  String get cRbOff => '끄기';

  @override
  String get cRbDays => '월,화,수,목,금,토,일';

  @override
  String get cRbTime => '시각 (HH:MM)';

  @override
  String get cRbInvalidTime => 'HH:MM 형식으로 넣어 주세요';

  @override
  String get cRbApply => '적용';

  @override
  String get cRbBackupNow => '지금 백업';

  @override
  String get cRbRestart => '서비스 다시 시작';

  @override
  String get cRbRestartConfirm => '서비스를 다시 시작할까요? 1분쯤 접속이 끊겨요.';

  @override
  String get cRbSkipUpdate => '다음 자동 업데이트 건너뛰기';

  @override
  String get cRbJobQueued => '요청했어요. 최근 서버 작업에서 볼 수 있어요';

  @override
  String get cRbHeartbeatUrl => '하트비트 주소 (https://...)';

  @override
  String get cRbHeartbeatInvalid => 'https:// 로 시작하고 = 이 없는 주소를 넣어 주세요';

  @override
  String get cRbHeartbeatOff => '설정 필요: 업타임 서비스에서 받은 하트비트 주소를 넣고 저장하세요.';

  @override
  String get cRbKindStatusRefresh => '상태 새로고침';

  @override
  String get cRbKindBackupNow => '지금 백업';

  @override
  String get cRbKindUpdateSkip => '업데이트 건너뛰기';

  @override
  String get cRbKindChannel => '업데이트 채널';

  @override
  String get cRbKindRestart => '다시 시작';

  @override
  String get cRbKindSchedule => '자동 업데이트 일정';

  @override
  String get cRbKindHeartbeat => '하트비트';

  @override
  String get cRbKindDomainCheck => 'DNS 확인';

  @override
  String get cRbKindDomainSet => '도메인 바꾸기';

  @override
  String get cRbKindEnroll => '승인 코드 등록';

  @override
  String get cRbStateAwaiting => '승인 코드를 기다려요';

  @override
  String get cRbStateRejected => '거절됨';

  @override
  String get cRbEnrollTitle => '서버 승인 코드';

  @override
  String get cRbEnrollBody =>
      '도메인 바꾸기 같은 큰 작업은 서버가 이 두 번째 코드를 직접 확인해요. 인증 앱에 한 번만 등록하세요.';

  @override
  String get cRbEnrollStart => '등록하기';

  @override
  String get cRbEnrollWaiting => '서버가 코드를 만들고 있어요';

  @override
  String get cRbEnrollSecret => '설정 키';

  @override
  String get cRbEnrollUri => '인증 앱 주소';

  @override
  String get cRbEnrollDone => '인증 앱에 추가했으면 끝이에요. 이 화면을 떠나면 다시 볼 수 없어요.';

  @override
  String cRbEnrollFailed(String reason) {
    return '등록하지 못했어요: $reason';
  }

  @override
  String get cRbPayoutSwitch => '토스 지급대행 켜기';

  @override
  String get cRbPayoutSwitchHint =>
      '켜면 정산금이 토스 지급대행으로 파트너 계좌에 나가요. 바꿀 때마다 사장님 코드가 필요해요.';

  @override
  String get cRbPayoutOn => '토스 지급대행을 켰어요';

  @override
  String get cRbPayoutOff => '토스 지급대행을 껐어요';

  @override
  String get cRbHoursTitle => '영업시간';

  @override
  String get cRbHoursHint => 'AI 상담이 영업시간이 아니라고 안내할 때 써요.';

  @override
  String get cRbHoursOpen => '여는 시각 (HH:MM)';

  @override
  String get cRbHoursClose => '닫는 시각 (HH:MM)';

  @override
  String get cRbHoursInvalid => '요일을 하나 이상 고르고, 닫는 시각을 여는 시각보다 늦게 넣어 주세요.';

  @override
  String get cRbAndroidPackages => '안드로이드 패키지 이름 (한 줄에 하나)';

  @override
  String get cRbIosBundles => 'iOS 번들 ID (한 줄에 하나)';

  @override
  String get cRbAppIdsHint =>
      '비워 두면 기본 앱 ID를 써요. 바꾸면 스토어 빌드에도 같은 값을 넣고, 설정 > 애플 로그인의 번들 ID와 카카오·네이버·Google 콘솔의 패키지·번들 ID(키 해시)도 새 값으로 등록하세요. 안 하면 그 로그인이 막혀요.';

  @override
  String get rnwTitle => '갱신 일정';

  @override
  String get rnwIntro =>
      '도메인, 호스팅, 앱 스토어와 문자 계정의 갱신 날짜를 적어 두세요. 기한 30일 전과 7일 전에 휴대폰으로 문자를 보내 드려요.';

  @override
  String get rnwAdd => '갱신 항목 추가';

  @override
  String get rnwEmpty => '아직 등록한 갱신 항목이 없어요.';

  @override
  String get rnwLoadFailed => '목록을 불러오지 못했어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get rnwName => '이름 (예: myshop.co.kr)';

  @override
  String get rnwNameError => '이름은 1~80자로 적어 주세요.';

  @override
  String get rnwKind => '종류';

  @override
  String get rnwDate => '갱신 기한';

  @override
  String get rnwPickDate => '날짜 고르기';

  @override
  String get rnwDateError => '갱신 기한 날짜를 골라 주세요.';

  @override
  String get rnwKindDomain => '도메인';

  @override
  String get rnwKindDomainAlias => '예전 도메인 (별칭)';

  @override
  String get rnwKindHosting => '호스팅 (서버 비용)';

  @override
  String get rnwKindApple => 'Apple 개발자 계정';

  @override
  String get rnwKindSolapi => '문자 발송 서비스 (Solapi)';

  @override
  String get rnwKindStorage => '외부 백업 저장소';

  @override
  String get rnwKindOther => '기타';

  @override
  String get rnwKindKeysTest => '비밀 키 사본 확인';

  @override
  String get rnwKeysNote => '마지막 시험 업로드에 성공한 날부터 1년이 기한이에요. 날짜는 자동으로 정해져요.';

  @override
  String rnwDaysLeft(String n) {
    return '$n일 남음';
  }

  @override
  String get rnwToday => '오늘이 기한이에요';

  @override
  String get rnwOverdue => '기한이 지났어요';

  @override
  String get rnwSmsNote =>
      '기한 30일 전과 7일 전에 문자가 가요. 날짜를 바꾸면 새 기한 기준으로 다시 알려 드려요.';

  @override
  String get rnwEdit => '수정';

  @override
  String get rnwDelete => '삭제';

  @override
  String get rnwDeleteAsk => '이 항목을 목록에서 지워요. 이 항목의 문자 알림도 더 오지 않아요.';

  @override
  String get rnwSave => '저장';

  @override
  String get rnwCancel => '취소';

  @override
  String get rnwSaved => '저장했어요.';

  @override
  String get rnwDeleted => '삭제했어요.';

  @override
  String get rnwFailed => '저장하지 못했어요. 입력을 확인하고 다시 시도해 주세요.';

  @override
  String get cSetupColorContrast =>
      '이 색 위의 흰 글자가 잘 안 보여요. 저장해도 앱에는 적용되지 않아요. 조금 더 진한 색을 고르세요.';

  @override
  String get safetyEmergency => '긴급 연락처';

  @override
  String get emergencyPolice => '112 경찰·응급';

  @override
  String get emergencyFire => '119 소방·구급';

  @override
  String get emergencyShop => '고객센터';

  @override
  String get caseReportAction => '문제 신고하기';

  @override
  String get caseReportTitle => '어떤 문제가 있었나요?';

  @override
  String get caseKindDamage => '파손';

  @override
  String get caseKindLoss => '분실';

  @override
  String get caseKindComplaint => '불만·서비스 문제';

  @override
  String get caseKindNoShow => '청소팀이 오지 않았어요';

  @override
  String get caseKindSafety => '안전 문제';

  @override
  String get caseKindPayment => '결제 이의';

  @override
  String get caseSummaryHint => '자세히 적어 주세요 (300자 이내)';

  @override
  String get caseSubmit => '접수하기';

  @override
  String get caseSubmitted => '접수했어요. 담당자가 24시간 안에 확인할게요.';

  @override
  String get caseFailed => '접수하지 못했어요. 다시 시도해 주세요.';

  @override
  String get checkInAction => '도착 체크인';

  @override
  String get checkOutAction => '작업 완료 체크아웃';

  @override
  String checkedInAt(String time) {
    return '도착 $time';
  }

  @override
  String checkedOutAt(String time) {
    return '종료 $time';
  }

  @override
  String get entryCodeAction => '출입 비밀번호 보기';

  @override
  String get entryCodeTitle => '출입 비밀번호';

  @override
  String get entryCodeNotToday => '방문 당일에만 볼 수 있어요';

  @override
  String get entryCodeEmpty => '등록된 비밀번호가 없어요';

  @override
  String get actionFailed => '처리하지 못했어요. 다시 시도해 주세요.';

  @override
  String get consoleCasesTitle => '사건 접수함';

  @override
  String get consoleCasesEmpty => '열린 사건이 없어요';

  @override
  String get caseOverdue => '기한 초과';

  @override
  String get caseStatusOpen => '접수';

  @override
  String get caseStatusInvestigating => '조사 중';

  @override
  String get caseStatusResolved => '해결';

  @override
  String get caseStatusRejected => '기각';

  @override
  String get caseReassign => '기사 재배정';

  @override
  String get caseRefund => '환불';

  @override
  String get caseHold => '정산 보류';

  @override
  String get caseNoteHint => '내부 메모';

  @override
  String get caseSave => '저장';

  @override
  String get err_schedule_overlap => '이 시간에 이미 다른 일정이 있어요';

  @override
  String get servicePhotoSlot => '서비스 대표 사진 자리';

  @override
  String get rulesTab => '운영 규칙';

  @override
  String get rulesIntro =>
      '여기서 바꾼 값은 바로 적용되거나 서버를 다시 시작할 때 적용돼요. 값을 비워 두면 처음 설정값으로 돌아가요.';

  @override
  String get rulesGroupBusiness => '사업장 한도';

  @override
  String get rulesGroupMarketing => '광고 발송';

  @override
  String get rulesGroupPoints => '포인트';

  @override
  String get rulesGroupQuality => '파트너 품질';

  @override
  String get rulesGroupOps => '서버·알림 기준';

  @override
  String get rulesRange => '입력 가능 범위';

  @override
  String get rulesSource => '현재 값 출처';

  @override
  String get rulesSourceDb => '직접 바꾼 값';

  @override
  String get rulesSourceEnv => '설치 시 설정값';

  @override
  String get rulesSourceDefault => '기본값';

  @override
  String get rulesTightenDown => '기본값보다 낮게만 바꿀 수 있어요';

  @override
  String get rulesTightenUp => '기본값보다 높게만 바꿀 수 있어요';

  @override
  String get rulesApplyInstant => '바로 적용';

  @override
  String get rulesApplyRebuild => '서버를 다시 시작해야 적용돼요';

  @override
  String get rulesReadOnly => '여기서는 바꿀 수 없어요 (개발자에게 문의)';

  @override
  String get rulesReset => '기본값으로';

  @override
  String get rulesSave => '저장';

  @override
  String get rulesSaved => '저장했어요';

  @override
  String get rulesNoChanges => '바뀐 값이 없어요';

  @override
  String get rulesInvalid => '입력한 값을 확인해 주세요';

  @override
  String get rulePointsAdjustMax => '포인트 한 번에 지급·차감할 최대 점수';

  @override
  String get ruleUploadDailyQuota => '하루 사진 업로드 한도 (장)';

  @override
  String get ruleMaxOpenQuoteRequests => '동시에 열 수 있는 견적 요청 수';

  @override
  String get ruleMaxThreadsPerDay => '하루 고객 대화방 개설 한도';

  @override
  String get ruleReviewReportThreshold => '후기 신고 몇 명이면 숨길지';

  @override
  String get ruleNoshowGraceMinutes => '노쇼 판정 대기 시간 (분)';

  @override
  String get ruleAiChatRetentionDays => 'AI 상담 기록 보관 기간 (일)';

  @override
  String get ruleUploadOrphanDays => '연결 없는 사진 삭제 기간 (일)';

  @override
  String get ruleReconcileIntervalSecs => '결제 대사 주기 (초)';

  @override
  String get ruleFreqCapPerWeek => '고객 한 명에게 일주일 최대 광고 수';

  @override
  String get ruleNudgeRebookDays => '재예약 안내 발송 (방문 후 일수)';

  @override
  String get ruleQualityWindowDays => '품질 점수 집계 기간 (일)';

  @override
  String get ruleQualityOnTimeGraceMin => '정시 도착 허용 시간 (분)';

  @override
  String get ruleTrainingGateEnabled => '파트너 교육 완료 전 일감 수락 막기';

  @override
  String get ruleBackupStaleHours => '백업이 이 시간 넘게 없으면 빨간불 (시간)';

  @override
  String get ruleBackupLateHours => '백업이 이 시간 넘게 없으면 노란불 (시간)';

  @override
  String get ruleDiskLowPct => '디스크 여유가 이 비율 아래면 빨간불 (%)';

  @override
  String get ruleDiskWarnPct => '디스크 여유가 이 비율 아래면 노란불 (%)';

  @override
  String get ruleUnassignedAlertHours => '기사님 미배정 예약 알림 기준 (시간)';

  @override
  String get ruleSameDayCancelAlertPct => '당일 취소 비율 알림 기준 (%)';

  @override
  String get ruleTaxDeadlineRemindDays => '부가가치세 신고 며칠 전에 알림 (일)';

  @override
  String get ruleMaintenanceOn => '점검 모드 (새 예약 막기)';

  @override
  String get ruleMaintenanceMessage => '점검 안내 문구';

  @override
  String get rulesApplyStoreManual => '앱스토어에서 직접 수정해요';

  @override
  String get rulesMaxLength => '최대 글자 수';

  @override
  String get rulesDeleteWarning =>
      '기간을 줄이면 기준보다 오래된 기록이 다음 정리 때 바로 삭제돼요. 삭제한 기록은 되돌릴 수 없어요.';

  @override
  String get rulesNoshowWarning => '노쇼 판정 대기 시간을 바꾸면 노쇼로 판정되는 기준이 바뀌어요.';

  @override
  String get err_tighten_only => '기본값을 넘는 값은 저장할 수 없어요. 기본값 쪽으로만 바꿀 수 있어요.';

  @override
  String get err_threshold_order =>
      '노란불 기준과 빨간불 기준의 순서가 맞지 않아요. 두 값을 다시 확인해 주세요.';

  @override
  String get err_read_only_setting => '이 값은 여기서 바꿀 수 없어요. 개발자에게 문의해 주세요.';

  @override
  String get cSetup => '설정';

  @override
  String get cSetupTitle => '서비스 시작 준비';

  @override
  String cSetupProgress(String done, String total) {
    return '$done/$total 완료';
  }

  @override
  String get cSetupAllDone => '모든 준비가 끝났어요!';

  @override
  String get cSetupBusiness => '사업장 정보';

  @override
  String get cSetupBusinessName => '서비스 이름';

  @override
  String get cSetupSupportPhone => '고객센터 전화';

  @override
  String get cSetupSupportEmail => '고객센터 이메일';

  @override
  String get cSetupSupportHours => '상담 시간';

  @override
  String get cSetupColor => '대표 색상';

  @override
  String get cSetupFillColor => '채움 색상';

  @override
  String get cSetupFillColorHint =>
      '버튼과 선택한 항목을 칠하는 색이에요. 비워 두면 대표 색상을 써요. 글자와 링크는 대표 색상이고, 배경 위에서 잘 읽히도록 필요하면 조금 더 진하게 보여요. 서비스 아이콘 그림의 색은 바뀌지 않아요.';

  @override
  String get cSetupFillSample => '예약하기';

  @override
  String get cSetupFillLinkSample => '링크와 글자는 대표 색상';

  @override
  String cSetupFillLabelWhite(String ratio) {
    return '버튼 글자는 흰색으로 보여요. (대비 $ratio:1)';
  }

  @override
  String cSetupFillLabelDark(String ratio) {
    return '밝은 색이라 흰 글자가 잘 안 보여서, 버튼 글자는 자동으로 진한 색이 돼요. (대비 $ratio:1)';
  }

  @override
  String get cSetupLogo => '로고 올리기';

  @override
  String get cSetupCompany => '사업자 정보 (앱·웹사이트 하단에 표시)';

  @override
  String get cSetupLegalName => '상호(법인명)';

  @override
  String get cSetupCeo => '대표자';

  @override
  String get cSetupRegNo => '사업자등록번호';

  @override
  String get cSetupMailOrderNo => '통신판매업 신고번호';

  @override
  String get cSetupAddress => '사업장 주소';

  @override
  String get cSetupPrivacyOfficer => '개인정보 보호책임자';

  @override
  String get cSetupStoreLinks => '앱 스토어 주소 (출시 후 입력하면 웹사이트 버튼이 켜져요)';

  @override
  String get cSetupCustomerApp => '고객 앱';

  @override
  String get cSetupPartnerApp => '파트너 앱';

  @override
  String get cSetupPayMethods => '결제 수단';

  @override
  String get cSetupPayMethodsHint => '고객 앱에 보여줄 결제 수단을 켜고 꺼요. 바로 적용돼요.';

  @override
  String get cPayMethodNoKey =>
      '결제 채널이 아직 연결되지 않아 고객에게 보이지 않아요. 설정 담당자에게 문의해 주세요.';

  @override
  String get cReviewTitle => '스토어 심사용 데모 계정';

  @override
  String get cReviewHint =>
      '앱 심사원은 한국 문자를 받을 수 없어요. 아래 번호와 6자리 코드를 심사 메모에 적어 주세요. 기간이 지나면 자동으로 꺼져요.';

  @override
  String get cReviewPhone => '데모 전화번호';

  @override
  String get cReviewCode => '고정 인증 코드 (숫자 6자리)';

  @override
  String cReviewActiveUntil(String date) {
    return '$date까지 사용 가능';
  }

  @override
  String get cReviewEnable => '켜기 (14일)';

  @override
  String get cReviewPhoneInUse =>
      '이미 고객, 파트너 또는 직원이 쓰는 번호예요. 아무도 쓰지 않는 번호를 넣어 주세요.';

  @override
  String get pDeleteAccountBody =>
      '팀과 개인정보가 삭제되고 되돌릴 수 없어요. 배정된 작업이 있거나 정산이 남아 있으면 먼저 마무리해 주세요.';

  @override
  String get err_has_active_jobs => '배정된 작업이 있어요. 작업을 마치거나 상담원에게 이관을 요청해 주세요.';

  @override
  String get err_pending_payouts => '아직 정산이 남아 있어요. 지급이 끝난 뒤 탈퇴할 수 있어요.';

  @override
  String get err_phone_required => '작업을 받으려면 먼저 휴대폰 번호를 인증해 주세요.';

  @override
  String get nAlerts => '알림';

  @override
  String get nEmpty => '새 알림이 없어요';

  @override
  String nUnread(String count) {
    return '안 읽은 알림 $count개';
  }

  @override
  String get pVerifyPhone => '번호 인증';

  @override
  String get mMyJobs => '내 작업';

  @override
  String get mNoJobs => '배정된 작업이 없어요. 팀장이 작업을 배정하면 여기에 보여요.';

  @override
  String mTeam(String team) {
    return '$team 팀원';
  }

  @override
  String get cSetupSave => '저장';

  @override
  String get cSetupSaved => '저장했어요';

  @override
  String get cSetupTest => '연결 확인';

  @override
  String get cSetupLockNow => '잠그기';

  @override
  String get cSetupShow => '보기';

  @override
  String get cSetupHide => '숨기기';

  @override
  String get cSetupUnlockedBadge => '잠금 해제됨';

  @override
  String get cSetupOwnerOnly => '소유자만 잠금을 풀 수 있어요';

  @override
  String get cSetupLastPassKept => '이전에 통과한 확인을 계속 쓰고 있어요';

  @override
  String get cPaymentsTitle => '결제 연결';

  @override
  String get cSetupClear => '연결 해제';

  @override
  String get cSetupConnected => '연결됨';

  @override
  String get cSetupNotConnected => '연결 안 됨';

  @override
  String get cSetupFromEnv => '서버 설정 사용 중';

  @override
  String get cSetupCheckInApp => '저장됨 · 앱에서 로그인해 확인하세요';

  @override
  String get cSetupInvalidKey => '키가 올바르지 않아요. 복사한 값을 다시 확인해 주세요';

  @override
  String get cSetupUnreachable => '서비스에 연결할 수 없어요. 잠시 후 다시 시도해 주세요';

  @override
  String get cSetupKeepValue => '저장된 값 유지 (바꿀 때만 입력)';

  @override
  String get cSetupClearSlot => '이 칸 지우기';

  @override
  String get cSetupUndoClearSlot => '지우지 않기';

  @override
  String get cSetupSlotCleared => '저장하면 이 칸의 키를 지워요';

  @override
  String get cSetupGuide => '따라 하기';

  @override
  String get cSetupOpenSite => '사이트 열기';

  @override
  String get cSetupWebhook => '웹훅 주소 (PortOne 콘솔에 붙여넣기)';

  @override
  String get cSetupTossWebhook => '웹훅 주소 (토스페이먼츠 개발자센터에 붙여넣기)';

  @override
  String get cCopied => '복사했어요';

  @override
  String get cCopy => '복사';

  @override
  String get cSetupLocked => '잠긴 카드예요. 소유자가 잠금을 풀어야 바꿀 수 있어요';

  @override
  String get cSetupLockedBadge => '잠김';

  @override
  String get cSetupUnlock => '잠금 해제 (소유자 코드)';

  @override
  String get cSetupDevMode => '테스트 모드예요. 실제 결제·문자는 나가지 않아요';

  @override
  String get cSetupOptional => '선택';

  @override
  String get cSetupModeTest => '테스트';

  @override
  String get cSetupModeLive => '실거래';

  @override
  String get cOwnerCodeTitle => '사장님 인증 코드';

  @override
  String get cOwnerCodeBody => '이 설정을 바꾸려면 인증 앱에 나온 6자리 코드를 입력하세요.';

  @override
  String get cOwnerCodeField => '6자리 인증 코드';

  @override
  String get cOwnerCodeConfirm => '확인';

  @override
  String get cOwnerCodeWrong => '인증 코드가 맞지 않아요. 앱에 지금 나온 코드를 입력해 주세요';

  @override
  String get cOwnerCodeLocked => '잘못된 코드가 여러 번 입력됐어요. 잠시 후 다시 시도해 주세요';

  @override
  String get cIntPortone => '결제 (PortOne)';

  @override
  String get cIntSolapi => '문자 · 알림톡 (Solapi)';

  @override
  String get cIntPush => '앱 푸시 알림 (Firebase)';

  @override
  String get cIntKakao => '카카오 로그인';

  @override
  String get cIntNaver => '네이버 로그인';

  @override
  String get cIntGoogle => '구글 로그인';

  @override
  String get cIntApple => '애플 로그인';

  @override
  String get cFirstRunTitle => '환영합니다! 사장님 계정을 만들어 주세요';

  @override
  String get cFirstRunBody =>
      '설치할 때 화면에 나온 12자리 설치 코드를 입력하세요. 이 계정으로 모든 설정을 관리해요.';

  @override
  String get cFirstRunCode => '설치 코드';

  @override
  String get cName => '이름';

  @override
  String get cFirstRunCreate => '계정 만들고 시작하기';

  @override
  String get cWrongSetupCode => '설치 코드가 맞지 않아요';

  @override
  String get cSetupCodeExpired =>
      '설치 코드 유효 기간(7일)이 지났어요. 설치를 도와준 개발자나 설치 담당에게 새 코드를 요청하세요';

  @override
  String get cWeakPassword => '비밀번호는 12자 이상이어야 해요';

  @override
  String get cInvalidValue => '입력값을 확인해 주세요';

  @override
  String get cSetupNothingSaved => '저장된 값이 없어요. 먼저 저장한 뒤 잠금을 풀어 주세요';

  @override
  String cSetupUnlockLeft(String minutes) {
    return '$minutes분 후 잠겨요';
  }

  @override
  String get cSetupTestApiKey => 'API 키 확인';

  @override
  String get cSetupNeedsKey => 'PortOne 채널 키나 토스페이먼츠(사용 켜짐)가 필요해요';

  @override
  String get cSetupOtherMethods => '기타 결제수단';

  @override
  String get cSlotHintCard => 'PortOne 콘솔의 채널 목록에서 일반결제(카드) 채널 키를 복사하세요';

  @override
  String get cSlotHintBilling => '정기결제(빌링키) 채널 키예요. 비워 두면 카드 채널 키를 써요';

  @override
  String get cSlotHintIdentity => '본인인증 채널 키예요. 본인인증 로그인에 쓰여요';

  @override
  String get cSlotHintCashReceipt => '현금영수증 채널 키예요. 서버에서만 쓰고 고객 앱에는 보내지 않아요';

  @override
  String get cSlotHintMethod => '이 결제수단의 채널 키를 PortOne 콘솔에서 복사하세요';

  @override
  String get cLangStepTitle => '콘솔 언어';

  @override
  String get cLangStepBody => '이 콘솔을 볼 언어예요. 나라와 상관없이 고를 수 있어요.';

  @override
  String get cCountryStepTitle => '나라';

  @override
  String get cCountryStepBody =>
      '사업하는 나라를 고르세요. 통화, 시간대, 약관과 결제 서비스가 이 나라에 맞춰져요.';

  @override
  String get cCountrySearch => '나라 검색';

  @override
  String cCountryDetected(String name) {
    return '이 서버는 $name에 있는 것 같아요. 맞는지 확인해 주세요.';
  }

  @override
  String get cCountryReviewed => '검토됨';

  @override
  String get cCountryDraft => '초안';

  @override
  String get cCountryContact => '문의해 주세요';

  @override
  String get cCountryNone => '찾는 나라가 없어요.';

  @override
  String cCountryPreviewTitle(String name) {
    return '$name에서 준비되는 것';
  }

  @override
  String get cCountryCurrency => '통화';

  @override
  String cCountryPriceSample(String price) {
    return '가격 표시 예: $price';
  }

  @override
  String get cCountryZones => '시간대';

  @override
  String get cCountryLanguages => '고객 언어';

  @override
  String get cCountryProviders => '추천 서비스';

  @override
  String get cCountryLegal => '준비되는 약관·방침';

  @override
  String get cCountryMaturity => '준비 상태';

  @override
  String get cCountryDraftWarn =>
      '이 나라 설정은 아직 검토 전이에요. 결제를 받기 전에 현지 변호사에게 확인하세요.';

  @override
  String get cCountryDraftAck => '읽었어요. 결제를 받기 전에 현지 변호사에게 확인할게요.';

  @override
  String get cCountryConfirm => '이 나라로 정하기';

  @override
  String get cCountrySaved => '나라를 정했어요.';

  @override
  String get cCountryChangeNote => '첫 실제 결제 전까지는 설정에서 나라를 바꿀 수 있어요.';

  @override
  String get cCountryDocTerms => '이용약관';

  @override
  String get cCountryDocPrivacy => '개인정보처리방침';

  @override
  String get cCountryDocLocation => '위치기반서비스 이용약관';

  @override
  String get err_site_in_preview => '아직 결제를 받을 준비 중이에요. 잠시 후 다시 시도해 주세요.';

  @override
  String get err_country_locked => '첫 실제 결제 이후에는 나라를 바꿀 수 없어요.';

  @override
  String get err_unknown_country => '선택할 수 없는 나라예요.';

  @override
  String get err_invalid_marketplace_model => '이 나라에서는 쓸 수 없는 판매 방식이에요.';

  @override
  String get err_invalid_locale => '쓸 수 없는 언어예요.';

  @override
  String get cGoLiveTitle => '사이트가 미리보기 상태예요';

  @override
  String get cGoLiveBody => '테스트 결제는 돼요. 아래를 마치면 실제 결제가 시작돼요.';

  @override
  String get cGateCountry => '나라 정하기';

  @override
  String get cGateDraft => '검토 전 나라 설정 확인하기';

  @override
  String get cGateBusiness => '사업자 정보 입력하기';

  @override
  String get cGateModel => '판매 방식 정하기';

  @override
  String get cGateKeys => '결제를 실제 결제 키로 바꾸기';

  @override
  String get cGateLegal => '약관·방침 게시하기';

  @override
  String get cGatePortoneTest => '포트원 채널이 테스트 채널이에요';

  @override
  String get sgConsentHint => '필수 항목에 동의해야 인증번호를 받을 수 있어요.';

  @override
  String get err_required_consent => '가입하려면 필수 약관에 모두 동의해 주세요';

  @override
  String get sgOverseasNote =>
      '서비스 가입에 꼭 필요한 동의예요. 동의하지 않으면 가입할 수 없어요. AI 상담을 쓰면 고객이 입력한 문장과 상담 맥락이 미국의 Anthropic, PBC에 전송되어 AI 답변을 만들어요. 가입 후에는 동의 관리에서 철회할 수 있지만, 철회하면 푸시 알림과 AI 상담을 쓸 수 없어요.';

  @override
  String get cStaffInvite => '직원 초대';

  @override
  String get cStaffInviteTitle => '직원 초대하기';

  @override
  String get cStaffInviteBody =>
      '직원 휴대폰으로 인증번호를 보내요. 직원은 이 번호로 24시간 안에 비밀번호를 정하면 돼요.';

  @override
  String get cStaffPhone => '휴대폰 번호';

  @override
  String get cStaffPhoneNeeded => '이 직원은 휴대폰 번호가 없어요. 번호를 입력하면 저장하고 인증번호를 보내요.';

  @override
  String get cStaffChannel => '인증번호 전달 방법';

  @override
  String get cStaffChannelSms => '문자로 보내기';

  @override
  String get cStaffChannelCopy => '직접 전달 (복사)';

  @override
  String get cStaffCodeTitle => '인증번호';

  @override
  String get cStaffCodeBody =>
      '이 번호를 직원에게 전달하세요. 한 번만 쓸 수 있고 24시간 동안 유효해요. 이 화면을 닫으면 다시 볼 수 없어요.';

  @override
  String get cStaffSentSms => '문자를 보냈어요. 직원은 24시간 안에 입력해야 해요.';

  @override
  String get cStaffInvited => '초대했어요';

  @override
  String get cStaffInvitePending => '초대 대기 중 (비밀번호 미설정)';

  @override
  String get cStaffAdminOnly => '관리자 권한은 관리자만 줄 수 있어요';

  @override
  String get cStaffInviteResend => '인증번호 다시 보내기';

  @override
  String get cStaffSendCode => '보내기';

  @override
  String get cMfaTitle => '2단계 인증';

  @override
  String get cMfaCode => '인증 앱의 6자리 코드';

  @override
  String get cMfaRecovery => '복구 코드';

  @override
  String get cMfaUseRecovery => '복구 코드 사용';

  @override
  String get cMfaUseCode => '인증 앱 코드 사용';

  @override
  String get cMfaVerify => '확인';

  @override
  String get cMfaBack => '로그인 화면으로';

  @override
  String get cMfaEnrolTitle => '2단계 인증 설정';

  @override
  String get cMfaEnrolBody =>
      '관리자는 인증 앱 사용이 필요해요. Google Authenticator, 1Password 같은 앱에 아래 키를 추가한 뒤 앱에 표시된 6자리 코드를 입력하세요.';

  @override
  String get cMfaSecret => '설정 키';

  @override
  String get cMfaLink => '설정 링크 (otpauth)';

  @override
  String get cMfaCopy => '복사';

  @override
  String get cMfaCopied => '복사했어요';

  @override
  String get cMfaConfirm => '확인하고 2단계 인증 켜기';

  @override
  String get cMfaCodesTitle => '복구 코드를 저장하세요';

  @override
  String get cMfaCodesBody => '인증 앱을 잃어버리면 각 코드를 한 번씩 쓸 수 있어요. 이 화면에서만 보여요.';

  @override
  String get cMfaDownload => '파일로 저장';

  @override
  String get cMfaSaveFailed => '이 기기에서 파일을 저장할 수 없어요. 복사해서 보관하세요.';

  @override
  String get cMfaContinue => '콘솔로 들어가기';

  @override
  String get cMfaInvalid => '코드가 맞지 않아요. 휴대폰 시간이 맞는지 확인하고 다시 입력하세요.';

  @override
  String get cMfaExpired => '로그인 시간이 지났어요. 비밀번호부터 다시 입력하세요.';

  @override
  String get cMfaLocked => '시도가 너무 많아요. 몇 분 뒤에 다시 시도하세요.';

  @override
  String get cStaffReset => '비밀번호 재설정';

  @override
  String get cStaffResetConfirm => '이 직원의 비밀번호를 재설정할까요? 모든 기기에서 로그아웃돼요.';

  @override
  String get cStaffResetTitle => '재설정 인증번호';

  @override
  String get cStaffResetBody =>
      '이 인증번호는 24시간 동안 한 번만 쓸 수 있어요. 직원이 비밀번호를 정하면 모든 기기에서 로그아웃돼요.';

  @override
  String get cStepUpTitle => '인증 앱 코드로 한 번 더 확인';

  @override
  String get cStepUpBody => '이 작업은 인증 앱의 6자리 코드가 필요해요. 확인하면 5분 동안 이어서 쓸 수 있어요.';

  @override
  String get cStepUpConfirm => '확인하고 계속';

  @override
  String get cStepUpCancel => '취소';

  @override
  String get err_stepup_required => '이 작업은 인증 앱 코드로 한 번 더 확인해야 해요.';

  @override
  String get subTitle => '정기 청소';

  @override
  String get subNew => '정기 청소 신청';

  @override
  String get subCadence => '주기';

  @override
  String get subWeekly => '매주';

  @override
  String get subBiweekly => '2주마다';

  @override
  String get subEvery4Weeks => '4주마다';

  @override
  String get subWeekday => '요일';

  @override
  String get subHour => '시작 시간';

  @override
  String subDiscountNote(String percent) {
    return '정기 청소는 방문마다 $percent% 할인돼요';
  }

  @override
  String get subChargeNote => '방문 하루 전에 등록된 카드로 결제해요';

  @override
  String get subCreate => '신청하기';

  @override
  String get subCreated => '정기 청소를 신청했어요';

  @override
  String get subNeedAddress => '방문할 주소를 먼저 등록해 주세요';

  @override
  String get subListEmpty => '아직 정기 청소가 없어요';

  @override
  String get subStatusActive => '이용 중';

  @override
  String get subStatusPaused => '일시 정지';

  @override
  String get subStatusCancelled => '해지됨';

  @override
  String subNextVisit(String date) {
    return '다음 방문 $date';
  }

  @override
  String get subPause => '일시 정지';

  @override
  String get subResume => '다시 시작';

  @override
  String get subCancelSub => '정기 청소 해지';

  @override
  String get subCancelConfirm => '앞으로의 정기 방문이 취소돼요. 이미 예약된 방문은 따로 취소해 주세요.';

  @override
  String get subSkip => '이번 방문 건너뛰기';

  @override
  String get subMove => '날짜 변경';

  @override
  String get subVisitLocked => '방문 하루 전부터는 변경할 수 없어요';

  @override
  String get subPausedPayment => '결제가 계속 실패해 멈췄어요. 카드를 바꾼 뒤 다시 시작해 주세요.';

  @override
  String get subStatePlanned => '예정';

  @override
  String get subStateBooked => '예약됨';

  @override
  String get subStateSkipped => '건너뜀';

  @override
  String get subStateMissed => '놓침';

  @override
  String get pSubsTitle => '정기 고객';

  @override
  String get pSubsEmpty => '정기 고객이 아직 없어요';

  @override
  String get cSubsTitle => '정기 청소 구독';

  @override
  String get cSubsEdit => '고객 대신 수정';

  @override
  String get cMrr => '월 반복 매출 (MRR)';

  @override
  String get cChurn => '해지율';

  @override
  String get cActiveSubs => '이용 중 구독';

  @override
  String get cRecognized => '기간 인식 매출';

  @override
  String get cSubsLoadFailed => '구독 목록을 불러오지 못했어요';

  @override
  String get tTaxSection => '세무';

  @override
  String tVatQuarter(String q) {
    return '$q분기 부가세 CSV';
  }

  @override
  String get tVatYear => '연도';

  @override
  String get tExportWithholding => '지급명세서 CSV';

  @override
  String get tExportTaxInvoices => '세금계산서 업로드 CSV';

  @override
  String get tReExport => '다시 내보내기';

  @override
  String get tReExportTitle => '다시 내보내기';

  @override
  String get tReExportConfirm =>
      '이미 내보낸 세금계산서 요청을 같은 파일로 다시 받아요. 파일을 잃어버렸거나 손상됐을 때만 사용하세요.';

  @override
  String get tTaxLayoutNote => '홈택스 실제 양식과 대조한 뒤 올려주세요. 열 구성은 아직 확인되지 않았어요.';

  @override
  String get tCashReceipts => '현금영수증';

  @override
  String get tCashIssued => '발급 완료';

  @override
  String get tCashFailed => '발급 실패';

  @override
  String get tCashPending => '대기';

  @override
  String get tCashCancelled => '취소됨';

  @override
  String get tReissue => '재발급';

  @override
  String get tTaxInvoices => '세금계산서';

  @override
  String get tApprovalNumber => '승인번호';

  @override
  String get tIssuedOn => '발행일';

  @override
  String get tMarkIssued => '발행 완료 표시';

  @override
  String get tQueueEmpty => '대기 중인 요청이 없어요';

  @override
  String get tWithholdingLabel => '원천징수';

  @override
  String get tGrossAmount => '지급총액';

  @override
  String get tIncomeTax => '소득세';

  @override
  String get tLocalTax => '지방소득세';

  @override
  String get tNetAmount => '실지급액';

  @override
  String get tNoWithholding => '원천징수 없음 (사업자 등록)';

  @override
  String get tEstWithholding => '예상 원천징수 (미지급분 기준)';

  @override
  String get tReceiptOptions => '영수증 선택';

  @override
  String get tWantCashReceipt => '현금영수증 받기';

  @override
  String get tCashForIncome => '소득공제용 (휴대폰 번호)';

  @override
  String get tCashForBusiness => '지출증빙용 (사업자번호)';

  @override
  String get tWantTaxInvoice => '세금계산서 받기 (사업자)';

  @override
  String get tPhoneForReceipt => '휴대폰 번호';

  @override
  String get tBusinessNumber => '사업자등록번호';

  @override
  String get tCompanyName => '상호';

  @override
  String get tRepresentative => '대표자';

  @override
  String get tInvoiceEmail => '세금계산서 받을 이메일';

  @override
  String get tReceiptSave => '저장하고 결제';

  @override
  String get tReceiptSaveFailed => '영수증 정보를 저장하지 못했어요';

  @override
  String get tTaxType => '세무 유형';

  @override
  String get tTaxFreelancer => '프리랜서 (원천징수)';

  @override
  String get tTaxBusiness => '사업자 등록 (원천징수 없음)';

  @override
  String get tReceiptSettings => '영수증 설정';

  @override
  String get cIntTossPayments => '결제 (토스페이먼츠)';

  @override
  String cSetupGatewayLive(String name) {
    return '결제를 받는 곳: $name';
  }

  @override
  String get cSetupGatewayNone =>
      '지금 결제를 받는 곳이 없어요. PortOne이나 토스페이먼츠를 설정하거나, 토스페이먼츠의 사용을 켜세요.';

  @override
  String cPayMethodGateway(String name) {
    return '결제사: $name';
  }

  @override
  String get cSetupGatewayTestKeys => '(테스트 키: 실제 돈이 오가지 않아요)';

  @override
  String get cSetupBillingInvalidKey =>
      '자동결제(빌링) 키가 올바르지 않아요. 빌링 MID의 키를 확인해 주세요';

  @override
  String get err_invalid_client_key =>
      '클라이언트 키는 test_ck_ 또는 live_ck_로 시작해야 해요.';

  @override
  String get err_gateway_in_use =>
      '이 결제사에 진행 중인 결제, 저장된 카드나 남은 환불이 있어 연결을 끊을 수 없어요. 새 결제만 멈추려면 토스페이먼츠는 사용을 끄고, PortOne은 채널 키 칸을 지우세요.';

  @override
  String get err_key_mode_mismatch =>
      '테스트 키와 라이브 키를 섞을 수 없어요. 같은 종류의 키를 넣어 주세요.';

  @override
  String get reviewRuleLine => '욕설, 개인정보, 허위·광고 내용은 금지되며 신고된 후기는 숨겨집니다.';

  @override
  String get reportAction => '신고';

  @override
  String get reportSheetTitle => '이 후기를 신고할까요?';

  @override
  String get reportReasonSpam => '광고·스팸';

  @override
  String get reportReasonOffensive => '욕설·혐오 표현';

  @override
  String get reportReasonPersonal => '개인정보 포함';

  @override
  String get reportReasonOther => '기타';

  @override
  String get reportNoteHint => '자세한 내용 (선택, 300자 이내)';

  @override
  String get reportSubmit => '신고하기';

  @override
  String get reportThanks => '신고해 주셔서 감사해요. 운영팀이 확인할게요.';

  @override
  String get reportAlready => '이미 신고한 후기예요';

  @override
  String get reportFailed => '신고하지 못했어요. 다시 시도해 주세요.';

  @override
  String get reviewBlocked => '후기 작성이 제한된 계정이에요. 고객센터에 문의해 주세요.';

  @override
  String get modTitle => '후기 신고 관리';

  @override
  String get modEmpty => '대기 중인 신고가 없어요';

  @override
  String modReports(String count) {
    return '신고 $count건';
  }

  @override
  String get modKeep => '유지';

  @override
  String get modHide => '숨기기';

  @override
  String get modDelete => '삭제';

  @override
  String get modBlockAuthor => '작성자 후기 제한';

  @override
  String get modUnblockAuthor => '제한 해제';

  @override
  String get modDone => '처리했어요';

  @override
  String get modFailed => '처리하지 못했어요. 다시 시도해 주세요.';

  @override
  String get modHidden => '숨겨진 후기';

  @override
  String uUpdateBanner(String version) {
    return '새 버전 $version이 나왔어요';
  }

  @override
  String get uUpdateNow => '업데이트';

  @override
  String get uUpdateLater => '나중에';

  @override
  String get uUpdateRequiredTitle => '새 버전이 필요해요';

  @override
  String get uUpdateRequiredBody =>
      '이 버전은 더 이상 쓸 수 없어요. 스토어에서 최신 버전으로 업데이트해 주세요.';

  @override
  String get uUpdateStore => '스토어에서 업데이트';

  @override
  String get uUpdateStoreMissing => '업데이트 주소를 준비 중이에요. 잠시 후 다시 열어 주세요.';

  @override
  String uCurrentVersion(String version) {
    return '현재 버전 $version';
  }

  @override
  String get uAppVersionTitle => '앱 버전 관리';

  @override
  String get uAppVersionHint =>
      '최소 버전보다 낮은 앱은 업데이트 화면에서 멈춰요. 최신 버전보다 낮으면 안내 배너가 떠요. 형식: 1.2.0';

  @override
  String get uMinVersion => '최소 버전';

  @override
  String get uLatestVersion => '최신 버전';

  @override
  String get walletTitle => '포인트 지갑';

  @override
  String get walletBalance => '사용 가능한 포인트';

  @override
  String walletPoints(String count) {
    return '$count P';
  }

  @override
  String walletExpiring(String days, String count) {
    return '$days일 안에 $count P가 사라져요';
  }

  @override
  String get walletOff => '포인트 적립은 아직 열리지 않았어요';

  @override
  String get walletEmpty => '아직 포인트 내역이 없어요';

  @override
  String get walletHistory => '최근 내역';

  @override
  String get walletKindEarn => '예약 적립';

  @override
  String get walletKindWelcome => '가입 환영 포인트';

  @override
  String get walletKindReferral => '친구 추천 보상';

  @override
  String get walletKindRefund => '취소로 돌려받은 포인트';

  @override
  String get walletKindSpend => '예약 결제에 사용';

  @override
  String get walletKindExpire => '기간 만료로 소멸';

  @override
  String get walletKindOther => '포인트 조정';

  @override
  String get moreWallet => '포인트 지갑';

  @override
  String get payHistoryTitle => '결제 내역';

  @override
  String get payHistoryEmpty => '결제 내역이 없어요';

  @override
  String get payStatusPaid => '결제 완료';

  @override
  String get payStatusRefunded => '환불 완료';

  @override
  String get payStatusRefundPending => '환불 진행 중';

  @override
  String get payStatusPending => '결제·입금 대기';

  @override
  String get payStatusClosed => '결제되지 않음';

  @override
  String get receiptTitle => '전자 영수증';

  @override
  String get receiptLegal => '상호';

  @override
  String get receiptRegNo => '사업자등록번호';

  @override
  String get receiptAddr => '사업장 주소';

  @override
  String get receiptPhone => '고객센터';

  @override
  String get receiptDate => '결제일';

  @override
  String get receiptCopy => '영수증 내용 복사';

  @override
  String get receiptCopied => '영수증 내용을 복사했어요';

  @override
  String get receiptNote => '결제 확인용 영수증이에요. 세금계산서가 필요하면 예약 상세에서 따로 신청해 주세요.';

  @override
  String get checkoutPointsUse => '포인트 사용';

  @override
  String checkoutPointsAvail(String count, String max) {
    return '보유 $count P · 이번 결제에 최대 $max P';
  }

  @override
  String get checkoutPointsNeedsWindow => '포인트는 결제창으로 결제할 때 쓸 수 있어요';

  @override
  String get pointsLedgerTitle => '포인트 원장';

  @override
  String get pointsAdjustAmount => '포인트 (차감은 음수로 입력)';

  @override
  String get pointsAdjustReason => '조정 사유';

  @override
  String get pointsAdjustInvalid => '0이 아닌 포인트와 사유를 입력해 주세요';

  @override
  String get pointsAdjustDone => '포인트를 조정했어요';

  @override
  String get err_points_insufficient => '포인트가 부족해요. 사용할 포인트를 줄여 주세요.';

  @override
  String get err_points_over_cap => '이번 결제에 쓸 수 있는 포인트 한도를 넘었어요.';

  @override
  String get err_points_cover_total => '포인트로 전액을 결제할 수는 없어요. 조금 줄여 주세요.';

  @override
  String get webBookNow => '웹에서 바로 예약';

  @override
  String get webBookSub => '앱 설치 없이 바로 예약해요';

  @override
  String get apPgBrowserNote => '브라우저에서 결제를 마친 뒤 이 화면으로 돌아와 아래 버튼을 눌러 주세요.';

  @override
  String get apPgBrowserDone => '결제를 마쳤어요';
}
