# Copyright (c) 2026 Eric Wijesinghe. All rights reserved.
# SPDX-License-Identifier: LicenseRef-Proprietary

# Go-live review (D10): the console card shown while the site is in preview, and the copy for the gate and country
# error codes. Owner-facing, plain words. Columns: ko (source), en. X carries the machine-translated Arabic test
# locale (lang_ar.py).
S = {
  "err_site_in_preview": ["아직 결제를 받을 준비 중이에요. 잠시 후 다시 시도해 주세요.", "This site is not taking payments yet. Please try again later."],
  "err_country_locked": ["첫 실제 결제 이후에는 나라를 바꿀 수 없어요.", "The country can't change after the first live payment."],
  "err_unknown_country": ["선택할 수 없는 나라예요.", "This country isn't available."],
  "err_invalid_marketplace_model": ["이 나라에서는 쓸 수 없는 판매 방식이에요.", "This way of selling isn't available in your country."],
  "err_invalid_locale": ["쓸 수 없는 언어예요.", "This language isn't available."],
  "cGoLiveTitle": ["사이트가 미리보기 상태예요", "Your site is in preview"],
  "cGoLiveBody": ["테스트 결제는 돼요. 아래를 마치면 실제 결제가 시작돼요.", "Test payments work. Live payments start once these are done."],
  "cGateCountry": ["나라 정하기", "Confirm the country"],
  "cGateDraft": ["검토 전 나라 설정 확인하기", "Acknowledge the unreviewed country setup"],
  "cGateBusiness": ["사업자 정보 입력하기", "Fill in the business details"],
  "cGateModel": ["판매 방식 정하기", "Choose how you sell"],
  "cGateKeys": ["결제를 실제 결제 키로 바꾸기", "Switch payments to live keys"],
  "cGateLegal": ["약관·방침 게시하기", "Publish the legal documents"],
  "cGatePortoneTest": ["포트원 채널이 테스트 채널이에요", "My PortOne channels are test channels"],
}

X = {
  "ar": {
    "err_site_in_preview": "هذا الموقع لا يقبل المدفوعات بعد. حاول مرة أخرى لاحقًا.",
    "err_country_locked": "لا يمكن تغيير البلد بعد أول دفعة حقيقية.",
    "err_unknown_country": "هذا البلد غير متاح.",
    "err_invalid_marketplace_model": "طريقة البيع هذه غير متاحة في بلدك.",
    "err_invalid_locale": "هذه اللغة غير متاحة.",
    "cGoLiveTitle": "موقعك في وضع المعاينة",
    "cGoLiveBody": "المدفوعات التجريبية تعمل. تبدأ المدفوعات الحقيقية بعد إكمال ما يلي.",
    "cGateCountry": "تأكيد البلد",
    "cGateDraft": "الإقرار بإعدادات البلد غير المراجعة",
    "cGateBusiness": "إدخال بيانات النشاط التجاري",
    "cGateModel": "اختيار طريقة البيع",
    "cGateKeys": "التحويل إلى مفاتيح الدفع الحقيقية",
    "cGateLegal": "نشر المستندات القانونية",
    "cGatePortoneTest": "قنوات PortOne لدي قنوات تجريبية",
  },
}
