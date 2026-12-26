// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get activityTitle => 'النشاط';

  @override
  String get activityFilterAll => 'الكل';

  @override
  String get activityFilterAwaitingPayment => 'بانتظار الدفع';

  @override
  String get activityFilterInProgress => 'قيد التنفيذ';

  @override
  String get activityFilterCompleted => 'مكتملة';

  @override
  String get activityEmptyTitle => 'لا توجد مهام بعد';

  @override
  String get activityEmptyMessage =>
      'اقبل عرض سعر من مقدم خدمة وستظهر مهامك هنا.';

  @override
  String get activityProvider => 'مقدم الخدمة';

  @override
  String get activityPayNow => 'ادفع الآن';

  @override
  String get activityPaymentProcessingMessage =>
      'تم استلام الدفعة. يقوم Stripe بتأكيدها، وسيتم تحديث مهمتك بعد لحظات.';

  @override
  String get activityPaymentProcessingTitle => 'قيد المعالجة';

  @override
  String get activityPaymentPaidMessage =>
      'تم استلام الدفعة. المبلغ محفوظ بأمان في حساب الضمان.';

  @override
  String get activityPaymentPaidTitle => 'تم الدفع';

  @override
  String get activityPaymentCancelled =>
      'تم إلغاء الدفع. يمكنك الدفع لاحقًا من النشاط.';

  @override
  String get activityPaymentFailedMessage =>
      'فشل الدفع. يرجى المحاولة مرة أخرى.';

  @override
  String get activityPaymentFailedTitle => 'فشل الدفع';

  @override
  String get activityJobNotFound => 'تعذر العثور على هذه المهمة.';

  @override
  String get activityValidateDialogTitle => 'تأكيد العمل وتحرير الدفعة؟';

  @override
  String get activityValidateDialogMessage =>
      'سيتم تحرير المبلغ المحفوظ في الضمان إلى مقدم الخدمة. لا يمكن التراجع عن ذلك.';

  @override
  String get activityReleasePayment => 'تحرير الدفعة';

  @override
  String get activityWorkValidated =>
      'تم تأكيد العمل. تم تحرير الدفعة إلى مقدم الخدمة.';

  @override
  String get activityRevisionDialogTitle => 'طلب تعديل';

  @override
  String get activityRevisionDialogHint =>
      'اشرح ما الذي لا يزال يتعين القيام به';

  @override
  String get activitySend => 'إرسال';

  @override
  String get activityRevisionRequested =>
      'تم طلب التعديل. تم إشعار مقدم الخدمة.';

  @override
  String get activityDisputeDialogTitle => 'فتح نزاع';

  @override
  String get activityDisputeDialogHint => 'صِف المشكلة (3 أحرف على الأقل)';

  @override
  String get activityOpenDispute => 'فتح نزاع';

  @override
  String get activityDisputeTooShort => 'يرجى وصف المشكلة في 3 أحرف على الأقل.';

  @override
  String get activityDisputeOpened =>
      'تم فتح النزاع. سيراجعه فريقنا ويتواصل معك.';

  @override
  String get activityCancelDialogTitle => 'إلغاء هذه المهمة؟';

  @override
  String get activityCancelDialogMessage =>
      'سيتم إلغاء المهمة وإشعار مقدم الخدمة. لا يمكن التراجع عن ذلك.';

  @override
  String get activityCancelJob => 'إلغاء المهمة';

  @override
  String get activityKeep => 'الإبقاء';

  @override
  String get activityJobCancelled => 'تم إلغاء المهمة.';

  @override
  String get activityInvoiceOpenFailed => 'تعذر فتح الفاتورة.';

  @override
  String get activityReviewThanks => 'شكرًا على تقييمك!';

  @override
  String get activityTaskEvidenceTitle => 'إثبات العمل';

  @override
  String get activityEvidence => 'الإثبات';

  @override
  String get activityNoEvidence => 'لم يتم تقديم أي إثبات بعد.';

  @override
  String get activityWorkSummary => 'ملخص العمل';

  @override
  String get activityNoSummary => 'لم يتم تقديم ملخص.';

  @override
  String get activityNote => 'ملاحظة';

  @override
  String activitySubmittedAt(String date) {
    return 'تم الإرسال في $date';
  }

  @override
  String get activityRevisionHistory => 'سجل التعديلات';

  @override
  String get activityValidateButton => 'تأكيد العمل وتحرير الدفعة';

  @override
  String get activityRequestRevision => 'طلب تعديل';

  @override
  String get activityWorkDetailsTitle => 'تفاصيل المهمة';

  @override
  String get activityAmount => 'المبلغ';

  @override
  String get activitySubtotal => 'المجموع الفرعي';

  @override
  String get activityVat => 'ضريبة القيمة المضافة';

  @override
  String get activityTotal => 'الإجمالي';

  @override
  String get activityEscrowTracker => 'متابعة الضمان';

  @override
  String activityPayAmount(String amount) {
    return 'ادفع $amount';
  }

  @override
  String get activityReviewEvidence => 'مراجعة الإثبات';

  @override
  String get activityLeaveReview => 'اترك تقييمًا';

  @override
  String get activityDownloadInvoice => 'تنزيل الفاتورة';

  @override
  String get activityOpenChat => 'فتح المحادثة';

  @override
  String get activityCategory => 'الفئة';

  @override
  String get activityAddress => 'العنوان';

  @override
  String get activityScheduled => 'الموعد';

  @override
  String get activityCreated => 'تاريخ الإنشاء';

  @override
  String get activityCompletedOn => 'تاريخ الإكمال';

  @override
  String activityStepOf(int step, int total, String label) {
    return 'الخطوة $step من $total · $label';
  }

  @override
  String get activityStatusAwaitingPayment => 'بانتظار الدفع';

  @override
  String get activityStatusEscrowFunded => 'تم تمويل الضمان';

  @override
  String get activityStatusAssigned => 'تم التعيين';

  @override
  String get activityStatusInProgress => 'قيد التنفيذ';

  @override
  String get activityStatusEvidenceSubmitted => 'تم تقديم الإثبات';

  @override
  String get activityStatusCompleted => 'مكتملة';

  @override
  String get activityStatusPaidOut => 'تم الصرف';

  @override
  String get activityStatusDisputed => 'متنازع عليها';

  @override
  String get activityStatusRefunded => 'تم الاسترداد';

  @override
  String get activityStatusCancelled => 'ملغاة';

  @override
  String get activityRateTitle => 'قيّم العمل';

  @override
  String get activityChooseRating => 'اختر تقييمًا';

  @override
  String get activityReviewHint => 'شارك تجربتك مع الآخرين (اختياري)';

  @override
  String get activitySubmit => 'إرسال';

  @override
  String get agendaTitlePlanner => 'المخطط';

  @override
  String get agendaTitleAssigned => 'المهام المسندة';

  @override
  String get agendaSegmentUpcoming => 'القادمة';

  @override
  String get agendaSegmentInProgress => 'قيد التنفيذ';

  @override
  String get agendaSegmentReview => 'قيد المراجعة';

  @override
  String get agendaSegmentDone => 'المكتملة';

  @override
  String get agendaEmptyUpcoming => 'لا توجد مهام قادمة';

  @override
  String get agendaEmptyInProgress => 'لا توجد مهام قيد التنفيذ';

  @override
  String get agendaEmptyReview => 'لا توجد مهام قيد المراجعة';

  @override
  String get agendaEmptyDone => 'لا توجد مهام مكتملة';

  @override
  String get agendaEmptyMessage =>
      'ستظهر المهام هنا عند وصولها إلى هذه المرحلة.';

  @override
  String get agendaStartJob => 'بدء المهمة';

  @override
  String agendaStartJobMessage(String title) {
    return 'هل تريد بدء \"$title\" الآن؟ سيتم إشعار العميل ببدء العمل.';
  }

  @override
  String get agendaStart => 'بدء';

  @override
  String get agendaJobStarted => 'تم بدء المهمة';

  @override
  String get agendaMap => 'الخريطة';

  @override
  String get agendaChat => 'محادثة';

  @override
  String get agendaSubmitEvidence => 'إرسال الإثباتات';

  @override
  String get agendaJobNotFound => 'تعذر العثور على هذه المهمة.';

  @override
  String agendaMaxPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يمكنك إضافة $count صورة كحد أقصى.',
      many: 'يمكنك إضافة $count صورة كحد أقصى.',
      few: 'يمكنك إضافة $count صور كحد أقصى.',
      two: 'يمكنك إضافة صورتين كحد أقصى.',
      one: 'يمكنك إضافة صورة واحدة كحد أقصى.',
    );
    return '$_temp0';
  }

  @override
  String get agendaWaitUploads => 'يرجى الانتظار حتى يتم رفع جميع الصور.';

  @override
  String get agendaUploadsFailed =>
      'تعذر رفع بعض الصور. اضغط عليها لإعادة المحاولة أو احذفها.';

  @override
  String get agendaEvidenceSubmitted =>
      'تم إرسال الإثباتات. سيراجع العميل عملك.';

  @override
  String get agendaEvidenceTitle => 'إثباتات العمل';

  @override
  String get agendaEvidenceLocked =>
      'لا يمكن إرسال الإثباتات إلا أثناء تنفيذ المهمة.';

  @override
  String get agendaRevisionRequests => 'طلبات التعديل';

  @override
  String get agendaSubmittedReport => 'التقرير المرسل';

  @override
  String get agendaSummary => 'الملخص';

  @override
  String get agendaNote => 'ملاحظة';

  @override
  String get agendaFormTitle => 'إنهاء المهمة وإرسال الإثباتات';

  @override
  String get agendaSummaryHint => 'ماذا حدث؟';

  @override
  String get agendaNoteOptional => 'ملاحظة (اختياري)';

  @override
  String get agendaNoteHint => 'أي شيء يجب أن يعرفه العميل';

  @override
  String get agendaPhotos => 'الصور';

  @override
  String agendaUploadingProgress(int uploading, int total) {
    return 'جارٍ رفع $uploading من $total…';
  }

  @override
  String get agendaSaveReport => 'حفظ التقرير';

  @override
  String get agendaAddPhoto => 'إضافة';

  @override
  String get agendaTakePhoto => 'التقاط صورة';

  @override
  String get agendaChooseGallery => 'اختيار من المعرض';

  @override
  String get artisanTitle => 'الحرفيون';

  @override
  String get artisanFilterAll => 'الكل';

  @override
  String get artisanFilterTechnicians => 'الفنيون';

  @override
  String get artisanFilterCompanies => 'الشركات';

  @override
  String get artisanEmptyTitle => 'لم يتم العثور على حرفيين';

  @override
  String get artisanEmptyMessage => 'لا يوجد فنيون أو شركات متاحة هنا بعد.';

  @override
  String get artisanChat => 'محادثة';

  @override
  String artisanJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمة',
      many: '$count مهمة',
      few: '$count مهام',
      two: 'مهمتان',
      one: 'مهمة واحدة',
    );
    return '$_temp0';
  }

  @override
  String artisanCategoryCompany(String category) {
    return '$category · شركة';
  }

  @override
  String artisanPriceFrom(String price) {
    return 'ابتداءً من $price';
  }

  @override
  String get artisanCompany => 'شركة';

  @override
  String get artisanTechnician => 'فني';

  @override
  String get artisanChatRequestQuote => 'محادثة وطلب عرض سعر';

  @override
  String get artisanNoProjects => 'لا توجد مشاريع بعد';

  @override
  String get artisanNoReviews => 'لا توجد تقييمات بعد';

  @override
  String get artisanHoursAlways => 'دائمًا';

  @override
  String get artisanInQueue => 'في الانتظار';

  @override
  String get artisanProjectsDone => 'مشاريع منجزة';

  @override
  String get artisanOpenHours => 'ساعات العمل';

  @override
  String get artisanPriceFromLabel => 'السعر ابتداءً من';

  @override
  String get artisanDispatchZone => 'منطقة الخدمة';

  @override
  String get artisanDistance => 'المسافة';

  @override
  String get artisanPhone => 'الهاتف';

  @override
  String get artisanEmail => 'البريد الإلكتروني';

  @override
  String get artisanTabServices => 'الخدمات';

  @override
  String get artisanTabOldProjects => 'المشاريع السابقة';

  @override
  String get artisanTabReviews => 'التقييمات';

  @override
  String get artisanNoServices => 'لا توجد خدمات مدرجة';

  @override
  String get artisanEmergency => 'طارئ';

  @override
  String get artisanRegular => 'عادي';

  @override
  String get artisanFromLower => 'ابتداءً من';

  @override
  String artisanCompletedOn(String date) {
    return 'اكتمل في $date';
  }

  @override
  String get artisanViewDetails => 'عرض التفاصيل';

  @override
  String get artisanProjectDetails => 'تفاصيل المشروع';

  @override
  String get artisanProjectNotFound => 'المشروع غير موجود';

  @override
  String get artisanProjectUnavailable => 'لم يعد هذا المشروع متاحًا.';

  @override
  String get artisanStart => 'البداية';

  @override
  String get artisanEnd => 'النهاية';

  @override
  String get artisanCustomerReview => 'تقييم العميل';

  @override
  String get artisanStatusCompleted => 'مكتمل';

  @override
  String get artisanStatusPaidOut => 'تم الصرف';

  @override
  String get artisanProfileUnavailable => 'هذا الملف الشخصي غير متاح.';

  @override
  String get artisanClose => 'إغلاق';

  @override
  String get authChooseRoleTitle => 'اختر دورك';

  @override
  String get authChooseRoleSubtitle => 'كيف ستستخدم Belwork؟';

  @override
  String get authRoleCustomer => 'عميل';

  @override
  String get authRoleCustomerSubtitle => 'اعثر على حرفيين موثوقين';

  @override
  String get authRoleTechnician => 'فني';

  @override
  String get authRoleTechnicianSubtitle => 'احصل على مهام بالقرب منك';

  @override
  String get authForgotPasswordTitle => 'نسيت كلمة المرور؟';

  @override
  String get authForgotPasswordSubtitle =>
      'أدخل بريدك الإلكتروني وسنرسل لك رمزًا من 6 أرقام.';

  @override
  String get authEmail => 'البريد الإلكتروني';

  @override
  String get authSendCode => 'إرسال الرمز';

  @override
  String get authLoginTitle => 'مرحبًا بعودتك';

  @override
  String get authLoginSubtitle => 'سجّل الدخول للمتابعة';

  @override
  String get authPassword => 'كلمة المرور';

  @override
  String get authRememberMe => 'تذكرني';

  @override
  String get authSignIn => 'تسجيل الدخول';

  @override
  String get authNoAccount => 'ليس لديك حساب؟';

  @override
  String get authSignUp => 'إنشاء حساب';

  @override
  String get authPrivacyPolicies => 'الخصوصية والسياسات';

  @override
  String get authResetPasswordTitle => 'إعادة تعيين كلمة المرور';

  @override
  String authResetPasswordSubtitle(String email) {
    return 'أدخل الرمز المرسل إلى $email واختر كلمة مرور جديدة.';
  }

  @override
  String get authVerificationCode => 'رمز التحقق';

  @override
  String get authNewPassword => 'كلمة المرور الجديدة';

  @override
  String get authConfirmNewPassword => 'تأكيد كلمة المرور الجديدة';

  @override
  String authResendCodeIn(int seconds) {
    return 'إعادة إرسال الرمز خلال $seconds ث';
  }

  @override
  String get authResendCode => 'إعادة إرسال الرمز';

  @override
  String get authApplicationRejected => 'تم رفض الطلب';

  @override
  String get authAccountUnderReview => 'الحساب قيد المراجعة';

  @override
  String get authApplicationNotApproved => 'لم تتم الموافقة على طلبك كفني.';

  @override
  String authUnderReviewMessage(String name) {
    return 'شكرًا لتسجيلك، $name! يقوم فريقنا بالتحقق من رقم ضريبة القيمة المضافة ومستند CBE. يمكنك استخدام Belwork فور الموافقة على حسابك.';
  }

  @override
  String authRejectionReason(String reason) {
    return 'السبب: $reason';
  }

  @override
  String get authCheckStatus => 'التحقق من الحالة';

  @override
  String get authLogOut => 'تسجيل الخروج';

  @override
  String get authRegisterTitle => 'إنشاء حساب';

  @override
  String get authRegisterTechnicianSubtitle =>
      'حساب فني — تتم مراجعته من قبل فريقنا قبل التفعيل';

  @override
  String get authRegisterCustomerSubtitle => 'حساب عميل';

  @override
  String get authCorporateEmail => 'البريد الإلكتروني للشركة';

  @override
  String get authFullName => 'الاسم الكامل';

  @override
  String get authFullNameHint => 'محمد أحمد';

  @override
  String get authCorporateVat => 'الرقم الضريبي للشركة';

  @override
  String get authCbeRequirement => 'متطلب أمان CBE';

  @override
  String get authCbeUpload =>
      'ارفع مستند CBE (PDF أو صورة، 10 ميغابايت كحد أقصى)';

  @override
  String get authCbeRequired => 'مستند CBE مطلوب';

  @override
  String get authPasswordHint => '8 أحرف على الأقل';

  @override
  String get authConfirmPassword => 'تأكيد كلمة المرور';

  @override
  String get authConfirmPasswordHint => 'أعد إدخال كلمة المرور';

  @override
  String get authCreateAccountButton => 'إنشاء حساب';

  @override
  String get authHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get authCodeResent => 'تم إرسال رمز جديد إلى بريدك الإلكتروني.';

  @override
  String get authPasswordUpdated =>
      'تم تحديث كلمة المرور. سجّل الدخول بكلمة المرور الجديدة.';

  @override
  String get authAccountApproved => 'تمت الموافقة على حسابك. مرحبًا بك!';

  @override
  String get authApplicationRejectedInfo => 'تم رفض طلبك.';

  @override
  String get authStillUnderReview => 'لا يزال حسابك قيد المراجعة.';

  @override
  String get authFileReadError => 'تعذّرت قراءة هذا الملف. جرّب ملفًا آخر.';

  @override
  String get authFileTooLarge => 'الملف كبير جدًا (10 ميغابايت كحد أقصى).';

  @override
  String authCbeUploadFailed(String error) {
    return 'تم إنشاء الحساب، لكن تعذّر رفع مستند CBE: $error';
  }

  @override
  String get chatMessagesTitle => 'الرسائل';

  @override
  String get chatListEmptyTitle => 'لا توجد محادثات بعد';

  @override
  String get chatListEmptyMessage => 'ستظهر هنا محادثاتك مع العملاء والفنيين.';

  @override
  String get chatTyping => 'يكتب…';

  @override
  String get chatConversationFallback => 'محادثة';

  @override
  String get chatNoMessagesYet => 'لا توجد رسائل بعد';

  @override
  String get chatEmptyMessage => 'ألقِ التحية لبدء المحادثة.';

  @override
  String get chatAttachment => 'مرفق';

  @override
  String get chatPhoto => 'صورة';

  @override
  String chatPreviewQuotation(String title) {
    return 'عرض سعر: $title';
  }

  @override
  String get chatPhotoLibrary => 'مكتبة الصور';

  @override
  String get chatTakePhoto => 'التقط صورة';

  @override
  String get chatAttachPhoto => 'إرفاق صورة';

  @override
  String get chatSendQuotation => 'إرسال عرض سعر';

  @override
  String get chatMessageHint => 'اكتب رسالة…';

  @override
  String get chatFileCannotOpen => 'لا يمكن فتح هذا الملف.';

  @override
  String get chatPaymentConfirming =>
      'تم استلام الدفع. يقوم Stripe بتأكيده؛ سيتم تحديث مهمتك بعد لحظات.';

  @override
  String get chatPaymentBooked => 'تم استلام الدفع. تم حجز مهمتك.';

  @override
  String get chatQuotationAcceptedPayLater =>
      'تم قبول عرض السعر. يمكنك إكمال الدفع من نشاطك.';

  @override
  String get chatPaymentFailed => 'فشل الدفع. حاول مرة أخرى من نشاطك.';

  @override
  String get chatDeclineTitle => 'رفض عرض السعر؟';

  @override
  String chatDeclineMessage(String title) {
    return 'سيتم إبلاغ الفني بأنك رفضت \"$title\".';
  }

  @override
  String get chatDecline => 'رفض';

  @override
  String get chatQuotationDeclined => 'تم رفض عرض السعر.';

  @override
  String get chatWithdrawTitle => 'سحب عرض السعر؟';

  @override
  String chatWithdrawMessage(String title) {
    return 'لن يتمكن العميل بعد الآن من قبول \"$title\".';
  }

  @override
  String get chatWithdraw => 'سحب';

  @override
  String get chatQuotationWithdrawn => 'تم سحب عرض السعر.';

  @override
  String get chatQuotationSent => 'تم إرسال عرض السعر.';

  @override
  String get chatTitleRequired => 'العنوان مطلوب';

  @override
  String get chatHoursRequired => 'ساعات العمل مطلوبة';

  @override
  String get chatHoursMin => 'يجب ألا تقل ساعات العمل عن 0.25';

  @override
  String get chatRateRequired => 'سعر الساعة مطلوب';

  @override
  String get chatRateMin => 'يجب ألا يقل سعر الساعة عن 0';

  @override
  String get chatAmountMin => 'يجب ألا يقل المبلغ عن 0';

  @override
  String get chatEnterNumber => 'أدخل رقمًا';

  @override
  String chatLabourLine(String hours, String rate) {
    return 'العمل ($hours س × $rate)';
  }

  @override
  String get chatLabour => 'العمل';

  @override
  String get chatParts => 'قطع الغيار';

  @override
  String get chatMaterial => 'المواد';

  @override
  String get chatSubtotal => 'المجموع الفرعي';

  @override
  String chatVatRate(String rate) {
    return 'ضريبة القيمة المضافة $rate%';
  }

  @override
  String get chatVat => 'ضريبة القيمة المضافة';

  @override
  String chatPercent(int rate) {
    return '$rate%';
  }

  @override
  String get chatTotal => 'الإجمالي';

  @override
  String get chatAcceptAndPay => 'قبول ودفع';

  @override
  String get chatStatusSent => 'بانتظار القرار';

  @override
  String get chatStatusAccepted => 'مقبول';

  @override
  String get chatStatusDeclined => 'مرفوض';

  @override
  String get chatStatusWithdrawn => 'مسحوب';

  @override
  String get chatQuoteTitleLabel => 'العنوان';

  @override
  String get chatQuoteTitleHint => 'مثال: إصلاح السخان';

  @override
  String get chatQuoteDescriptionLabel => 'الوصف (اختياري)';

  @override
  String get chatQuoteDescriptionHint => 'ما يشمله العمل';

  @override
  String get chatQuoteHoursLabel => 'ساعات العمل';

  @override
  String get chatQuoteRateLabel => 'سعر الساعة (€)';

  @override
  String get chatQuotePartsLabel => 'قطع الغيار (€)';

  @override
  String get chatQuoteMaterialLabel => 'المواد (€)';

  @override
  String get chatQuoteFinalTotalNote =>
      'يحسب Belwork الإجمالي النهائي عند إرسال عرض السعر.';

  @override
  String get chatCloseImage => 'إغلاق';

  @override
  String get commonContinue => 'متابعة';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonSave => 'حفظ';

  @override
  String get commonRetry => 'حاول مرة أخرى';

  @override
  String get commonOk => 'حسنًا';

  @override
  String get commonDismiss => 'إغلاق';

  @override
  String get languageTitle => 'اختر لغتك';

  @override
  String get languageSubtitle => 'يمكنك تغييرها لاحقًا من ملفك الشخصي.';

  @override
  String get languageMenu => 'اللغة';

  @override
  String get languageSaved => 'تم تحديث اللغة';

  @override
  String get coreAppTagline => 'نربط المهارات ونبني الثقة';

  @override
  String get coreGenericError => 'حدث خطأ ما. يُرجى المحاولة مرة أخرى.';

  @override
  String get coreNoInternet =>
      'لا يوجد اتصال بالإنترنت. تحقق من الشبكة وحاول مرة أخرى.';

  @override
  String get coreSessionExpired =>
      'انتهت صلاحية جلستك. يُرجى تسجيل الدخول مرة أخرى.';

  @override
  String get coreRetry => 'إعادة المحاولة';

  @override
  String get coreGoHome => 'الذهاب إلى الرئيسية';

  @override
  String get coreSubmit => 'إرسال';

  @override
  String get coreSeeAll => 'عرض الكل';

  @override
  String get coreConfirm => 'تأكيد';

  @override
  String get coreAppealFalseReview => 'تقييم كاذب';

  @override
  String get coreAppealAbuse => 'إساءة';

  @override
  String get coreAppealOffTopic => 'خارج الموضوع';

  @override
  String get coreAppealMisleading => 'مضلّل';

  @override
  String get coreAppealPolicyViolation => 'انتهاك السياسة';

  @override
  String get coreAppealSpam => 'رسائل مزعجة';

  @override
  String get coreAppealMistake => 'خطأ';

  @override
  String get coreAppealOther => 'أخرى';

  @override
  String get coreNoConnectionTitle => 'لا يوجد اتصال';

  @override
  String get coreErrorNoInternetTitle => 'لا يوجد اتصال بالإنترنت';

  @override
  String get coreErrorTitle => 'حدث خطأ ما';

  @override
  String get coreEmptyTitle => 'لا يوجد شيء هنا بعد';

  @override
  String get coreFieldRequired => 'هذا الحقل مطلوب';

  @override
  String coreValidationLabelRequired(String label) {
    return '$label: حقل مطلوب';
  }

  @override
  String get coreValidationEmailRequired => 'البريد الإلكتروني مطلوب';

  @override
  String get coreValidationEmailInvalid => 'أدخل بريدًا إلكترونيًا صالحًا';

  @override
  String get coreValidationPasswordRequired => 'كلمة المرور مطلوبة';

  @override
  String coreValidationMinChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'استخدم $count حرف على الأقل',
      many: 'استخدم $count حرفًا على الأقل',
      few: 'استخدم $count أحرف على الأقل',
      two: 'استخدم حرفين على الأقل',
      one: 'استخدم حرفًا واحدًا على الأقل',
    );
    return '$_temp0';
  }

  @override
  String coreValidationMaxChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'استخدم $count حرف كحد أقصى',
      many: 'استخدم $count حرفًا كحد أقصى',
      few: 'استخدم $count أحرف كحد أقصى',
      two: 'استخدم حرفين كحد أقصى',
      one: 'استخدم حرفًا واحدًا كحد أقصى',
    );
    return '$_temp0';
  }

  @override
  String get coreValidationConfirmPassword => 'أكّد كلمة المرور';

  @override
  String get coreValidationPasswordsMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get coreValidationFullNameRequired => 'الاسم الكامل مطلوب';

  @override
  String get coreValidationFullNameShort => 'أدخل اسمك الكامل';

  @override
  String get coreValidationVatRequired =>
      'رقم ضريبة القيمة المضافة للشركة مطلوب';

  @override
  String get coreValidationVatInvalid =>
      'أدخل رقم ضريبة صالحًا، مثل BE0123456789';

  @override
  String get coreValidationPhoneRequired => 'رقم الهاتف مطلوب';

  @override
  String get coreValidationPhoneInvalid => 'أدخل رقم هاتف صالحًا';

  @override
  String get coreValidationValue => 'القيمة';

  @override
  String get coreValidationNumberInvalid => 'أدخل رقمًا';

  @override
  String coreValidationMin(String label, String min) {
    return '$label: $min على الأقل';
  }

  @override
  String coreValidationMax(String label, String max) {
    return '$label: $max على الأكثر';
  }

  @override
  String get coreValidationOtp => 'أدخل الرمز المكوّن من 6 أرقام';

  @override
  String get corePaymentsNotConfigured =>
      'لم يتم إعداد المدفوعات بعد. يُرجى المحاولة لاحقًا.';

  @override
  String get corePaymentFailed => 'فشل الدفع.';

  @override
  String get corePaymentFailedRetry => 'فشل الدفع. يُرجى المحاولة مرة أخرى.';

  @override
  String get corePaymentNotStarted =>
      'تعذّر بدء الدفع. حاول مرة أخرى من صفحة المهمة.';

  @override
  String get corePhotoCameraDenied =>
      'اسمح بالوصول إلى الكاميرا من إعدادات هاتفك لإضافة الصور.';

  @override
  String get corePhotoGalleryDenied =>
      'اسمح بالوصول إلى الصور من إعدادات هاتفك لإضافة الصور.';

  @override
  String get corePhotoCameraFailed => 'تعذّر فتح الكاميرا.';

  @override
  String get corePhotoGalleryFailed => 'تعذّر فتح المعرض.';

  @override
  String get coreLinkPhoneFailed => 'تعذّر فتح تطبيق الهاتف.';

  @override
  String get coreLinkFailed => 'تعذّر فتح الرابط.';

  @override
  String coreHourly(String amount) {
    return '$amount/ساعة';
  }

  @override
  String get coreYesterday => 'أمس';

  @override
  String get coreJustNow => 'الآن';

  @override
  String coreMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count دقيقة',
      few: 'منذ $count دقائق',
      two: 'منذ دقيقتين',
      one: 'منذ دقيقة',
    );
    return '$_temp0';
  }

  @override
  String coreHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count ساعة',
      few: 'منذ $count ساعات',
      two: 'منذ ساعتين',
      one: 'منذ ساعة',
    );
    return '$_temp0';
  }

  @override
  String coreDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count يومًا',
      few: 'منذ $count أيام',
      two: 'منذ يومين',
      one: 'منذ يوم',
    );
    return '$_temp0';
  }

  @override
  String get customerProfileTitle => 'ملف العميل';

  @override
  String get customerProfileFallbackName => 'عميل';

  @override
  String get customerProfileReviewsHeading => 'تقييمات حول هذا العميل';

  @override
  String get customerProfileEmptyTitle => 'لا توجد تقييمات بعد';

  @override
  String get customerProfileEmptyMessage =>
      'لم يقيّم مقدمو الخدمة الآخرون هذا العميل بعد.';

  @override
  String get customerProfileChatQuote => 'محادثة وإرسال عرض سعر';

  @override
  String get customerProfileNoRatings => 'لا توجد تقييمات';

  @override
  String get errorNoInternetTitle => 'لا يوجد اتصال بالإنترنت';

  @override
  String get errorNoInternetMessage =>
      'لا يوجد اتصال بالإنترنت. تحقق من شبكتك وحاول مرة أخرى.';

  @override
  String get errorRetry => 'إعادة المحاولة';

  @override
  String get errorGoHome => 'العودة إلى الرئيسية';

  @override
  String get errorNoDataTitle => 'عذرًا!';

  @override
  String get errorNoDataMessage => 'لا توجد بيانات هنا بعد.';

  @override
  String get errorNotFoundTitle => 'تعذّر العثور على هذه الصفحة';

  @override
  String get errorNotFoundMessage =>
      'الصفحة التي تبحث عنها نُقلت أو لم تعد موجودة.';

  @override
  String get homeAllServices => 'جميع الخدمات';

  @override
  String get homeSearchServices => 'ابحث عن خدمة';

  @override
  String get homeNoServices => 'لا توجد خدمات بعد';

  @override
  String get homeNoMatchingServices => 'لا توجد خدمات مطابقة';

  @override
  String get homeTryAnotherSearch => 'جرّب كلمة بحث أخرى.';

  @override
  String get homeEmptyMessage => 'ستظهر الفئات والحرفيون هنا.';

  @override
  String get homeGoodMorning => 'صباح الخير';

  @override
  String get homeGoodAfternoon => 'مساء الخير';

  @override
  String get homeGoodEvening => 'مساء الخير';

  @override
  String get homeWelcome => 'مرحبًا';

  @override
  String homeHiName(String name) {
    return 'مرحبًا، $name';
  }

  @override
  String get homeNotifications => 'الإشعارات';

  @override
  String get homeServiceCategories => 'فئات الخدمات';

  @override
  String get homeSeeAll => 'عرض الكل';

  @override
  String get homeRecommendedArtisans => 'حرفيون موصى بهم';

  @override
  String get homeViewAll => 'عرض الكل';

  @override
  String get homeInquireQuote => 'اطلب عرض سعر';

  @override
  String get homeService247 => 'خدمة على مدار الساعة';

  @override
  String get homeUrgentHelp => 'هل تحتاج إلى مساعدة عاجلة؟';

  @override
  String get homeSosMessage => 'أرسل طلب SOS وسيستجيب الحرفيون القريبون.';

  @override
  String get homeRequestDispatch => 'اطلب تدخلًا';

  @override
  String homeRatesFrom(String rate) {
    return 'ابتداءً من $rate';
  }

  @override
  String get mainNavHome => 'الرئيسية';

  @override
  String get mainNavManage => 'الإدارة';

  @override
  String get mainNavPlanner => 'المخطط';

  @override
  String get mainNavAgenda => 'الجدول';

  @override
  String get mainNavActivity => 'النشاط';

  @override
  String get mainNavChat => 'الدردشة';

  @override
  String get mainNavProfile => 'الملف الشخصي';

  @override
  String get manageTitle => 'الإدارة';

  @override
  String get manageHoursTitle => 'ساعات العمل';

  @override
  String get manageHoursSubtitle => 'متى يمكن للعملاء حجزك';

  @override
  String get manageOpens => 'يفتح';

  @override
  String get manageCloses => 'يغلق';

  @override
  String get manageSaveHours => 'حفظ الساعات';

  @override
  String get manageZoneTitle => 'منطقة العمل';

  @override
  String get manageZoneSubtitle => 'المسافة التي تقطعها للمهام';

  @override
  String manageDistanceKm(int km) {
    return '$km كم';
  }

  @override
  String get manageSaveZone => 'حفظ المنطقة';

  @override
  String get manageRouteTitle => 'فرص على مسارك';

  @override
  String get manageRouteSubtitle => 'احصل على عروض لمهام على طول مسارك';

  @override
  String get manageRouteEnable => 'تفعيل الفرص على مسارك';

  @override
  String get manageCategoriesTitle => 'الفئات';

  @override
  String get manageCategoriesSubtitle => 'المجالات التي تعمل فيها';

  @override
  String get manageNoCategories => 'لا توجد فئات متاحة.';

  @override
  String get manageSaveCategories => 'حفظ الفئات';

  @override
  String get manageServicesTitle => 'الخدمات';

  @override
  String get manageServicesSubtitle => 'الخدمات المسعّرة التي تقدمها';

  @override
  String get manageNoServices => 'لا توجد خدمات بعد. أضف خدمتك الأولى.';

  @override
  String get manageAddService => 'إضافة خدمة';

  @override
  String get manageEditService => 'تعديل الخدمة';

  @override
  String get manageLevelRegular => 'عادية';

  @override
  String get manageLevelEmergency => 'طارئة';

  @override
  String get manageEdit => 'تعديل';

  @override
  String get manageDelete => 'حذف';

  @override
  String get manageDeleteServiceTitle => 'حذف الخدمة';

  @override
  String manageDeleteServiceMessage(String name) {
    return 'هل تريد إزالة \"$name\" من خدماتك؟';
  }

  @override
  String get manageVerificationTitle => 'التحقق';

  @override
  String get manageVerificationSubtitle =>
      'ضريبة القيمة المضافة والتسجيل في CBE';

  @override
  String get manageVatLabel => 'الرقم الضريبي للشركة';

  @override
  String get manageSaveVat => 'حفظ الرقم الضريبي';

  @override
  String get manageCbeDocument => 'مستند CBE';

  @override
  String get manageNoDocument => 'لم يتم رفع أي مستند';

  @override
  String get manageUploadNew => 'رفع مستند جديد';

  @override
  String get manageStatusVerified => 'موثّق';

  @override
  String get manageStatusBlocked => 'محظور';

  @override
  String get manageStatusRejected => 'مرفوض';

  @override
  String get manageStatusPending => 'قيد الانتظار';

  @override
  String get manageHoursInvalid => 'يجب أن يكون وقت الإغلاق بعد وقت الفتح.';

  @override
  String get manageHoursSaved => 'تم حفظ ساعات العمل';

  @override
  String get manageZoneSaved => 'تم حفظ منطقة العمل';

  @override
  String get manageRouteSaved => 'تم حفظ الإعداد';

  @override
  String get manageSelectCategory => 'اختر فئة واحدة على الأقل.';

  @override
  String get manageCategoriesSaved => 'تم حفظ الفئات';

  @override
  String get manageServiceAdded => 'تمت إضافة الخدمة';

  @override
  String get manageServiceUpdated => 'تم تحديث الخدمة';

  @override
  String get manageServiceRemoved => 'تمت إزالة الخدمة';

  @override
  String get manageVatRequired => 'الرقم الضريبي للشركة مطلوب.';

  @override
  String get manageVatSaved => 'تم حفظ الرقم الضريبي';

  @override
  String get manageFilePickerError => 'تعذر فتح منتقي الملفات.';

  @override
  String get manageCbeUploaded => 'تم رفع مستند CBE';

  @override
  String get manageFileReadError => 'تعذر قراءة الملف المحدد.';

  @override
  String get manageServiceName => 'اسم الخدمة';

  @override
  String get manageServiceNameHint => 'مثال: صيانة الغلاية';

  @override
  String get managePriceLabel => 'السعر (€)';

  @override
  String get managePrice => 'السعر';

  @override
  String get manageLevel => 'المستوى';

  @override
  String get manageSaveChanges => 'حفظ التغييرات';

  @override
  String get modelsRoleCustomer => 'عميل';

  @override
  String get modelsRoleTechnician => 'فني';

  @override
  String get modelsRoleEmployee => 'موظف';

  @override
  String get modelsRoleCompanyAdmin => 'مسؤول الشركة';

  @override
  String get modelsRoleAdmin => 'مسؤول';

  @override
  String get modelsJobAwaitingPayment => 'بانتظار الدفع';

  @override
  String get modelsJobEscrowFunded => 'تم تمويل الضمان';

  @override
  String get modelsJobAssigned => 'مُسندة';

  @override
  String get modelsJobInProgress => 'قيد التنفيذ';

  @override
  String get modelsJobEvidenceSubmitted => 'تم إرسال الإثبات';

  @override
  String get modelsJobCompleted => 'مكتملة';

  @override
  String get modelsJobPaidOut => 'تم الصرف';

  @override
  String get modelsJobDisputed => 'متنازع عليها';

  @override
  String get modelsJobRefunded => 'مستردة';

  @override
  String get modelsJobCancelled => 'ملغاة';

  @override
  String get modelsQuotationAwaitingDecision => 'بانتظار القرار';

  @override
  String get modelsQuotationAccepted => 'مقبول';

  @override
  String get modelsQuotationDeclined => 'مرفوض';

  @override
  String get modelsQuotationWithdrawn => 'مسحوب';

  @override
  String get modelsAppealUnderReview => 'قيد المراجعة';

  @override
  String get modelsAppealReviewRemoved => 'تمت إزالة التقييم';

  @override
  String get modelsAppealDismissed => 'مرفوض';

  @override
  String get modelsAssetDispatch => 'إرسال فني';

  @override
  String get modelsAssetAnnualRecurring => 'سنوي متكرر';

  @override
  String get modelsPeriodMonth => 'شهر';

  @override
  String modelsPeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شهرًا',
      few: '$count أشهر',
      two: 'شهران',
      one: 'شهر واحد',
    );
    return '$_temp0';
  }

  @override
  String get modelsArtisanCompany => 'شركة';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get notificationsMarkAllRead => 'تحديد الكل كمقروء';

  @override
  String get notificationsEmptyTitle => 'لا توجد إشعارات';

  @override
  String get notificationsEmptyMessage =>
      'ستظهر هنا التحديثات حول مهامك ورسائلك.';

  @override
  String get notificationsDelete => 'حذف';

  @override
  String get opportunitiesHello => 'مرحبًا';

  @override
  String opportunitiesHelloName(String name) {
    return 'مرحبًا، $name';
  }

  @override
  String get opportunitiesSubtitle => 'الفرص على طول مساري';

  @override
  String get opportunitiesNotifications => 'الإشعارات';

  @override
  String get opportunitiesFilterAll => 'الكل';

  @override
  String get opportunitiesAnnualRecurring => 'سنوي متكرر';

  @override
  String get opportunitiesDispatch => 'إرسال فني';

  @override
  String get opportunitiesEmptyTitle => 'لا توجد فرص حاليًا';

  @override
  String get opportunitiesEmptyMessage =>
      'ستظهر هنا الطلبات الجديدة القريبة من مسارك.';

  @override
  String get opportunitiesUrgencyLow => 'منخفضة';

  @override
  String get opportunitiesUrgencyMedium => 'متوسطة';

  @override
  String get opportunitiesUrgencyHigh => 'عالية';

  @override
  String get plannerTitle => 'المخطط';

  @override
  String get plannerAddAsset => 'إضافة معدّة';

  @override
  String get plannerEditAsset => 'تعديل المعدّة';

  @override
  String get plannerEmptyTitle => 'لا توجد معدّات بعد';

  @override
  String get plannerEmptyMessage =>
      'أضف المرجل أو السقف أو أي معدّة لتخطيط الفحوصات وتلقي عروض الأسعار.';

  @override
  String get plannerUncategorised => 'بدون فئة';

  @override
  String get plannerUrgency => 'الأولوية';

  @override
  String get plannerUrgencyHigh => 'عالية';

  @override
  String get plannerUrgencyMedium => 'متوسطة';

  @override
  String get plannerUrgencyLow => 'منخفضة';

  @override
  String get plannerUrgencyHighTag => 'أولوية عالية';

  @override
  String get plannerUrgencyMediumTag => 'أولوية متوسطة';

  @override
  String get plannerUrgencyLowTag => 'أولوية منخفضة';

  @override
  String get plannerKindAnnualRecurring => 'سنوي متكرر';

  @override
  String get plannerKindAnnual => 'سنوي';

  @override
  String get plannerKindDispatch => 'استدعاء';

  @override
  String plannerOffersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عرض',
      many: '$count عرضًا',
      few: '$count عروض',
      two: 'عرضان',
      one: 'عرض واحد',
    );
    return '$_temp0';
  }

  @override
  String get plannerAssetName => 'اسم المعدّة';

  @override
  String get plannerAssetNameRequired => 'اسم المعدّة مطلوب';

  @override
  String get plannerAssetNameHint => 'مثال: مرجل غاز، سقف، مضخة حرارية';

  @override
  String get plannerType => 'النوع';

  @override
  String get plannerAnnualHelp =>
      'فحص سنوي: نذكّرك أنت ومقدمي الخدمة قبل الموعد.';

  @override
  String get plannerDispatchHelp =>
      'طلب لمرة واحدة: يتم إشعار مقدمي الخدمة القريبين منك الآن.';

  @override
  String get plannerMonth => 'الشهر';

  @override
  String get plannerDay => 'اليوم';

  @override
  String get plannerChooseMonth => 'اختر شهرًا';

  @override
  String get plannerChooseDay => 'اختر يومًا';

  @override
  String get plannerCategory => 'الفئة';

  @override
  String get plannerChooseCategory => 'اختر فئة';

  @override
  String get plannerCategoriesError => 'تعذّر تحميل الفئات.';

  @override
  String get plannerRetry => 'إعادة المحاولة';

  @override
  String get plannerDescription => 'الوصف';

  @override
  String get plannerDescriptionHint =>
      'العلامة التجارية، الطراز، العمر، ما المطلوب...';

  @override
  String get plannerAddress => 'العنوان';

  @override
  String get plannerAddressHint => 'الشارع، الرقم، الرمز البريدي، المدينة';

  @override
  String get plannerPhotos => 'الصور';

  @override
  String get plannerAddPhoto => 'إضافة';

  @override
  String get plannerSaveChanges => 'حفظ التغييرات';

  @override
  String plannerMaxPhotos(int max) {
    return 'يمكنك إضافة ما يصل إلى $max صور.';
  }

  @override
  String get plannerAssetUpdated => 'تم تحديث المعدّة.';

  @override
  String get plannerAssetAdded =>
      'تمت إضافة المعدّة. يمكن لمقدمي الخدمة القريبين منك الآن إرسال عروض أسعار.';

  @override
  String get plannerPaymentConfirming =>
      'تم استلام الدفع. يقوم Stripe بتأكيده؛ سيتم تحديث مهمتك بعد لحظات.';

  @override
  String get plannerPaidMessage =>
      'تم قبول عرض السعر ودفعه. يُحتفظ بالمبلغ في الضمان حتى تعتمد العمل.';

  @override
  String get plannerPaidTitle => 'تم الدفع';

  @override
  String get plannerPaymentCancelled =>
      'تم قبول عرض السعر. أُلغي الدفع؛ يمكنك الدفع لاحقًا من النشاط.';

  @override
  String get plannerPaymentFailedMessage =>
      'فشل الدفع. يمكنك إعادة المحاولة من النشاط.';

  @override
  String get plannerPaymentFailedTitle => 'فشل الدفع';

  @override
  String get plannerNoConversation => 'لا توجد محادثة مرتبطة بعرض السعر هذا.';

  @override
  String get plannerDeleteTitle => 'حذف المعدّة؟';

  @override
  String plannerDeleteMessage(String name) {
    return 'سيتم حذف \"$name\" وطلباتها المفتوحة.';
  }

  @override
  String get plannerDelete => 'حذف';

  @override
  String get plannerAssetDeleted => 'تم حذف المعدّة.';

  @override
  String get plannerEdit => 'تعديل';

  @override
  String get plannerTargetDate => 'التاريخ المستهدف';

  @override
  String get plannerEveryYearOn => 'كل عام في';

  @override
  String get plannerStatus => 'الحالة';

  @override
  String get plannerStatusOpen => 'مفتوح';

  @override
  String get plannerStatusInProgress => 'قيد التنفيذ';

  @override
  String get plannerStatusClosed => 'مغلق';

  @override
  String get plannerOffers => 'عروض الأسعار';

  @override
  String get plannerNoOffers =>
      'لا توجد عروض أسعار بعد. سيرسل مقدمو الخدمة القريبون منك عرض سعر قريبًا.';

  @override
  String plannerLabour(String hours, String rate) {
    return 'العمل ($hours س × $rate)';
  }

  @override
  String get plannerParts => 'قطع الغيار';

  @override
  String get plannerMaterials => 'المواد';

  @override
  String get plannerSubtotal => 'المجموع الفرعي';

  @override
  String plannerVat(String rate) {
    return 'ضريبة القيمة المضافة $rate%';
  }

  @override
  String get plannerChat => 'محادثة';

  @override
  String get plannerAcceptPay => 'قبول ودفع';

  @override
  String get plannerQuoteAwaiting => 'بانتظار القرار';

  @override
  String get plannerQuoteAccepted => 'مقبول';

  @override
  String get plannerQuoteDeclined => 'مرفوض';

  @override
  String get plannerQuoteWithdrawn => 'مسحوب';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get profileMenuEditProfile => 'تعديل الملف الشخصي';

  @override
  String get profileMenuPassword => 'كلمة المرور';

  @override
  String get profileMenuMyRating => 'تقييمي';

  @override
  String get profileMenuSubscription => 'الاشتراك';

  @override
  String get profileMenuPayoutHistory => 'سجل المدفوعات';

  @override
  String get profileMenuRegionalSubsidy => 'الدعم الإقليمي';

  @override
  String get profileMenuPrivacy => 'الخصوصية والسياسات';

  @override
  String get profileMenuSupport => 'تواصل مع الدعم';

  @override
  String get profileSupportEmailSubject => 'دعم Belwork';

  @override
  String get profileMenuDeleteAccount => 'حذف الحساب';

  @override
  String get profileLogOut => 'تسجيل الخروج';

  @override
  String get profileLogOutConfirm => 'هل أنت متأكد أنك تريد تسجيل الخروج؟';

  @override
  String get profileDeleteDialogTitle => 'حذف الحساب؟';

  @override
  String get profileDeleteDialogMessage =>
      'لا يمكن التراجع عن هذا الإجراء. سيتم حذف حسابك وبياناتك الشخصية نهائيًا.';

  @override
  String get profileDeleteConfirmButton => 'حذف';

  @override
  String get profileDeleteSuccess => 'تم حذف حسابك';

  @override
  String get profileDeleteBeforeContinue => 'قبل المتابعة';

  @override
  String get profileDeleteWarningProfile =>
      'سيتم حذف ملفك الشخصي وصورك وبياناتك الشخصية نهائيًا.';

  @override
  String get profileDeleteWarningHistory =>
      'لن يعود بإمكانك الوصول إلى سجل المهام وعروض الأسعار والرسائل.';

  @override
  String get profileDeleteWarningSubscription => 'سيتم إلغاء أي اشتراك نشط.';

  @override
  String get profileDeleteWarningPending =>
      'قد تمنع المدفوعات المعلّقة أو المهام المفتوحة الحذف حتى تتم تسويتها.';

  @override
  String get profileDeleteWarningUndone => 'لا يمكن التراجع عن هذا الإجراء.';

  @override
  String profileDeleteTypeToConfirm(String word) {
    return 'اكتب $word للتأكيد';
  }

  @override
  String get profileDeleteMyAccount => 'حذف حسابي';

  @override
  String get profilePayoutSetupFailed =>
      'تعذّر بدء إعداد المدفوعات. يرجى المحاولة مرة أخرى.';

  @override
  String get profileWithdrawTitle => 'سحب الأرباح';

  @override
  String profileWithdrawMessage(String amount) {
    return 'هل تريد تحويل $amount إلى حساب الدفع الخاص بك؟';
  }

  @override
  String get profileWithdrawConfirm => 'سحب';

  @override
  String get profileWithdrawSuccess => 'تم طلب السحب';

  @override
  String profileWithdrawAmount(String amount) {
    return 'سحب $amount';
  }

  @override
  String get profilePayouts => 'المدفوعات';

  @override
  String get profilePayoutsEmptyTitle => 'لا توجد مدفوعات بعد';

  @override
  String get profilePayoutsEmptyMessage => 'ستظهر مدفوعاتك هنا.';

  @override
  String get profileNetEarning => 'صافي الأرباح';

  @override
  String get profilePending => 'قيد الانتظار';

  @override
  String profilePaidJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمة مدفوعة',
      many: '$count مهمة مدفوعة',
      few: '$count مهام مدفوعة',
      two: 'مهمتان مدفوعتان',
      one: 'مهمة مدفوعة واحدة',
      zero: 'لا توجد مهام مدفوعة',
    );
    return '$_temp0';
  }

  @override
  String profilePendingJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمة معلّقة',
      many: '$count مهمة معلّقة',
      few: '$count مهام معلّقة',
      two: 'مهمتان معلّقتان',
      one: 'مهمة معلّقة واحدة',
      zero: 'لا توجد مهام معلّقة',
    );
    return '$_temp0';
  }

  @override
  String get profilePayoutFinishSetup =>
      'أكمل إعداد حساب الدفع لاستلام أرباحك.';

  @override
  String get profilePayoutStartSetup => 'قم بإعداد حساب دفع لاستلام أرباحك.';

  @override
  String get profileSetUpPayouts => 'إعداد المدفوعات';

  @override
  String get profileMethodStandard => 'عادي';

  @override
  String get profileMethodInstant => 'فوري';

  @override
  String get profileStatusActive => 'نشط';

  @override
  String get profileStatusTrialing => 'فترة تجريبية';

  @override
  String get profileStatusPastDue => 'متأخر';

  @override
  String get profileStatusCanceled => 'ملغى';

  @override
  String get profileStatusIncomplete => 'غير مكتمل';

  @override
  String get profileStatusUnpaid => 'غير مدفوع';

  @override
  String get profileStatusPaid => 'مدفوع';

  @override
  String get profileStatusInTransit => 'قيد التحويل';

  @override
  String get profileStatusFailed => 'فشل';

  @override
  String get profileStatusProcessing => 'قيد المعالجة';

  @override
  String get profileStatusCompleted => 'مكتمل';

  @override
  String get profileStatusSucceeded => 'ناجح';

  @override
  String profileMaxChars(int max) {
    return 'استخدم $max حرفًا كحد أقصى';
  }

  @override
  String get profilePhotoUpdated => 'تم تحديث صورة الملف الشخصي';

  @override
  String get profilePhotoUploadFailed =>
      'تعذّر رفع الصورة. يرجى المحاولة مرة أخرى.';

  @override
  String get profileUpdated => 'تم تحديث الملف الشخصي';

  @override
  String get profileTakePhoto => 'التقاط صورة';

  @override
  String get profileChooseFromGallery => 'الاختيار من المعرض';

  @override
  String get profileFullName => 'الاسم الكامل';

  @override
  String get profileFullNameHint => 'اسمك الكامل';

  @override
  String get profilePhone => 'الهاتف';

  @override
  String get profileAddress => 'العنوان';

  @override
  String get profileAddressHint => 'الشارع، الرقم، المدينة';

  @override
  String get profileBio => 'نبذة';

  @override
  String get profileBioHint => 'أخبر الآخرين قليلًا عن نفسك';

  @override
  String get profileSaveChanges => 'حفظ التغييرات';

  @override
  String get profileChooseReason => 'اختر سببًا';

  @override
  String get profileAppealSubmitted => 'تم إرسال طعنك';

  @override
  String get profileAppealReview => 'الطعن في التقييم';

  @override
  String get profileAppealSheetSubtitle =>
      'أخبرنا لماذا يجب على فريقنا مراجعة هذا التقييم.';

  @override
  String get profileReason => 'السبب';

  @override
  String get profileDescriptionOptional => 'الوصف (اختياري)';

  @override
  String get profileDescriptionHint => 'أضف تفاصيل للمشرف';

  @override
  String get profileSubmitAppeal => 'إرسال الطعن';

  @override
  String get profileAppeals => 'الطعون';

  @override
  String get profileAppealAction => 'طعن';

  @override
  String profileAppealStatusChip(String status) {
    return 'الطعن: $status';
  }

  @override
  String profileReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تقييم',
      many: '$count تقييمًا',
      few: '$count تقييمات',
      two: 'تقييمان',
      one: 'تقييم واحد',
      zero: 'لا توجد تقييمات',
    );
    return '$_temp0';
  }

  @override
  String get profileReviewsEmptyTitle => 'لا توجد تقييمات بعد';

  @override
  String get profileReviewsEmptyMessage => 'تظهر هنا تقييمات المهام المكتملة.';

  @override
  String get profileAppealStatusOpen => 'قيد المراجعة';

  @override
  String get profileAppealStatusRemoved => 'تمت إزالة التقييم';

  @override
  String get profileAppealStatusDismissed => 'مرفوض';

  @override
  String get profileReasonFalseReview => 'تقييم كاذب';

  @override
  String get profileReasonAbuse => 'إساءة';

  @override
  String get profileReasonOffTopic => 'خارج الموضوع';

  @override
  String get profileReasonMisleading => 'مضلّل';

  @override
  String get profileReasonPolicyViolation => 'مخالفة للسياسات';

  @override
  String get profileReasonSpam => 'رسائل مزعجة';

  @override
  String get profileReasonMistake => 'خطأ';

  @override
  String get profileReasonOther => 'أخرى';

  @override
  String get profileAppealStatusTitle => 'حالة الطعون';

  @override
  String get profileAppealsEmptyTitle => 'لا توجد طعون';

  @override
  String get profileAppealsEmptyMessage =>
      'تظهر هنا الطعون التي ترسلها بشأن التقييمات.';

  @override
  String get profileReviewLabel => 'التقييم';

  @override
  String profileReviewWithCode(String code) {
    return 'التقييم $code';
  }

  @override
  String get profileCurrentPasswordRequired => 'كلمة المرور الحالية مطلوبة';

  @override
  String get profilePasswordSameAsCurrent => 'اختر كلمة مرور مختلفة عن الحالية';

  @override
  String get profilePasswordChanged => 'تم تغيير كلمة المرور';

  @override
  String get profileTempPasswordNotice =>
      'لقد سجّلت الدخول بكلمة مرور مؤقتة. يرجى اختيار كلمة مرور جديدة للمتابعة. أدخل كلمة المرور المؤقتة ككلمة المرور الحالية.';

  @override
  String get profileCurrentPassword => 'كلمة المرور الحالية';

  @override
  String get profileCurrentPasswordHint => 'أدخل كلمة المرور الحالية';

  @override
  String get profileNewPassword => 'كلمة المرور الجديدة';

  @override
  String get profileNewPasswordHint => '8 أحرف على الأقل';

  @override
  String get profileConfirmNewPassword => 'تأكيد كلمة المرور الجديدة';

  @override
  String get profileConfirmNewPasswordHint => 'أعد إدخال كلمة المرور الجديدة';

  @override
  String get profileUpdatePassword => 'تحديث كلمة المرور';

  @override
  String get profileNoPolicy => 'لم يتم نشر أي سياسة بعد';

  @override
  String get profilePrivacyPolicy => 'سياسة الخصوصية';

  @override
  String profileLastUpdated(String date) {
    return 'آخر تحديث $date';
  }

  @override
  String get profileRegionAll => 'الكل';

  @override
  String get profileRegionBrussels => 'بروكسل';

  @override
  String get profileRegionFlanders => 'فلاندرز';

  @override
  String get profileRegionWallonia => 'والونيا';

  @override
  String get profileSubsidiesEmptyTitle => 'لم يتم العثور على أي دعم';

  @override
  String get profileSubsidiesEmptyMessage => 'جرّب منطقة أخرى.';

  @override
  String profileUpTo(String amount) {
    return 'حتى $amount';
  }

  @override
  String get profileLearnMore => 'معرفة المزيد';

  @override
  String profileSubscribedTo(String name) {
    return 'أنت الآن مشترك في $name';
  }

  @override
  String get profilePaymentCancelled => 'تم إلغاء الدفع';

  @override
  String get profilePaymentFailed => 'فشل الدفع. يرجى المحاولة مرة أخرى.';

  @override
  String get profileCancelSubscription => 'إلغاء الاشتراك';

  @override
  String get profileCancelSubscriptionMessage =>
      'تظل خطتك نشطة حتى نهاية الفترة الحالية، ثم لن يتم تجديدها.';

  @override
  String get profileKeepPlan => 'الإبقاء على الخطة';

  @override
  String get profileSubscriptionEnding => 'سينتهي اشتراكك في نهاية الفترة';

  @override
  String get profileSubscriptionsUnavailable =>
      'الاشتراكات غير متاحة حاليًا. جميع الميزات مجانية.';

  @override
  String get profilePlans => 'الخطط';

  @override
  String get profileNoPlans => 'لا توجد خطط متاحة.';

  @override
  String get profileCurrentPlan => 'الخطة الحالية';

  @override
  String get profilePlanPremium => 'بريميوم';

  @override
  String get profilePlanFree => 'مجاني';

  @override
  String profileEndsOn(String date) {
    return 'ينتهي في $date (لن يتم التجديد)';
  }

  @override
  String profileRenewsOn(String date) {
    return 'يتجدد في $date';
  }

  @override
  String profileUpToAssets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حتى $count معدّة',
      many: 'حتى $count معدّة',
      few: 'حتى $count معدّات',
      two: 'حتى معدّتين',
      one: 'حتى معدّة واحدة',
      zero: 'بدون معدّات',
    );
    return '$_temp0';
  }

  @override
  String profileMessagesPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسالة يوميًا',
      many: '$count رسالة يوميًا',
      few: '$count رسائل يوميًا',
      two: 'رسالتان يوميًا',
      one: 'رسالة واحدة يوميًا',
      zero: 'لا رسائل يوميًا',
    );
    return '$_temp0';
  }

  @override
  String get profileStatusCurrent => 'الحالية';

  @override
  String get profileSubscribe => 'اشترك';

  @override
  String get profilePeriodMonth => 'شهر';

  @override
  String profilePeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شهر',
      many: '$count شهرًا',
      few: '$count أشهر',
      two: 'شهران',
      one: 'شهر واحد',
      zero: '$count شهر',
    );
    return '$_temp0';
  }

  @override
  String get splashTagline => 'نربط المهارات ونبني الثقة';
}
