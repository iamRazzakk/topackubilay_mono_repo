// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get activityTitle => 'Etkinlik';

  @override
  String get activityFilterAll => 'Tümü';

  @override
  String get activityFilterAwaitingPayment => 'Ödeme bekleniyor';

  @override
  String get activityFilterInProgress => 'Devam ediyor';

  @override
  String get activityFilterCompleted => 'Tamamlanan';

  @override
  String get activityEmptyTitle => 'Henüz iş yok';

  @override
  String get activityEmptyMessage =>
      'Bir hizmet sağlayıcının teklifini kabul edin, işleriniz burada görünecek.';

  @override
  String get activityProvider => 'Hizmet sağlayıcı';

  @override
  String get activityPayNow => 'Şimdi öde';

  @override
  String get activityPaymentProcessingMessage =>
      'Ödeme alındı. Stripe onaylıyor; işiniz birazdan güncellenecek.';

  @override
  String get activityPaymentProcessingTitle => 'İşleniyor';

  @override
  String get activityPaymentPaidMessage =>
      'Ödeme alındı. Para emanette güvenle tutuluyor.';

  @override
  String get activityPaymentPaidTitle => 'Ödendi';

  @override
  String get activityPaymentCancelled =>
      'Ödeme iptal edildi. Daha sonra Etkinlik bölümünden ödeyebilirsiniz.';

  @override
  String get activityPaymentFailedMessage =>
      'Ödeme başarısız. Lütfen tekrar deneyin.';

  @override
  String get activityPaymentFailedTitle => 'Ödeme başarısız';

  @override
  String get activityJobNotFound => 'Bu iş bulunamadı.';

  @override
  String get activityValidateDialogTitle =>
      'Onaylayıp ödemeyi serbest bırakmak istiyor musunuz?';

  @override
  String get activityValidateDialogMessage =>
      'Emanetteki para hizmet sağlayıcıya aktarılacak. Bu işlem geri alınamaz.';

  @override
  String get activityReleasePayment => 'Ödemeyi serbest bırak';

  @override
  String get activityWorkValidated =>
      'İş onaylandı. Ödeme hizmet sağlayıcıya aktarıldı.';

  @override
  String get activityRevisionDialogTitle => 'Düzeltme iste';

  @override
  String get activityRevisionDialogHint =>
      'Hâlâ yapılması gerekenleri açıklayın';

  @override
  String get activitySend => 'Gönder';

  @override
  String get activityRevisionRequested =>
      'Düzeltme istendi. Hizmet sağlayıcı bilgilendirildi.';

  @override
  String get activityDisputeDialogTitle => 'Anlaşmazlık bildir';

  @override
  String get activityDisputeDialogHint => 'Sorunu açıklayın (en az 3 karakter)';

  @override
  String get activityOpenDispute => 'Anlaşmazlık bildir';

  @override
  String get activityDisputeTooShort =>
      'Lütfen sorunu en az 3 karakterle açıklayın.';

  @override
  String get activityDisputeOpened =>
      'Anlaşmazlık bildirildi. Ekibimiz inceleyip sizinle iletişime geçecek.';

  @override
  String get activityCancelDialogTitle => 'Bu iş iptal edilsin mi?';

  @override
  String get activityCancelDialogMessage =>
      'İş iptal edilecek ve hizmet sağlayıcı bilgilendirilecek. Bu işlem geri alınamaz.';

  @override
  String get activityCancelJob => 'İşi iptal et';

  @override
  String get activityKeep => 'Vazgeç';

  @override
  String get activityJobCancelled => 'İş iptal edildi.';

  @override
  String get activityInvoiceOpenFailed => 'Fatura açılamadı.';

  @override
  String get activityReviewThanks => 'Değerlendirmeniz için teşekkürler!';

  @override
  String get activityTaskEvidenceTitle => 'İş kanıtı';

  @override
  String get activityEvidence => 'Kanıt';

  @override
  String get activityNoEvidence => 'Henüz kanıt gönderilmedi.';

  @override
  String get activityWorkSummary => 'İş özeti';

  @override
  String get activityNoSummary => 'Özet verilmedi.';

  @override
  String get activityNote => 'Not';

  @override
  String activitySubmittedAt(String date) {
    return 'Gönderildi: $date';
  }

  @override
  String get activityRevisionHistory => 'Düzeltme geçmişi';

  @override
  String get activityValidateButton => 'Onayla ve ödemeyi serbest bırak';

  @override
  String get activityRequestRevision => 'Düzeltme iste';

  @override
  String get activityWorkDetailsTitle => 'İş detayları';

  @override
  String get activityAmount => 'Tutar';

  @override
  String get activitySubtotal => 'Ara toplam';

  @override
  String get activityVat => 'KDV';

  @override
  String get activityTotal => 'Toplam';

  @override
  String get activityEscrowTracker => 'Emanet takibi';

  @override
  String activityPayAmount(String amount) {
    return '$amount öde';
  }

  @override
  String get activityReviewEvidence => 'Kanıtı incele';

  @override
  String get activityLeaveReview => 'Değerlendirme yap';

  @override
  String get activityDownloadInvoice => 'Faturayı indir';

  @override
  String get activityOpenChat => 'Sohbeti aç';

  @override
  String get activityCategory => 'Kategori';

  @override
  String get activityAddress => 'Adres';

  @override
  String get activityScheduled => 'Planlanan';

  @override
  String get activityCreated => 'Oluşturulma';

  @override
  String get activityCompletedOn => 'Tamamlanma';

  @override
  String activityStepOf(int step, int total, String label) {
    return 'Adım $step/$total · $label';
  }

  @override
  String get activityStatusAwaitingPayment => 'Ödeme bekleniyor';

  @override
  String get activityStatusEscrowFunded => 'Emanet yatırıldı';

  @override
  String get activityStatusAssigned => 'Atandı';

  @override
  String get activityStatusInProgress => 'Devam ediyor';

  @override
  String get activityStatusEvidenceSubmitted => 'Kanıt gönderildi';

  @override
  String get activityStatusCompleted => 'Tamamlandı';

  @override
  String get activityStatusPaidOut => 'Ödendi';

  @override
  String get activityStatusDisputed => 'Anlaşmazlıkta';

  @override
  String get activityStatusRefunded => 'İade edildi';

  @override
  String get activityStatusCancelled => 'İptal edildi';

  @override
  String get activityRateTitle => 'İşi değerlendirin';

  @override
  String get activityChooseRating => 'Bir puan seçin';

  @override
  String get activityReviewHint =>
      'Deneyiminizi başkalarıyla paylaşın (isteğe bağlı)';

  @override
  String get activitySubmit => 'Gönder';

  @override
  String get agendaTitlePlanner => 'Planlayıcı';

  @override
  String get agendaTitleAssigned => 'Atanan görevler';

  @override
  String get agendaSegmentUpcoming => 'Yaklaşan';

  @override
  String get agendaSegmentInProgress => 'Devam ediyor';

  @override
  String get agendaSegmentReview => 'İncelemede';

  @override
  String get agendaSegmentDone => 'Tamamlanan';

  @override
  String get agendaEmptyUpcoming => 'Yaklaşan iş yok';

  @override
  String get agendaEmptyInProgress => 'Devam eden iş yok';

  @override
  String get agendaEmptyReview => 'İncelemede iş yok';

  @override
  String get agendaEmptyDone => 'Tamamlanan iş yok';

  @override
  String get agendaEmptyMessage =>
      'İşler bu aşamaya geldiğinde burada görünecek.';

  @override
  String get agendaStartJob => 'İşi başlat';

  @override
  String agendaStartJobMessage(String title) {
    return '\"$title\" şimdi başlatılsın mı? Müşteriye işin başladığı bildirilecek.';
  }

  @override
  String get agendaStart => 'Başlat';

  @override
  String get agendaJobStarted => 'İş başlatıldı';

  @override
  String get agendaMap => 'Harita';

  @override
  String get agendaChat => 'Sohbet';

  @override
  String get agendaSubmitEvidence => 'Kanıt gönder';

  @override
  String get agendaJobNotFound => 'Bu iş bulunamadı.';

  @override
  String agendaMaxPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En fazla $count fotoğraf ekleyebilirsiniz.',
      one: 'En fazla $count fotoğraf ekleyebilirsiniz.',
    );
    return '$_temp0';
  }

  @override
  String get agendaWaitUploads =>
      'Lütfen tüm fotoğraflar yüklenene kadar bekleyin.';

  @override
  String get agendaUploadsFailed =>
      'Bazı fotoğraflar yüklenemedi. Tekrar denemek için dokunun veya kaldırın.';

  @override
  String get agendaEvidenceSubmitted =>
      'Kanıtlar gönderildi. Müşteri işinizi inceleyecek.';

  @override
  String get agendaEvidenceTitle => 'İş kanıtı';

  @override
  String get agendaEvidenceLocked =>
      'Kanıtlar yalnızca iş devam ederken gönderilebilir.';

  @override
  String get agendaRevisionRequests => 'Düzeltme talepleri';

  @override
  String get agendaSubmittedReport => 'Gönderilen rapor';

  @override
  String get agendaSummary => 'Özet';

  @override
  String get agendaNote => 'Not';

  @override
  String get agendaFormTitle => 'İşi bitir ve kanıt gönder';

  @override
  String get agendaSummaryHint => 'Ne yapıldı?';

  @override
  String get agendaNoteOptional => 'Not (isteğe bağlı)';

  @override
  String get agendaNoteHint => 'Müşterinin bilmesi gerekenler';

  @override
  String get agendaPhotos => 'Fotoğraflar';

  @override
  String agendaUploadingProgress(int uploading, int total) {
    return '$total fotoğraftan $uploading tanesi yükleniyor…';
  }

  @override
  String get agendaSaveReport => 'Raporu kaydet';

  @override
  String get agendaAddPhoto => 'Ekle';

  @override
  String get agendaTakePhoto => 'Fotoğraf çek';

  @override
  String get agendaChooseGallery => 'Galeriden seç';

  @override
  String get artisanTitle => 'Ustalar';

  @override
  String get artisanFilterAll => 'Tümü';

  @override
  String get artisanFilterTechnicians => 'Teknisyenler';

  @override
  String get artisanFilterCompanies => 'Şirketler';

  @override
  String get artisanEmptyTitle => 'Usta bulunamadı';

  @override
  String get artisanEmptyMessage => 'Burada henüz teknisyen veya şirket yok.';

  @override
  String get artisanChat => 'Sohbet';

  @override
  String artisanJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count iş',
      one: '1 iş',
    );
    return '$_temp0';
  }

  @override
  String artisanCategoryCompany(String category) {
    return '$category · Şirket';
  }

  @override
  String artisanPriceFrom(String price) {
    return 'Başlangıç $price';
  }

  @override
  String get artisanCompany => 'Şirket';

  @override
  String get artisanTechnician => 'Teknisyen';

  @override
  String get artisanChatRequestQuote => 'Sohbet et ve teklif iste';

  @override
  String get artisanNoProjects => 'Henüz proje yok';

  @override
  String get artisanNoReviews => 'Henüz değerlendirme yok';

  @override
  String get artisanHoursAlways => 'Her zaman';

  @override
  String get artisanInQueue => 'Sırada';

  @override
  String get artisanProjectsDone => 'Tamamlanan projeler';

  @override
  String get artisanOpenHours => 'Çalışma saatleri';

  @override
  String get artisanPriceFromLabel => 'Başlangıç fiyatı';

  @override
  String get artisanDispatchZone => 'Hizmet bölgesi';

  @override
  String get artisanDistance => 'Mesafe';

  @override
  String get artisanPhone => 'Telefon';

  @override
  String get artisanEmail => 'E-posta';

  @override
  String get artisanTabServices => 'Hizmetler';

  @override
  String get artisanTabOldProjects => 'Önceki projeler';

  @override
  String get artisanTabReviews => 'Değerlendirmeler';

  @override
  String get artisanNoServices => 'Listelenmiş hizmet yok';

  @override
  String get artisanEmergency => 'Acil';

  @override
  String get artisanRegular => 'Normal';

  @override
  String get artisanFromLower => 'başlangıç';

  @override
  String artisanCompletedOn(String date) {
    return 'Tamamlandı: $date';
  }

  @override
  String get artisanViewDetails => 'Ayrıntıları gör';

  @override
  String get artisanProjectDetails => 'Proje ayrıntıları';

  @override
  String get artisanProjectNotFound => 'Proje bulunamadı';

  @override
  String get artisanProjectUnavailable => 'Bu proje artık mevcut değil.';

  @override
  String get artisanStart => 'Başlangıç';

  @override
  String get artisanEnd => 'Bitiş';

  @override
  String get artisanCustomerReview => 'Müşteri değerlendirmesi';

  @override
  String get artisanStatusCompleted => 'Tamamlandı';

  @override
  String get artisanStatusPaidOut => 'Ödendi';

  @override
  String get artisanProfileUnavailable => 'Bu profil kullanılamıyor.';

  @override
  String get artisanClose => 'Kapat';

  @override
  String get authChooseRoleTitle => 'Rolünüzü seçin';

  @override
  String get authChooseRoleSubtitle => 'Belwork\'ü nasıl kullanacaksınız?';

  @override
  String get authRoleCustomer => 'Müşteri';

  @override
  String get authRoleCustomerSubtitle => 'Güvenilir ustalar bulun';

  @override
  String get authRoleTechnician => 'Teknisyen';

  @override
  String get authRoleTechnicianSubtitle => 'Yakınınızdaki işleri alın';

  @override
  String get authForgotPasswordTitle => 'Şifrenizi mi unuttunuz?';

  @override
  String get authForgotPasswordSubtitle =>
      'E-posta adresinizi girin, size 6 haneli bir kod gönderelim.';

  @override
  String get authEmail => 'E-posta';

  @override
  String get authSendCode => 'Kodu gönder';

  @override
  String get authLoginTitle => 'Tekrar hoş geldiniz';

  @override
  String get authLoginSubtitle => 'Devam etmek için giriş yapın';

  @override
  String get authPassword => 'Şifre';

  @override
  String get authRememberMe => 'Beni hatırla';

  @override
  String get authSignIn => 'Giriş yap';

  @override
  String get authNoAccount => 'Hesabınız yok mu?';

  @override
  String get authSignUp => 'Kaydol';

  @override
  String get authPrivacyPolicies => 'Gizlilik ve politikalar';

  @override
  String get authResetPasswordTitle => 'Şifreyi sıfırla';

  @override
  String authResetPasswordSubtitle(String email) {
    return '$email adresine gönderilen kodu girin ve yeni bir şifre belirleyin.';
  }

  @override
  String get authVerificationCode => 'Doğrulama kodu';

  @override
  String get authNewPassword => 'Yeni şifre';

  @override
  String get authConfirmNewPassword => 'Yeni şifreyi onaylayın';

  @override
  String authResendCodeIn(int seconds) {
    return 'Kodu $seconds sn sonra tekrar gönder';
  }

  @override
  String get authResendCode => 'Kodu tekrar gönder';

  @override
  String get authApplicationRejected => 'Başvuru reddedildi';

  @override
  String get authAccountUnderReview => 'Hesap inceleniyor';

  @override
  String get authApplicationNotApproved => 'Teknisyen başvurunuz onaylanmadı.';

  @override
  String authUnderReviewMessage(String name) {
    return 'Kaydolduğunuz için teşekkürler, $name! Ekibimiz KDV numaranızı ve CBE belgenizi kontrol ediyor. Hesabınız onaylanır onaylanmaz Belwork\'ü kullanabilirsiniz.';
  }

  @override
  String authRejectionReason(String reason) {
    return 'Neden: $reason';
  }

  @override
  String get authCheckStatus => 'Durumu kontrol et';

  @override
  String get authLogOut => 'Çıkış yap';

  @override
  String get authRegisterTitle => 'Hesap oluştur';

  @override
  String get authRegisterTechnicianSubtitle =>
      'Teknisyen hesabı — etkinleştirmeden önce ekibimiz tarafından incelenir';

  @override
  String get authRegisterCustomerSubtitle => 'Müşteri hesabı';

  @override
  String get authCorporateEmail => 'Kurumsal e-posta';

  @override
  String get authFullName => 'Ad soyad';

  @override
  String get authFullNameHint => 'Ayşe Yılmaz';

  @override
  String get authCorporateVat => 'Şirket KDV numarası';

  @override
  String get authCbeRequirement => 'CBE güvenlik gereksinimi';

  @override
  String get authCbeUpload =>
      'CBE belgesini yükleyin (PDF veya görsel, en fazla 10 MB)';

  @override
  String get authCbeRequired => 'CBE belgesi zorunludur';

  @override
  String get authPasswordHint => 'En az 8 karakter';

  @override
  String get authConfirmPassword => 'Şifreyi onaylayın';

  @override
  String get authConfirmPasswordHint => 'Şifrenizi tekrarlayın';

  @override
  String get authCreateAccountButton => 'Hesap oluştur';

  @override
  String get authHaveAccount => 'Zaten hesabınız var mı?';

  @override
  String get authCodeResent => 'E-posta adresinize yeni bir kod gönderildi.';

  @override
  String get authPasswordUpdated =>
      'Şifre güncellendi. Yeni şifrenizle giriş yapın.';

  @override
  String get authAccountApproved => 'Hesabınız onaylandı. Hoş geldiniz!';

  @override
  String get authApplicationRejectedInfo => 'Başvurunuz reddedildi.';

  @override
  String get authStillUnderReview => 'Hesabınız hâlâ inceleniyor.';

  @override
  String get authFileReadError =>
      'Bu dosya okunamadı. Başka bir dosya deneyin.';

  @override
  String get authFileTooLarge => 'Dosya çok büyük (en fazla 10 MB).';

  @override
  String authCbeUploadFailed(String error) {
    return 'Hesap oluşturuldu ancak CBE belgesi yüklenemedi: $error';
  }

  @override
  String get chatMessagesTitle => 'Mesajlar';

  @override
  String get chatListEmptyTitle => 'Henüz sohbet yok';

  @override
  String get chatListEmptyMessage =>
      'Müşteriler ve teknisyenlerle sohbetleriniz burada görünecek.';

  @override
  String get chatTyping => 'yazıyor…';

  @override
  String get chatConversationFallback => 'Sohbet';

  @override
  String get chatNoMessagesYet => 'Henüz mesaj yok';

  @override
  String get chatEmptyMessage => 'Sohbeti başlatmak için merhaba deyin.';

  @override
  String get chatAttachment => 'Ek';

  @override
  String get chatPhoto => 'Fotoğraf';

  @override
  String chatPreviewQuotation(String title) {
    return 'Teklif: $title';
  }

  @override
  String get chatPhotoLibrary => 'Fotoğraf arşivi';

  @override
  String get chatTakePhoto => 'Fotoğraf çek';

  @override
  String get chatAttachPhoto => 'Fotoğraf ekle';

  @override
  String get chatSendQuotation => 'Teklif gönder';

  @override
  String get chatMessageHint => 'Bir mesaj yazın…';

  @override
  String get chatFileCannotOpen => 'Bu dosya açılamıyor.';

  @override
  String get chatPaymentConfirming =>
      'Ödeme alındı. Stripe onaylıyor; işiniz birazdan güncellenecek.';

  @override
  String get chatPaymentBooked => 'Ödeme alındı. İşiniz rezerve edildi.';

  @override
  String get chatQuotationAcceptedPayLater =>
      'Teklif kabul edildi. Ödemeyi etkinliğinizden tamamlayabilirsiniz.';

  @override
  String get chatPaymentFailed =>
      'Ödeme başarısız. Etkinliğinizden tekrar deneyin.';

  @override
  String get chatDeclineTitle => 'Teklif reddedilsin mi?';

  @override
  String chatDeclineMessage(String title) {
    return 'Teknisyene \"$title\" teklifini reddettiğiniz bildirilecek.';
  }

  @override
  String get chatDecline => 'Reddet';

  @override
  String get chatQuotationDeclined => 'Teklif reddedildi.';

  @override
  String get chatWithdrawTitle => 'Teklif geri çekilsin mi?';

  @override
  String chatWithdrawMessage(String title) {
    return 'Müşteri artık \"$title\" teklifini kabul edemeyecek.';
  }

  @override
  String get chatWithdraw => 'Geri çek';

  @override
  String get chatQuotationWithdrawn => 'Teklif geri çekildi.';

  @override
  String get chatQuotationSent => 'Teklif gönderildi.';

  @override
  String get chatTitleRequired => 'Başlık gerekli';

  @override
  String get chatHoursRequired => 'İşçilik saati gerekli';

  @override
  String get chatHoursMin => 'İşçilik saati en az 0,25 olmalıdır';

  @override
  String get chatRateRequired => 'Saatlik ücret gerekli';

  @override
  String get chatRateMin => 'Saatlik ücret en az 0 olmalıdır';

  @override
  String get chatAmountMin => 'Tutar en az 0 olmalıdır';

  @override
  String get chatEnterNumber => 'Bir sayı girin';

  @override
  String chatLabourLine(String hours, String rate) {
    return 'İşçilik ($hours sa × $rate)';
  }

  @override
  String get chatLabour => 'İşçilik';

  @override
  String get chatParts => 'Parçalar';

  @override
  String get chatMaterial => 'Malzeme';

  @override
  String get chatSubtotal => 'Ara toplam';

  @override
  String chatVatRate(String rate) {
    return 'KDV %$rate';
  }

  @override
  String get chatVat => 'KDV';

  @override
  String chatPercent(int rate) {
    return '%$rate';
  }

  @override
  String get chatTotal => 'Toplam';

  @override
  String get chatAcceptAndPay => 'Kabul et ve öde';

  @override
  String get chatStatusSent => 'Karar bekleniyor';

  @override
  String get chatStatusAccepted => 'Kabul edildi';

  @override
  String get chatStatusDeclined => 'Reddedildi';

  @override
  String get chatStatusWithdrawn => 'Geri çekildi';

  @override
  String get chatQuoteTitleLabel => 'Başlık';

  @override
  String get chatQuoteTitleHint => 'ör. Kombi tamiri';

  @override
  String get chatQuoteDescriptionLabel => 'Açıklama (isteğe bağlı)';

  @override
  String get chatQuoteDescriptionHint => 'İşin kapsamı';

  @override
  String get chatQuoteHoursLabel => 'İşçilik saati';

  @override
  String get chatQuoteRateLabel => 'Saatlik ücret (€)';

  @override
  String get chatQuotePartsLabel => 'Parçalar (€)';

  @override
  String get chatQuoteMaterialLabel => 'Malzeme (€)';

  @override
  String get chatQuoteFinalTotalNote =>
      'Nihai toplam, teklif gönderildiğinde Belwork tarafından hesaplanır.';

  @override
  String get chatCloseImage => 'Kapat';

  @override
  String get commonContinue => 'Devam';

  @override
  String get commonCancel => 'İptal';

  @override
  String get commonSave => 'Kaydet';

  @override
  String get commonRetry => 'Tekrar dene';

  @override
  String get commonOk => 'Tamam';

  @override
  String get commonDismiss => 'Kapat';

  @override
  String get languageTitle => 'Dilinizi seçin';

  @override
  String get languageSubtitle =>
      'Daha sonra profilinizden değiştirebilirsiniz.';

  @override
  String get languageMenu => 'Dil';

  @override
  String get languageSaved => 'Dil güncellendi';

  @override
  String get coreAppTagline => 'Yetenekleri birleştiriyor, güven inşa ediyoruz';

  @override
  String get coreGenericError => 'Bir sorun oluştu. Lütfen tekrar deneyin.';

  @override
  String get coreNoInternet =>
      'İnternet bağlantısı yok. Ağınızı kontrol edip tekrar deneyin.';

  @override
  String get coreSessionExpired =>
      'Oturumunuzun süresi doldu. Lütfen tekrar giriş yapın.';

  @override
  String get coreRetry => 'Tekrar dene';

  @override
  String get coreGoHome => 'Ana sayfaya git';

  @override
  String get coreSubmit => 'Gönder';

  @override
  String get coreSeeAll => 'Tümünü gör';

  @override
  String get coreConfirm => 'Onayla';

  @override
  String get coreAppealFalseReview => 'Sahte yorum';

  @override
  String get coreAppealAbuse => 'Kötüye kullanım';

  @override
  String get coreAppealOffTopic => 'Konu dışı';

  @override
  String get coreAppealMisleading => 'Yanıltıcı';

  @override
  String get coreAppealPolicyViolation => 'Politika ihlali';

  @override
  String get coreAppealSpam => 'Spam';

  @override
  String get coreAppealMistake => 'Hata';

  @override
  String get coreAppealOther => 'Diğer';

  @override
  String get coreNoConnectionTitle => 'Bağlantı yok';

  @override
  String get coreErrorNoInternetTitle => 'İnternet bağlantısı yok';

  @override
  String get coreErrorTitle => 'Bir sorun oluştu';

  @override
  String get coreEmptyTitle => 'Henüz burada bir şey yok';

  @override
  String get coreFieldRequired => 'Bu alan zorunludur';

  @override
  String coreValidationLabelRequired(String label) {
    return '$label zorunludur';
  }

  @override
  String get coreValidationEmailRequired => 'E-posta zorunludur';

  @override
  String get coreValidationEmailInvalid => 'Geçerli bir e-posta adresi girin';

  @override
  String get coreValidationPasswordRequired => 'Şifre zorunludur';

  @override
  String coreValidationMinChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En az $count karakter kullanın',
    );
    return '$_temp0';
  }

  @override
  String coreValidationMaxChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En fazla $count karakter kullanın',
    );
    return '$_temp0';
  }

  @override
  String get coreValidationConfirmPassword => 'Şifrenizi onaylayın';

  @override
  String get coreValidationPasswordsMismatch => 'Şifreler eşleşmiyor';

  @override
  String get coreValidationFullNameRequired => 'Ad soyad zorunludur';

  @override
  String get coreValidationFullNameShort => 'Adınızı ve soyadınızı girin';

  @override
  String get coreValidationVatRequired => 'Şirket KDV numarası zorunludur';

  @override
  String get coreValidationVatInvalid =>
      'Geçerli bir KDV numarası girin, ör. BE0123456789';

  @override
  String get coreValidationPhoneRequired => 'Telefon numarası zorunludur';

  @override
  String get coreValidationPhoneInvalid => 'Geçerli bir telefon numarası girin';

  @override
  String get coreValidationValue => 'Değer';

  @override
  String get coreValidationNumberInvalid => 'Bir sayı girin';

  @override
  String coreValidationMin(String label, String min) {
    return '$label en az $min olmalıdır';
  }

  @override
  String coreValidationMax(String label, String max) {
    return '$label en fazla $max olmalıdır';
  }

  @override
  String get coreValidationOtp => '6 haneli kodu girin';

  @override
  String get corePaymentsNotConfigured =>
      'Ödemeler henüz yapılandırılmadı. Lütfen daha sonra tekrar deneyin.';

  @override
  String get corePaymentFailed => 'Ödeme başarısız oldu.';

  @override
  String get corePaymentFailedRetry =>
      'Ödeme başarısız oldu. Lütfen tekrar deneyin.';

  @override
  String get corePaymentNotStarted =>
      'Ödeme başlatılamadı. İş sayfasından tekrar deneyin.';

  @override
  String get corePhotoCameraDenied =>
      'Fotoğraf eklemek için telefon ayarlarından kamera erişimine izin verin.';

  @override
  String get corePhotoGalleryDenied =>
      'Fotoğraf eklemek için telefon ayarlarından fotoğraf erişimine izin verin.';

  @override
  String get corePhotoCameraFailed => 'Kamera açılamadı.';

  @override
  String get corePhotoGalleryFailed => 'Galeri açılamadı.';

  @override
  String get coreLinkPhoneFailed => 'Telefon uygulaması açılamadı.';

  @override
  String get coreLinkFailed => 'Bağlantı açılamadı.';

  @override
  String coreHourly(String amount) {
    return '$amount/saat';
  }

  @override
  String get coreYesterday => 'Dün';

  @override
  String get coreJustNow => 'Az önce';

  @override
  String coreMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dk önce',
    );
    return '$_temp0';
  }

  @override
  String coreHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sa önce',
    );
    return '$_temp0';
  }

  @override
  String coreDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün önce',
    );
    return '$_temp0';
  }

  @override
  String get customerProfileTitle => 'Müşteri profili';

  @override
  String get customerProfileFallbackName => 'Müşteri';

  @override
  String get customerProfileReviewsHeading =>
      'Bu müşteri hakkındaki değerlendirmeler';

  @override
  String get customerProfileEmptyTitle => 'Henüz değerlendirme yok';

  @override
  String get customerProfileEmptyMessage =>
      'Diğer hizmet sağlayıcılar bu müşteriyi henüz değerlendirmedi.';

  @override
  String get customerProfileChatQuote => 'Sohbet et ve teklif gönder';

  @override
  String get customerProfileNoRatings => 'Puan yok';

  @override
  String get errorNoInternetTitle => 'İnternet bağlantısı yok';

  @override
  String get errorNoInternetMessage =>
      'İnternet bağlantısı yok. Ağınızı kontrol edip tekrar deneyin.';

  @override
  String get errorRetry => 'Tekrar dene';

  @override
  String get errorGoHome => 'Ana sayfaya git';

  @override
  String get errorNoDataTitle => 'Hay aksi!';

  @override
  String get errorNoDataMessage => 'Burada henüz veri yok.';

  @override
  String get errorNotFoundTitle => 'Bu sayfayı bulamıyoruz';

  @override
  String get errorNotFoundMessage =>
      'Aradığınız sayfa taşınmış veya artık mevcut değil.';

  @override
  String get homeAllServices => 'Tüm hizmetler';

  @override
  String get homeSearchServices => 'Hizmet ara';

  @override
  String get homeNoServices => 'Henüz hizmet yok';

  @override
  String get homeNoMatchingServices => 'Eşleşen hizmet yok';

  @override
  String get homeTryAnotherSearch => 'Başka bir arama terimi deneyin.';

  @override
  String get homeEmptyMessage => 'Kategoriler ve ustalar burada görünecek.';

  @override
  String get homeGoodMorning => 'Günaydın';

  @override
  String get homeGoodAfternoon => 'Tünaydın';

  @override
  String get homeGoodEvening => 'İyi akşamlar';

  @override
  String get homeWelcome => 'Hoş geldiniz';

  @override
  String homeHiName(String name) {
    return 'Merhaba $name';
  }

  @override
  String get homeNotifications => 'Bildirimler';

  @override
  String get homeServiceCategories => 'Hizmet kategorileri';

  @override
  String get homeSeeAll => 'Tümünü gör';

  @override
  String get homeRecommendedArtisans => 'Önerilen ustalar';

  @override
  String get homeViewAll => 'Tümünü görüntüle';

  @override
  String get homeInquireQuote => 'Teklif iste';

  @override
  String get homeService247 => '7/24 HİZMET';

  @override
  String get homeUrgentHelp => 'Acil yardıma mı ihtiyacınız var?';

  @override
  String get homeSosMessage =>
      'SOS çağrısı gönderin, yakındaki ustalar yanıt versin.';

  @override
  String get homeRequestDispatch => 'Ekip çağır';

  @override
  String homeRatesFrom(String rate) {
    return '$rate başlayan fiyatlarla';
  }

  @override
  String get mainNavHome => 'Ana sayfa';

  @override
  String get mainNavManage => 'Yönet';

  @override
  String get mainNavPlanner => 'Planlayıcı';

  @override
  String get mainNavAgenda => 'Ajanda';

  @override
  String get mainNavActivity => 'Etkinlik';

  @override
  String get mainNavChat => 'Sohbet';

  @override
  String get mainNavProfile => 'Profil';

  @override
  String get manageTitle => 'Yönet';

  @override
  String get manageHoursTitle => 'Çalışma saatleri';

  @override
  String get manageHoursSubtitle => 'Müşterilerin sizi ne zaman ayırtabileceği';

  @override
  String get manageOpens => 'Açılış';

  @override
  String get manageCloses => 'Kapanış';

  @override
  String get manageSaveHours => 'Saatleri kaydet';

  @override
  String get manageZoneTitle => 'Hizmet bölgesi';

  @override
  String get manageZoneSubtitle => 'İşler için ne kadar uzağa gidiyorsunuz';

  @override
  String manageDistanceKm(int km) {
    return '$km km';
  }

  @override
  String get manageSaveZone => 'Bölgeyi kaydet';

  @override
  String get manageRouteTitle => 'Güzergâh fırsatları';

  @override
  String get manageRouteSubtitle => 'Güzergâhınızdaki işler için teklif alın';

  @override
  String get manageRouteEnable => 'Güzergâh fırsatlarını etkinleştir';

  @override
  String get manageCategoriesTitle => 'Kategoriler';

  @override
  String get manageCategoriesSubtitle => 'Çalıştığınız alanlar';

  @override
  String get manageNoCategories => 'Kullanılabilir kategori yok.';

  @override
  String get manageSaveCategories => 'Kategorileri kaydet';

  @override
  String get manageServicesTitle => 'Hizmetler';

  @override
  String get manageServicesSubtitle => 'Sunduğunuz fiyatlı hizmetler';

  @override
  String get manageNoServices => 'Henüz hizmet yok. İlk hizmetinizi ekleyin.';

  @override
  String get manageAddService => 'Hizmet ekle';

  @override
  String get manageEditService => 'Hizmeti düzenle';

  @override
  String get manageLevelRegular => 'Standart';

  @override
  String get manageLevelEmergency => 'Acil';

  @override
  String get manageEdit => 'Düzenle';

  @override
  String get manageDelete => 'Sil';

  @override
  String get manageDeleteServiceTitle => 'Hizmeti sil';

  @override
  String manageDeleteServiceMessage(String name) {
    return '\"$name\" hizmetlerinizden kaldırılsın mı?';
  }

  @override
  String get manageVerificationTitle => 'Doğrulama';

  @override
  String get manageVerificationSubtitle => 'KDV ve CBE kaydı';

  @override
  String get manageVatLabel => 'Şirket KDV numarası';

  @override
  String get manageSaveVat => 'KDV kaydet';

  @override
  String get manageCbeDocument => 'CBE belgesi';

  @override
  String get manageNoDocument => 'Belge yüklenmedi';

  @override
  String get manageUploadNew => 'Yeni yükle';

  @override
  String get manageStatusVerified => 'Doğrulandı';

  @override
  String get manageStatusBlocked => 'Engellendi';

  @override
  String get manageStatusRejected => 'Reddedildi';

  @override
  String get manageStatusPending => 'Beklemede';

  @override
  String get manageHoursInvalid =>
      'Kapanış saati açılış saatinden sonra olmalı.';

  @override
  String get manageHoursSaved => 'Çalışma saatleri kaydedildi';

  @override
  String get manageZoneSaved => 'Hizmet bölgesi kaydedildi';

  @override
  String get manageRouteSaved => 'Güzergâh fırsatları kaydedildi';

  @override
  String get manageSelectCategory => 'En az bir kategori seçin.';

  @override
  String get manageCategoriesSaved => 'Kategoriler kaydedildi';

  @override
  String get manageServiceAdded => 'Hizmet eklendi';

  @override
  String get manageServiceUpdated => 'Hizmet güncellendi';

  @override
  String get manageServiceRemoved => 'Hizmet kaldırıldı';

  @override
  String get manageVatRequired => 'Şirket KDV numarası zorunludur.';

  @override
  String get manageVatSaved => 'KDV numarası kaydedildi';

  @override
  String get manageFilePickerError => 'Dosya seçici açılamadı.';

  @override
  String get manageCbeUploaded => 'CBE belgesi yüklendi';

  @override
  String get manageFileReadError => 'Seçilen dosya okunamadı.';

  @override
  String get manageServiceName => 'Hizmet adı';

  @override
  String get manageServiceNameHint => 'ör. Kombi bakımı';

  @override
  String get managePriceLabel => 'Fiyat (€)';

  @override
  String get managePrice => 'Fiyat';

  @override
  String get manageLevel => 'Seviye';

  @override
  String get manageSaveChanges => 'Değişiklikleri kaydet';

  @override
  String get modelsRoleCustomer => 'Müşteri';

  @override
  String get modelsRoleTechnician => 'Teknisyen';

  @override
  String get modelsRoleEmployee => 'Çalışan';

  @override
  String get modelsRoleCompanyAdmin => 'Şirket yöneticisi';

  @override
  String get modelsRoleAdmin => 'Yönetici';

  @override
  String get modelsJobAwaitingPayment => 'Ödeme bekleniyor';

  @override
  String get modelsJobEscrowFunded => 'Emanet yatırıldı';

  @override
  String get modelsJobAssigned => 'Atandı';

  @override
  String get modelsJobInProgress => 'Devam ediyor';

  @override
  String get modelsJobEvidenceSubmitted => 'Kanıt gönderildi';

  @override
  String get modelsJobCompleted => 'Tamamlandı';

  @override
  String get modelsJobPaidOut => 'Ödendi';

  @override
  String get modelsJobDisputed => 'İtirazlı';

  @override
  String get modelsJobRefunded => 'İade edildi';

  @override
  String get modelsJobCancelled => 'İptal edildi';

  @override
  String get modelsQuotationAwaitingDecision => 'Karar bekleniyor';

  @override
  String get modelsQuotationAccepted => 'Kabul edildi';

  @override
  String get modelsQuotationDeclined => 'Reddedildi';

  @override
  String get modelsQuotationWithdrawn => 'Geri çekildi';

  @override
  String get modelsAppealUnderReview => 'İnceleniyor';

  @override
  String get modelsAppealReviewRemoved => 'Yorum kaldırıldı';

  @override
  String get modelsAppealDismissed => 'Reddedildi';

  @override
  String get modelsAssetDispatch => 'Servis çağrısı';

  @override
  String get modelsAssetAnnualRecurring => 'Yıllık tekrarlanan';

  @override
  String get modelsPeriodMonth => 'ay';

  @override
  String modelsPeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ay',
    );
    return '$_temp0';
  }

  @override
  String get modelsArtisanCompany => 'Şirket';

  @override
  String get notificationsTitle => 'Bildirimler';

  @override
  String get notificationsMarkAllRead => 'Tümünü okundu işaretle';

  @override
  String get notificationsEmptyTitle => 'Bildirim yok';

  @override
  String get notificationsEmptyMessage =>
      'İşleriniz ve mesajlarınızla ilgili güncellemeler burada görünecek.';

  @override
  String get notificationsDelete => 'Sil';

  @override
  String get opportunitiesHello => 'Merhaba';

  @override
  String opportunitiesHelloName(String name) {
    return 'Merhaba, $name';
  }

  @override
  String get opportunitiesSubtitle => 'Güzergâhımdaki fırsatlar';

  @override
  String get opportunitiesNotifications => 'Bildirimler';

  @override
  String get opportunitiesFilterAll => 'Tümü';

  @override
  String get opportunitiesAnnualRecurring => 'Yıllık tekrarlanan';

  @override
  String get opportunitiesDispatch => 'Çağrı';

  @override
  String get opportunitiesEmptyTitle => 'Şu anda fırsat yok';

  @override
  String get opportunitiesEmptyMessage =>
      'Güzergâhınıza yakın yeni talepler burada görünecek.';

  @override
  String get opportunitiesUrgencyLow => 'Düşük';

  @override
  String get opportunitiesUrgencyMedium => 'Orta';

  @override
  String get opportunitiesUrgencyHigh => 'Yüksek';

  @override
  String get plannerTitle => 'Planlayıcı';

  @override
  String get plannerAddAsset => 'Ekipman ekle';

  @override
  String get plannerEditAsset => 'Ekipmanı düzenle';

  @override
  String get plannerEmptyTitle => 'Henüz ekipman yok';

  @override
  String get plannerEmptyMessage =>
      'Muayeneleri planlamak ve teklif almak için kombinizi, çatınızı veya herhangi bir ekipmanı ekleyin.';

  @override
  String get plannerUncategorised => 'Kategorisiz';

  @override
  String get plannerUrgency => 'Aciliyet';

  @override
  String get plannerUrgencyHigh => 'Yüksek';

  @override
  String get plannerUrgencyMedium => 'Orta';

  @override
  String get plannerUrgencyLow => 'Düşük';

  @override
  String get plannerUrgencyHighTag => 'Yüksek aciliyet';

  @override
  String get plannerUrgencyMediumTag => 'Orta aciliyet';

  @override
  String get plannerUrgencyLowTag => 'Düşük aciliyet';

  @override
  String get plannerKindAnnualRecurring => 'Yıllık tekrarlanan';

  @override
  String get plannerKindAnnual => 'Yıllık';

  @override
  String get plannerKindDispatch => 'Çağrı';

  @override
  String plannerOffersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teklif',
      one: '1 teklif',
    );
    return '$_temp0';
  }

  @override
  String get plannerAssetName => 'Ekipman adı';

  @override
  String get plannerAssetNameRequired => 'Ekipman adı zorunludur';

  @override
  String get plannerAssetNameHint => 'ör. Doğalgaz kombisi, Çatı, Isı pompası';

  @override
  String get plannerType => 'Tür';

  @override
  String get plannerAnnualHelp =>
      'Yıllık muayene: tarihten önce size ve hizmet verenlere hatırlatırız.';

  @override
  String get plannerDispatchHelp =>
      'Tek seferlik talep: yakınınızdaki hizmet verenler şimdi bilgilendirilir.';

  @override
  String get plannerMonth => 'Ay';

  @override
  String get plannerDay => 'Gün';

  @override
  String get plannerChooseMonth => 'Bir ay seçin';

  @override
  String get plannerChooseDay => 'Bir gün seçin';

  @override
  String get plannerCategory => 'Kategori';

  @override
  String get plannerChooseCategory => 'Bir kategori seçin';

  @override
  String get plannerCategoriesError => 'Kategoriler yüklenemedi.';

  @override
  String get plannerRetry => 'Tekrar dene';

  @override
  String get plannerDescription => 'Açıklama';

  @override
  String get plannerDescriptionHint =>
      'Marka, model, yaş, yapılması gerekenler...';

  @override
  String get plannerAddress => 'Adres';

  @override
  String get plannerAddressHint => 'Sokak, numara, posta kodu, şehir';

  @override
  String get plannerPhotos => 'Fotoğraflar';

  @override
  String get plannerAddPhoto => 'Ekle';

  @override
  String get plannerSaveChanges => 'Değişiklikleri kaydet';

  @override
  String plannerMaxPhotos(int max) {
    return 'En fazla $max fotoğraf ekleyebilirsiniz.';
  }

  @override
  String get plannerAssetUpdated => 'Ekipman güncellendi.';

  @override
  String get plannerAssetAdded =>
      'Ekipman eklendi. Yakınınızdaki hizmet verenler artık teklif gönderebilir.';

  @override
  String get plannerPaymentConfirming =>
      'Ödeme alındı. Stripe onaylıyor; işiniz birazdan güncellenecek.';

  @override
  String get plannerPaidMessage =>
      'Teklif kabul edildi ve ödendi. Para, işi onaylayana kadar emanette tutulur.';

  @override
  String get plannerPaidTitle => 'Ödendi';

  @override
  String get plannerPaymentCancelled =>
      'Teklif kabul edildi. Ödeme iptal edildi; daha sonra Etkinlik bölümünden ödeyebilirsiniz.';

  @override
  String get plannerPaymentFailedMessage =>
      'Ödeme başarısız. Etkinlik bölümünden tekrar deneyebilirsiniz.';

  @override
  String get plannerPaymentFailedTitle => 'Ödeme başarısız';

  @override
  String get plannerNoConversation => 'Bu teklife bağlı bir sohbet yok.';

  @override
  String get plannerDeleteTitle => 'Ekipman silinsin mi?';

  @override
  String plannerDeleteMessage(String name) {
    return '\"$name\" ve açık talepleri kaldırılacak.';
  }

  @override
  String get plannerDelete => 'Sil';

  @override
  String get plannerAssetDeleted => 'Ekipman silindi.';

  @override
  String get plannerEdit => 'Düzenle';

  @override
  String get plannerTargetDate => 'Hedef tarih';

  @override
  String get plannerEveryYearOn => 'Her yıl';

  @override
  String get plannerStatus => 'Durum';

  @override
  String get plannerStatusOpen => 'Açık';

  @override
  String get plannerStatusInProgress => 'Devam ediyor';

  @override
  String get plannerStatusClosed => 'Kapalı';

  @override
  String get plannerOffers => 'Teklifler';

  @override
  String get plannerNoOffers =>
      'Henüz teklif yok. Yakınınızdaki hizmet verenler yakında teklif gönderecek.';

  @override
  String plannerLabour(String hours, String rate) {
    return 'İşçilik ($hours sa × $rate)';
  }

  @override
  String get plannerParts => 'Parçalar';

  @override
  String get plannerMaterials => 'Malzemeler';

  @override
  String get plannerSubtotal => 'Ara toplam';

  @override
  String plannerVat(String rate) {
    return 'KDV %$rate';
  }

  @override
  String get plannerChat => 'Sohbet';

  @override
  String get plannerAcceptPay => 'Kabul et ve öde';

  @override
  String get plannerQuoteAwaiting => 'Karar bekleniyor';

  @override
  String get plannerQuoteAccepted => 'Kabul edildi';

  @override
  String get plannerQuoteDeclined => 'Reddedildi';

  @override
  String get plannerQuoteWithdrawn => 'Geri çekildi';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileMenuEditProfile => 'Profili düzenle';

  @override
  String get profileMenuPassword => 'Şifre';

  @override
  String get profileMenuMyRating => 'Puanım';

  @override
  String get profileMenuSubscription => 'Abonelik';

  @override
  String get profileMenuPayoutHistory => 'Ödeme geçmişi';

  @override
  String get profileMenuRegionalSubsidy => 'Bölgesel destek';

  @override
  String get profileMenuPrivacy => 'Gizlilik ve politikalar';

  @override
  String get profileMenuSupport => 'Destekle iletişime geç';

  @override
  String get profileSupportEmailSubject => 'Belwork desteği';

  @override
  String get profileMenuDeleteAccount => 'Hesabı sil';

  @override
  String get profileLogOut => 'Çıkış yap';

  @override
  String get profileLogOutConfirm =>
      'Çıkış yapmak istediğinizden emin misiniz?';

  @override
  String get profileDeleteDialogTitle => 'Hesap silinsin mi?';

  @override
  String get profileDeleteDialogMessage =>
      'Bu işlem geri alınamaz. Hesabınız ve kişisel verileriniz kalıcı olarak silinecek.';

  @override
  String get profileDeleteConfirmButton => 'Sil';

  @override
  String get profileDeleteSuccess => 'Hesabınız silindi';

  @override
  String get profileDeleteBeforeContinue => 'Devam etmeden önce';

  @override
  String get profileDeleteWarningProfile =>
      'Profiliniz, fotoğraflarınız ve kişisel bilgileriniz kalıcı olarak silinecek.';

  @override
  String get profileDeleteWarningHistory =>
      'İş geçmişinize, tekliflerinize ve mesajlarınıza artık erişilemeyecek.';

  @override
  String get profileDeleteWarningSubscription =>
      'Aktif abonelikler iptal edilecek.';

  @override
  String get profileDeleteWarningPending =>
      'Bekleyen ödemeler veya açık işler tamamlanana kadar silme işlemini engelleyebilir.';

  @override
  String get profileDeleteWarningUndone => 'Bu işlem geri alınamaz.';

  @override
  String profileDeleteTypeToConfirm(String word) {
    return 'Onaylamak için $word yazın';
  }

  @override
  String get profileDeleteMyAccount => 'Hesabımı sil';

  @override
  String get profilePayoutSetupFailed =>
      'Ödeme kurulumu başlatılamadı. Lütfen tekrar deneyin.';

  @override
  String get profileWithdrawTitle => 'Kazancı çek';

  @override
  String profileWithdrawMessage(String amount) {
    return '$amount ödeme hesabınıza aktarılsın mı?';
  }

  @override
  String get profileWithdrawConfirm => 'Çek';

  @override
  String get profileWithdrawSuccess => 'Para çekme talep edildi';

  @override
  String profileWithdrawAmount(String amount) {
    return '$amount çek';
  }

  @override
  String get profilePayouts => 'Ödemeler';

  @override
  String get profilePayoutsEmptyTitle => 'Henüz ödeme yok';

  @override
  String get profilePayoutsEmptyMessage => 'Ödemeleriniz burada listelenecek.';

  @override
  String get profileNetEarning => 'Net kazanç';

  @override
  String get profilePending => 'Beklemede';

  @override
  String profilePaidJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ödenmiş iş',
    );
    return '$_temp0';
  }

  @override
  String profilePendingJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bekleyen iş',
    );
    return '$_temp0';
  }

  @override
  String get profilePayoutFinishSetup =>
      'Kazancınızı almak için ödeme hesabınızın kurulumunu tamamlayın.';

  @override
  String get profilePayoutStartSetup =>
      'Kazancınızı almak için bir ödeme hesabı oluşturun.';

  @override
  String get profileSetUpPayouts => 'Ödemeleri ayarla';

  @override
  String get profileMethodStandard => 'Standart';

  @override
  String get profileMethodInstant => 'Anında';

  @override
  String get profileStatusActive => 'Aktif';

  @override
  String get profileStatusTrialing => 'Deneme';

  @override
  String get profileStatusPastDue => 'Gecikmiş';

  @override
  String get profileStatusCanceled => 'İptal edildi';

  @override
  String get profileStatusIncomplete => 'Tamamlanmadı';

  @override
  String get profileStatusUnpaid => 'Ödenmedi';

  @override
  String get profileStatusPaid => 'Ödendi';

  @override
  String get profileStatusInTransit => 'Aktarımda';

  @override
  String get profileStatusFailed => 'Başarısız';

  @override
  String get profileStatusProcessing => 'İşleniyor';

  @override
  String get profileStatusCompleted => 'Tamamlandı';

  @override
  String get profileStatusSucceeded => 'Başarılı';

  @override
  String profileMaxChars(int max) {
    return 'En fazla $max karakter kullanın';
  }

  @override
  String get profilePhotoUpdated => 'Profil fotoğrafı güncellendi';

  @override
  String get profilePhotoUploadFailed =>
      'Fotoğraf yüklenemedi. Lütfen tekrar deneyin.';

  @override
  String get profileUpdated => 'Profil güncellendi';

  @override
  String get profileTakePhoto => 'Fotoğraf çek';

  @override
  String get profileChooseFromGallery => 'Galeriden seç';

  @override
  String get profileFullName => 'Ad soyad';

  @override
  String get profileFullNameHint => 'Adınız ve soyadınız';

  @override
  String get profilePhone => 'Telefon';

  @override
  String get profileAddress => 'Adres';

  @override
  String get profileAddressHint => 'Sokak, numara, şehir';

  @override
  String get profileBio => 'Hakkımda';

  @override
  String get profileBioHint => 'Kendinizden biraz bahsedin';

  @override
  String get profileSaveChanges => 'Değişiklikleri kaydet';

  @override
  String get profileChooseReason => 'Bir neden seçin';

  @override
  String get profileAppealSubmitted => 'İtirazınız gönderildi';

  @override
  String get profileAppealReview => 'Değerlendirmeye itiraz et';

  @override
  String get profileAppealSheetSubtitle =>
      'Bu değerlendirmenin ekibimiz tarafından neden incelenmesi gerektiğini bize anlatın.';

  @override
  String get profileReason => 'Neden';

  @override
  String get profileDescriptionOptional => 'Açıklama (isteğe bağlı)';

  @override
  String get profileDescriptionHint => 'Moderatör için ayrıntı ekleyin';

  @override
  String get profileSubmitAppeal => 'İtirazı gönder';

  @override
  String get profileAppeals => 'İtirazlar';

  @override
  String get profileAppealAction => 'İtiraz et';

  @override
  String profileAppealStatusChip(String status) {
    return 'İtiraz: $status';
  }

  @override
  String profileReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count değerlendirme',
    );
    return '$_temp0';
  }

  @override
  String get profileReviewsEmptyTitle => 'Henüz değerlendirme yok';

  @override
  String get profileReviewsEmptyMessage =>
      'Tamamlanan işlerin değerlendirmeleri burada görünür.';

  @override
  String get profileAppealStatusOpen => 'İnceleniyor';

  @override
  String get profileAppealStatusRemoved => 'Değerlendirme kaldırıldı';

  @override
  String get profileAppealStatusDismissed => 'Reddedildi';

  @override
  String get profileReasonFalseReview => 'Sahte değerlendirme';

  @override
  String get profileReasonAbuse => 'Kötüye kullanım';

  @override
  String get profileReasonOffTopic => 'Konu dışı';

  @override
  String get profileReasonMisleading => 'Yanıltıcı';

  @override
  String get profileReasonPolicyViolation => 'Politika ihlali';

  @override
  String get profileReasonSpam => 'Spam';

  @override
  String get profileReasonMistake => 'Hata';

  @override
  String get profileReasonOther => 'Diğer';

  @override
  String get profileAppealStatusTitle => 'İtiraz durumu';

  @override
  String get profileAppealsEmptyTitle => 'İtiraz yok';

  @override
  String get profileAppealsEmptyMessage =>
      'Değerlendirmeler hakkında gönderdiğiniz itirazlar burada görünür.';

  @override
  String get profileReviewLabel => 'Değerlendirme';

  @override
  String profileReviewWithCode(String code) {
    return 'Değerlendirme $code';
  }

  @override
  String get profileCurrentPasswordRequired => 'Mevcut şifre gerekli';

  @override
  String get profilePasswordSameAsCurrent =>
      'Mevcut şifreden farklı bir şifre seçin';

  @override
  String get profilePasswordChanged => 'Şifreniz değiştirildi';

  @override
  String get profileTempPasswordNotice =>
      'Geçici bir şifreyle giriş yaptınız. Devam etmek için lütfen yeni bir şifre seçin. Mevcut şifre olarak geçici şifreyi girin.';

  @override
  String get profileCurrentPassword => 'Mevcut şifre';

  @override
  String get profileCurrentPasswordHint => 'Mevcut şifrenizi girin';

  @override
  String get profileNewPassword => 'Yeni şifre';

  @override
  String get profileNewPasswordHint => 'En az 8 karakter';

  @override
  String get profileConfirmNewPassword => 'Yeni şifreyi onayla';

  @override
  String get profileConfirmNewPasswordHint => 'Yeni şifreyi tekrarlayın';

  @override
  String get profileUpdatePassword => 'Şifreyi güncelle';

  @override
  String get profileNoPolicy => 'Henüz yayımlanmış politika yok';

  @override
  String get profilePrivacyPolicy => 'Gizlilik politikası';

  @override
  String profileLastUpdated(String date) {
    return 'Son güncelleme: $date';
  }

  @override
  String get profileRegionAll => 'Tümü';

  @override
  String get profileRegionBrussels => 'Brüksel';

  @override
  String get profileRegionFlanders => 'Flandre';

  @override
  String get profileRegionWallonia => 'Valonya';

  @override
  String get profileSubsidiesEmptyTitle => 'Destek bulunamadı';

  @override
  String get profileSubsidiesEmptyMessage => 'Başka bir bölge deneyin.';

  @override
  String profileUpTo(String amount) {
    return '$amount tutarına kadar';
  }

  @override
  String get profileLearnMore => 'Daha fazla bilgi';

  @override
  String profileSubscribedTo(String name) {
    return 'Artık $name abonesisiniz';
  }

  @override
  String get profilePaymentCancelled => 'Ödeme iptal edildi';

  @override
  String get profilePaymentFailed => 'Ödeme başarısız. Lütfen tekrar deneyin.';

  @override
  String get profileCancelSubscription => 'Aboneliği iptal et';

  @override
  String get profileCancelSubscriptionMessage =>
      'Planınız mevcut dönemin sonuna kadar aktif kalır, ardından yenilenmez.';

  @override
  String get profileKeepPlan => 'Planı koru';

  @override
  String get profileSubscriptionEnding =>
      'Aboneliğiniz dönem sonunda sona erecek';

  @override
  String get profileSubscriptionsUnavailable =>
      'Abonelikler şu anda kullanılamıyor. Tüm özellikler ücretsiz.';

  @override
  String get profilePlans => 'Planlar';

  @override
  String get profileNoPlans => 'Kullanılabilir plan yok.';

  @override
  String get profileCurrentPlan => 'Mevcut plan';

  @override
  String get profilePlanPremium => 'Premium';

  @override
  String get profilePlanFree => 'Ücretsiz';

  @override
  String profileEndsOn(String date) {
    return '$date tarihinde sona erer (yenilenmeyecek)';
  }

  @override
  String profileRenewsOn(String date) {
    return '$date tarihinde yenilenir';
  }

  @override
  String profileUpToAssets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En fazla $count ekipman',
    );
    return '$_temp0';
  }

  @override
  String profileMessagesPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Günde $count mesaj',
    );
    return '$_temp0';
  }

  @override
  String get profileStatusCurrent => 'Mevcut';

  @override
  String get profileSubscribe => 'Abone ol';

  @override
  String get profilePeriodMonth => 'ay';

  @override
  String profilePeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ay',
    );
    return '$_temp0';
  }

  @override
  String get splashTagline => 'Becerileri buluşturur, güven inşa eder';
}
