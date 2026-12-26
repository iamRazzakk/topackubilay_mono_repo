// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get activityTitle => 'Activitate';

  @override
  String get activityFilterAll => 'Toate';

  @override
  String get activityFilterAwaitingPayment => 'În așteptarea plății';

  @override
  String get activityFilterInProgress => 'În desfășurare';

  @override
  String get activityFilterCompleted => 'Finalizate';

  @override
  String get activityEmptyTitle => 'Nicio lucrare încă';

  @override
  String get activityEmptyMessage =>
      'Acceptați devizul unui prestator și lucrările dvs. vor apărea aici.';

  @override
  String get activityProvider => 'Prestator';

  @override
  String get activityPayNow => 'Plătiți acum';

  @override
  String get activityPaymentProcessingMessage =>
      'Plata a fost primită. Stripe o confirmă; lucrarea se va actualiza imediat.';

  @override
  String get activityPaymentProcessingTitle => 'Se procesează';

  @override
  String get activityPaymentPaidMessage =>
      'Plata a fost primită. Banii sunt păstrați în siguranță în escrow.';

  @override
  String get activityPaymentPaidTitle => 'Plătit';

  @override
  String get activityPaymentCancelled =>
      'Plata a fost anulată. Puteți plăti mai târziu din Activitate.';

  @override
  String get activityPaymentFailedMessage =>
      'Plata a eșuat. Încercați din nou.';

  @override
  String get activityPaymentFailedTitle => 'Plată eșuată';

  @override
  String get activityJobNotFound => 'Această lucrare nu a fost găsită.';

  @override
  String get activityValidateDialogTitle => 'Validați și eliberați plata?';

  @override
  String get activityValidateDialogMessage =>
      'Banii din escrow vor fi eliberați către prestator. Acțiunea nu poate fi anulată.';

  @override
  String get activityReleasePayment => 'Eliberați plata';

  @override
  String get activityWorkValidated =>
      'Lucrarea a fost validată. Plata a fost eliberată către prestator.';

  @override
  String get activityRevisionDialogTitle => 'Solicitați o revizie';

  @override
  String get activityRevisionDialogHint => 'Explicați ce mai trebuie făcut';

  @override
  String get activitySend => 'Trimiteți';

  @override
  String get activityRevisionRequested =>
      'Revizia a fost solicitată. Prestatorul a fost notificat.';

  @override
  String get activityDisputeDialogTitle => 'Deschideți o dispută';

  @override
  String get activityDisputeDialogHint =>
      'Descrieți problema (cel puțin 3 caractere)';

  @override
  String get activityOpenDispute => 'Deschideți disputa';

  @override
  String get activityDisputeTooShort =>
      'Descrieți problema în cel puțin 3 caractere.';

  @override
  String get activityDisputeOpened =>
      'Disputa a fost deschisă. Echipa noastră o va analiza și vă va contacta.';

  @override
  String get activityCancelDialogTitle => 'Anulați această lucrare?';

  @override
  String get activityCancelDialogMessage =>
      'Lucrarea va fi anulată, iar prestatorul notificat. Acțiunea nu poate fi anulată.';

  @override
  String get activityCancelJob => 'Anulați lucrarea';

  @override
  String get activityKeep => 'Păstrați';

  @override
  String get activityJobCancelled => 'Lucrarea a fost anulată.';

  @override
  String get activityInvoiceOpenFailed => 'Factura nu a putut fi deschisă.';

  @override
  String get activityReviewThanks => 'Vă mulțumim pentru recenzie!';

  @override
  String get activityTaskEvidenceTitle => 'Dovezi ale lucrării';

  @override
  String get activityEvidence => 'Dovezi';

  @override
  String get activityNoEvidence => 'Nu au fost trimise încă dovezi.';

  @override
  String get activityWorkSummary => 'Rezumatul lucrării';

  @override
  String get activityNoSummary => 'Niciun rezumat furnizat.';

  @override
  String get activityNote => 'Notă';

  @override
  String activitySubmittedAt(String date) {
    return 'Trimis pe $date';
  }

  @override
  String get activityRevisionHistory => 'Istoricul reviziilor';

  @override
  String get activityValidateButton => 'Validați și eliberați plata';

  @override
  String get activityRequestRevision => 'Solicitați revizie';

  @override
  String get activityWorkDetailsTitle => 'Detaliile lucrării';

  @override
  String get activityAmount => 'Sumă';

  @override
  String get activitySubtotal => 'Subtotal';

  @override
  String get activityVat => 'TVA';

  @override
  String get activityTotal => 'Total';

  @override
  String get activityEscrowTracker => 'Urmărire escrow';

  @override
  String activityPayAmount(String amount) {
    return 'Plătiți $amount';
  }

  @override
  String get activityReviewEvidence => 'Verificați dovezile';

  @override
  String get activityLeaveReview => 'Lăsați o recenzie';

  @override
  String get activityDownloadInvoice => 'Descărcați factura';

  @override
  String get activityOpenChat => 'Deschideți chatul';

  @override
  String get activityCategory => 'Categorie';

  @override
  String get activityAddress => 'Adresă';

  @override
  String get activityScheduled => 'Programat';

  @override
  String get activityCreated => 'Creată';

  @override
  String get activityCompletedOn => 'Finalizată';

  @override
  String activityStepOf(int step, int total, String label) {
    return 'Pasul $step din $total · $label';
  }

  @override
  String get activityStatusAwaitingPayment => 'În așteptarea plății';

  @override
  String get activityStatusEscrowFunded => 'Escrow alimentat';

  @override
  String get activityStatusAssigned => 'Atribuită';

  @override
  String get activityStatusInProgress => 'În desfășurare';

  @override
  String get activityStatusEvidenceSubmitted => 'Dovezi trimise';

  @override
  String get activityStatusCompleted => 'Finalizată';

  @override
  String get activityStatusPaidOut => 'Plătită';

  @override
  String get activityStatusDisputed => 'Contestată';

  @override
  String get activityStatusRefunded => 'Rambursată';

  @override
  String get activityStatusCancelled => 'Anulată';

  @override
  String get activityRateTitle => 'Evaluați lucrarea';

  @override
  String get activityChooseRating => 'Alegeți o notă';

  @override
  String get activityReviewHint =>
      'Povestiți-le altora despre experiența dvs. (opțional)';

  @override
  String get activitySubmit => 'Trimiteți';

  @override
  String get agendaTitlePlanner => 'Planificator';

  @override
  String get agendaTitleAssigned => 'Intervenții atribuite';

  @override
  String get agendaSegmentUpcoming => 'Viitoare';

  @override
  String get agendaSegmentInProgress => 'În desfășurare';

  @override
  String get agendaSegmentReview => 'În verificare';

  @override
  String get agendaSegmentDone => 'Finalizate';

  @override
  String get agendaEmptyUpcoming => 'Nicio lucrare viitoare';

  @override
  String get agendaEmptyInProgress => 'Nicio lucrare în desfășurare';

  @override
  String get agendaEmptyReview => 'Nicio lucrare în verificare';

  @override
  String get agendaEmptyDone => 'Nicio lucrare finalizată';

  @override
  String get agendaEmptyMessage =>
      'Lucrările vor apărea aici când ajung în această etapă.';

  @override
  String get agendaStartJob => 'Începe lucrarea';

  @override
  String agendaStartJobMessage(String title) {
    return 'Începeți „$title” acum? Clientul va fi anunțat că lucrarea a început.';
  }

  @override
  String get agendaStart => 'Începe';

  @override
  String get agendaJobStarted => 'Lucrare începută';

  @override
  String get agendaMap => 'Hartă';

  @override
  String get agendaChat => 'Chat';

  @override
  String get agendaSubmitEvidence => 'Trimite dovezile';

  @override
  String get agendaJobNotFound => 'Această lucrare nu a fost găsită.';

  @override
  String agendaMaxPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Puteți adăuga cel mult $count de fotografii.',
      few: 'Puteți adăuga cel mult $count fotografii.',
      one: 'Puteți adăuga cel mult $count fotografie.',
    );
    return '$_temp0';
  }

  @override
  String get agendaWaitUploads =>
      'Așteptați până se încarcă toate fotografiile.';

  @override
  String get agendaUploadsFailed =>
      'Unele fotografii nu s-au încărcat. Atingeți-le pentru a reîncerca sau eliminați-le.';

  @override
  String get agendaEvidenceSubmitted =>
      'Dovezile au fost trimise. Clientul vă va verifica lucrarea.';

  @override
  String get agendaEvidenceTitle => 'Dovezi lucrare';

  @override
  String get agendaEvidenceLocked =>
      'Dovezile pot fi trimise doar cât timp lucrarea este în desfășurare.';

  @override
  String get agendaRevisionRequests => 'Cereri de revizuire';

  @override
  String get agendaSubmittedReport => 'Raport trimis';

  @override
  String get agendaSummary => 'Rezumat';

  @override
  String get agendaNote => 'Notă';

  @override
  String get agendaFormTitle => 'Încheie lucrarea și trimite dovezile';

  @override
  String get agendaSummaryHint => 'Ce s-a făcut?';

  @override
  String get agendaNoteOptional => 'Notă (opțional)';

  @override
  String get agendaNoteHint => 'Ce ar trebui să știe clientul';

  @override
  String get agendaPhotos => 'Fotografii';

  @override
  String agendaUploadingProgress(int uploading, int total) {
    return 'Se încarcă $uploading din $total…';
  }

  @override
  String get agendaSaveReport => 'Salvează raportul';

  @override
  String get agendaAddPhoto => 'Adaugă';

  @override
  String get agendaTakePhoto => 'Fă o fotografie';

  @override
  String get agendaChooseGallery => 'Alege din galerie';

  @override
  String get artisanTitle => 'Meșteri';

  @override
  String get artisanFilterAll => 'Toți';

  @override
  String get artisanFilterTechnicians => 'Tehnicieni';

  @override
  String get artisanFilterCompanies => 'Firme';

  @override
  String get artisanEmptyTitle => 'Niciun meșter găsit';

  @override
  String get artisanEmptyMessage =>
      'Încă nu există tehnicieni sau firme disponibile aici.';

  @override
  String get artisanChat => 'Chat';

  @override
  String artisanJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de lucrări',
      few: '$count lucrări',
      one: '1 lucrare',
    );
    return '$_temp0';
  }

  @override
  String artisanCategoryCompany(String category) {
    return '$category · Firmă';
  }

  @override
  String artisanPriceFrom(String price) {
    return 'De la $price';
  }

  @override
  String get artisanCompany => 'Firmă';

  @override
  String get artisanTechnician => 'Tehnician';

  @override
  String get artisanChatRequestQuote => 'Chat și cerere de deviz';

  @override
  String get artisanNoProjects => 'Încă nu există proiecte';

  @override
  String get artisanNoReviews => 'Încă nu există recenzii';

  @override
  String get artisanHoursAlways => 'Mereu';

  @override
  String get artisanInQueue => 'În așteptare';

  @override
  String get artisanProjectsDone => 'Proiecte finalizate';

  @override
  String get artisanOpenHours => 'Program';

  @override
  String get artisanPriceFromLabel => 'Preț de la';

  @override
  String get artisanDispatchZone => 'Zonă de intervenție';

  @override
  String get artisanDistance => 'Distanță';

  @override
  String get artisanPhone => 'Telefon';

  @override
  String get artisanEmail => 'E-mail';

  @override
  String get artisanTabServices => 'Servicii';

  @override
  String get artisanTabOldProjects => 'Proiecte anterioare';

  @override
  String get artisanTabReviews => 'Recenzii';

  @override
  String get artisanNoServices => 'Niciun serviciu listat';

  @override
  String get artisanEmergency => 'Urgență';

  @override
  String get artisanRegular => 'Standard';

  @override
  String get artisanFromLower => 'de la';

  @override
  String artisanCompletedOn(String date) {
    return 'Finalizat pe $date';
  }

  @override
  String get artisanViewDetails => 'Vezi detalii';

  @override
  String get artisanProjectDetails => 'Detalii proiect';

  @override
  String get artisanProjectNotFound => 'Proiectul nu a fost găsit';

  @override
  String get artisanProjectUnavailable =>
      'Acest proiect nu mai este disponibil.';

  @override
  String get artisanStart => 'Început';

  @override
  String get artisanEnd => 'Sfârșit';

  @override
  String get artisanCustomerReview => 'Recenzia clientului';

  @override
  String get artisanStatusCompleted => 'Finalizat';

  @override
  String get artisanStatusPaidOut => 'Plătit';

  @override
  String get artisanProfileUnavailable => 'Acest profil nu este disponibil.';

  @override
  String get artisanClose => 'Închideți';

  @override
  String get authChooseRoleTitle => 'Alegeți rolul';

  @override
  String get authChooseRoleSubtitle => 'Cum veți folosi Belwork?';

  @override
  String get authRoleCustomer => 'Client';

  @override
  String get authRoleCustomerSubtitle => 'Găsiți meșteri de încredere';

  @override
  String get authRoleTechnician => 'Tehnician';

  @override
  String get authRoleTechnicianSubtitle => 'Lucrări în apropierea dvs.';

  @override
  String get authForgotPasswordTitle => 'Ați uitat parola?';

  @override
  String get authForgotPasswordSubtitle =>
      'Introduceți e-mailul și vă vom trimite un cod de 6 cifre.';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authSendCode => 'Trimite codul';

  @override
  String get authLoginTitle => 'Bine ați revenit';

  @override
  String get authLoginSubtitle => 'Conectați-vă pentru a continua';

  @override
  String get authPassword => 'Parolă';

  @override
  String get authRememberMe => 'Ține-mă minte';

  @override
  String get authSignIn => 'Conectare';

  @override
  String get authNoAccount => 'Nu aveți cont?';

  @override
  String get authSignUp => 'Înregistrare';

  @override
  String get authPrivacyPolicies => 'Confidențialitate și politici';

  @override
  String get authResetPasswordTitle => 'Resetează parola';

  @override
  String authResetPasswordSubtitle(String email) {
    return 'Introduceți codul trimis la $email și alegeți o parolă nouă.';
  }

  @override
  String get authVerificationCode => 'Cod de verificare';

  @override
  String get authNewPassword => 'Parolă nouă';

  @override
  String get authConfirmNewPassword => 'Confirmați parola nouă';

  @override
  String authResendCodeIn(int seconds) {
    return 'Retrimite codul în $seconds s';
  }

  @override
  String get authResendCode => 'Retrimite codul';

  @override
  String get authApplicationRejected => 'Cerere respinsă';

  @override
  String get authAccountUnderReview => 'Cont în curs de verificare';

  @override
  String get authApplicationNotApproved =>
      'Cererea dvs. de tehnician nu a fost aprobată.';

  @override
  String authUnderReviewMessage(String name) {
    return 'Vă mulțumim pentru înregistrare, $name! Echipa noastră verifică codul de TVA și documentul CBE. Puteți folosi Belwork imediat ce contul dvs. este aprobat.';
  }

  @override
  String authRejectionReason(String reason) {
    return 'Motiv: $reason';
  }

  @override
  String get authCheckStatus => 'Verifică starea';

  @override
  String get authLogOut => 'Deconectare';

  @override
  String get authRegisterTitle => 'Creați un cont';

  @override
  String get authRegisterTechnicianSubtitle =>
      'Cont de tehnician — verificat de echipa noastră înainte de activare';

  @override
  String get authRegisterCustomerSubtitle => 'Cont de client';

  @override
  String get authCorporateEmail => 'E-mail profesional';

  @override
  String get authFullName => 'Nume complet';

  @override
  String get authFullNameHint => 'Ion Popescu';

  @override
  String get authCorporateVat => 'Cod TVA al firmei';

  @override
  String get authCbeRequirement => 'Cerință de securitate CBE';

  @override
  String get authCbeUpload =>
      'Încărcați documentul CBE (PDF sau imagine, max. 10 MB)';

  @override
  String get authCbeRequired => 'Documentul CBE este obligatoriu';

  @override
  String get authPasswordHint => 'Cel puțin 8 caractere';

  @override
  String get authConfirmPassword => 'Confirmați parola';

  @override
  String get authConfirmPasswordHint => 'Repetați parola';

  @override
  String get authCreateAccountButton => 'Creează un cont';

  @override
  String get authHaveAccount => 'Aveți deja un cont?';

  @override
  String get authCodeResent => 'Un cod nou a fost trimis pe e-mailul dvs.';

  @override
  String get authPasswordUpdated =>
      'Parola a fost actualizată. Conectați-vă cu parola nouă.';

  @override
  String get authAccountApproved =>
      'Contul dvs. a fost aprobat. Bine ați venit!';

  @override
  String get authApplicationRejectedInfo => 'Cererea dvs. a fost respinsă.';

  @override
  String get authStillUnderReview =>
      'Contul dvs. este încă în curs de verificare.';

  @override
  String get authFileReadError =>
      'Fișierul nu a putut fi citit. Încercați altul.';

  @override
  String get authFileTooLarge => 'Fișierul este prea mare (max. 10 MB).';

  @override
  String authCbeUploadFailed(String error) {
    return 'Contul a fost creat, dar documentul CBE nu a putut fi încărcat: $error';
  }

  @override
  String get chatMessagesTitle => 'Mesaje';

  @override
  String get chatListEmptyTitle => 'Încă nu există conversații';

  @override
  String get chatListEmptyMessage =>
      'Conversațiile cu clienții și tehnicienii vor apărea aici.';

  @override
  String get chatTyping => 'scrie…';

  @override
  String get chatConversationFallback => 'Conversație';

  @override
  String get chatNoMessagesYet => 'Încă nu există mesaje';

  @override
  String get chatEmptyMessage => 'Salutați pentru a începe conversația.';

  @override
  String get chatAttachment => 'Atașament';

  @override
  String get chatPhoto => 'Fotografie';

  @override
  String chatPreviewQuotation(String title) {
    return 'Deviz: $title';
  }

  @override
  String get chatPhotoLibrary => 'Galerie foto';

  @override
  String get chatTakePhoto => 'Faceți o fotografie';

  @override
  String get chatAttachPhoto => 'Atașați o fotografie';

  @override
  String get chatSendQuotation => 'Trimiteți devizul';

  @override
  String get chatMessageHint => 'Scrieți un mesaj…';

  @override
  String get chatFileCannotOpen => 'Acest fișier nu poate fi deschis.';

  @override
  String get chatPaymentConfirming =>
      'Plata a fost primită. Stripe o confirmă; lucrarea dvs. se va actualiza în curând.';

  @override
  String get chatPaymentBooked =>
      'Plata a fost primită. Lucrarea dvs. este rezervată.';

  @override
  String get chatQuotationAcceptedPayLater =>
      'Deviz acceptat. Puteți finaliza plata din activitatea dvs.';

  @override
  String get chatPaymentFailed =>
      'Plata a eșuat. Încercați din nou din activitatea dvs.';

  @override
  String get chatDeclineTitle => 'Refuzați devizul?';

  @override
  String chatDeclineMessage(String title) {
    return 'Tehnicianul va fi anunțat că ați refuzat „$title”.';
  }

  @override
  String get chatDecline => 'Refuză';

  @override
  String get chatQuotationDeclined => 'Deviz refuzat.';

  @override
  String get chatWithdrawTitle => 'Retrageți devizul?';

  @override
  String chatWithdrawMessage(String title) {
    return 'Clientul nu va mai putea accepta „$title”.';
  }

  @override
  String get chatWithdraw => 'Retrage';

  @override
  String get chatQuotationWithdrawn => 'Deviz retras.';

  @override
  String get chatQuotationSent => 'Deviz trimis.';

  @override
  String get chatTitleRequired => 'Titlul este obligatoriu';

  @override
  String get chatHoursRequired => 'Orele de manoperă sunt obligatorii';

  @override
  String get chatHoursMin =>
      'Orele de manoperă trebuie să fie de cel puțin 0,25';

  @override
  String get chatRateRequired => 'Tariful orar este obligatoriu';

  @override
  String get chatRateMin => 'Tariful orar trebuie să fie de cel puțin 0';

  @override
  String get chatAmountMin => 'Suma trebuie să fie de cel puțin 0';

  @override
  String get chatEnterNumber => 'Introduceți un număr';

  @override
  String chatLabourLine(String hours, String rate) {
    return 'Manoperă ($hours h × $rate)';
  }

  @override
  String get chatLabour => 'Manoperă';

  @override
  String get chatParts => 'Piese';

  @override
  String get chatMaterial => 'Materiale';

  @override
  String get chatSubtotal => 'Subtotal';

  @override
  String chatVatRate(String rate) {
    return 'TVA $rate%';
  }

  @override
  String get chatVat => 'TVA';

  @override
  String chatPercent(int rate) {
    return '$rate%';
  }

  @override
  String get chatTotal => 'Total';

  @override
  String get chatAcceptAndPay => 'Acceptă și plătește';

  @override
  String get chatStatusSent => 'În așteptarea deciziei';

  @override
  String get chatStatusAccepted => 'Acceptat';

  @override
  String get chatStatusDeclined => 'Refuzat';

  @override
  String get chatStatusWithdrawn => 'Retras';

  @override
  String get chatQuoteTitleLabel => 'Titlu';

  @override
  String get chatQuoteTitleHint => 'ex. Reparație centrală';

  @override
  String get chatQuoteDescriptionLabel => 'Descriere (opțional)';

  @override
  String get chatQuoteDescriptionHint => 'Ce include lucrarea';

  @override
  String get chatQuoteHoursLabel => 'Ore de manoperă';

  @override
  String get chatQuoteRateLabel => 'Tarif orar (€)';

  @override
  String get chatQuotePartsLabel => 'Piese (€)';

  @override
  String get chatQuoteMaterialLabel => 'Materiale (€)';

  @override
  String get chatQuoteFinalTotalNote =>
      'Totalul final este calculat de Belwork la trimiterea devizului.';

  @override
  String get chatCloseImage => 'Închide';

  @override
  String get commonContinue => 'Continuă';

  @override
  String get commonCancel => 'Anulează';

  @override
  String get commonSave => 'Salvează';

  @override
  String get commonRetry => 'Încearcă din nou';

  @override
  String get commonOk => 'OK';

  @override
  String get commonDismiss => 'Închide';

  @override
  String get languageTitle => 'Alegeți limba';

  @override
  String get languageSubtitle => 'O puteți schimba mai târziu din profil.';

  @override
  String get languageMenu => 'Limbă';

  @override
  String get languageSaved => 'Limba a fost actualizată';

  @override
  String get coreAppTagline => 'Conectăm abilități, construim încredere';

  @override
  String get coreGenericError =>
      'A apărut o eroare. Vă rugăm să încercați din nou.';

  @override
  String get coreNoInternet =>
      'Nu există conexiune la internet. Verificați rețeaua și încercați din nou.';

  @override
  String get coreSessionExpired =>
      'Sesiunea a expirat. Vă rugăm să vă conectați din nou.';

  @override
  String get coreRetry => 'Reîncearcă';

  @override
  String get coreGoHome => 'Mergi la pagina principală';

  @override
  String get coreSubmit => 'Trimite';

  @override
  String get coreSeeAll => 'Vezi tot';

  @override
  String get coreConfirm => 'Confirmă';

  @override
  String get coreAppealFalseReview => 'Recenzie falsă';

  @override
  String get coreAppealAbuse => 'Abuz';

  @override
  String get coreAppealOffTopic => 'În afara subiectului';

  @override
  String get coreAppealMisleading => 'Înșelător';

  @override
  String get coreAppealPolicyViolation => 'Încălcarea regulilor';

  @override
  String get coreAppealSpam => 'Spam';

  @override
  String get coreAppealMistake => 'Greșeală';

  @override
  String get coreAppealOther => 'Altele';

  @override
  String get coreNoConnectionTitle => 'Fără conexiune';

  @override
  String get coreErrorNoInternetTitle => 'Nu există conexiune la internet';

  @override
  String get coreErrorTitle => 'A apărut o eroare';

  @override
  String get coreEmptyTitle => 'Nimic aici deocamdată';

  @override
  String get coreFieldRequired => 'Acest câmp este obligatoriu';

  @override
  String coreValidationLabelRequired(String label) {
    return '$label: câmp obligatoriu';
  }

  @override
  String get coreValidationEmailRequired => 'E-mailul este obligatoriu';

  @override
  String get coreValidationEmailInvalid =>
      'Introduceți o adresă de e-mail validă';

  @override
  String get coreValidationPasswordRequired => 'Parola este obligatorie';

  @override
  String coreValidationMinChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Folosiți cel puțin $count de caractere',
      few: 'Folosiți cel puțin $count caractere',
      one: 'Folosiți cel puțin $count caracter',
    );
    return '$_temp0';
  }

  @override
  String coreValidationMaxChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Folosiți cel mult $count de caractere',
      few: 'Folosiți cel mult $count caractere',
      one: 'Folosiți cel mult $count caracter',
    );
    return '$_temp0';
  }

  @override
  String get coreValidationConfirmPassword => 'Confirmați parola';

  @override
  String get coreValidationPasswordsMismatch => 'Parolele nu se potrivesc';

  @override
  String get coreValidationFullNameRequired =>
      'Numele complet este obligatoriu';

  @override
  String get coreValidationFullNameShort => 'Introduceți numele complet';

  @override
  String get coreValidationVatRequired =>
      'Codul de TVA al companiei este obligatoriu';

  @override
  String get coreValidationVatInvalid =>
      'Introduceți un cod de TVA valid, de ex. BE0123456789';

  @override
  String get coreValidationPhoneRequired =>
      'Numărul de telefon este obligatoriu';

  @override
  String get coreValidationPhoneInvalid =>
      'Introduceți un număr de telefon valid';

  @override
  String get coreValidationValue => 'Valoare';

  @override
  String get coreValidationNumberInvalid => 'Introduceți un număr';

  @override
  String coreValidationMin(String label, String min) {
    return '$label: cel puțin $min';
  }

  @override
  String coreValidationMax(String label, String max) {
    return '$label: cel mult $max';
  }

  @override
  String get coreValidationOtp => 'Introduceți codul din 6 cifre';

  @override
  String get corePaymentsNotConfigured =>
      'Plățile nu sunt încă configurate. Vă rugăm să încercați mai târziu.';

  @override
  String get corePaymentFailed => 'Plata a eșuat.';

  @override
  String get corePaymentFailedRetry =>
      'Plata a eșuat. Vă rugăm să încercați din nou.';

  @override
  String get corePaymentNotStarted =>
      'Plata nu a putut fi inițiată. Încercați din nou din pagina lucrării.';

  @override
  String get corePhotoCameraDenied =>
      'Permiteți accesul la cameră din setările telefonului pentru a adăuga fotografii.';

  @override
  String get corePhotoGalleryDenied =>
      'Permiteți accesul la fotografii din setările telefonului pentru a adăuga fotografii.';

  @override
  String get corePhotoCameraFailed => 'Camera nu a putut fi deschisă.';

  @override
  String get corePhotoGalleryFailed => 'Galeria nu a putut fi deschisă.';

  @override
  String get coreLinkPhoneFailed =>
      'Aplicația de telefon nu a putut fi deschisă.';

  @override
  String get coreLinkFailed => 'Linkul nu a putut fi deschis.';

  @override
  String coreHourly(String amount) {
    return '$amount/oră';
  }

  @override
  String get coreYesterday => 'Ieri';

  @override
  String get coreJustNow => 'Chiar acum';

  @override
  String coreMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'acum $count min',
    );
    return '$_temp0';
  }

  @override
  String coreHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'acum $count h',
    );
    return '$_temp0';
  }

  @override
  String coreDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'acum $count de zile',
      few: 'acum $count zile',
      one: 'acum $count zi',
    );
    return '$_temp0';
  }

  @override
  String get customerProfileTitle => 'Profilul clientului';

  @override
  String get customerProfileFallbackName => 'Client';

  @override
  String get customerProfileReviewsHeading => 'Recenzii despre acest client';

  @override
  String get customerProfileEmptyTitle => 'Nicio recenzie încă';

  @override
  String get customerProfileEmptyMessage =>
      'Alți prestatori nu au evaluat încă acest client.';

  @override
  String get customerProfileChatQuote => 'Chat și trimiteți deviz';

  @override
  String get customerProfileNoRatings => 'Nicio notă';

  @override
  String get errorNoInternetTitle => 'Nicio conexiune la internet';

  @override
  String get errorNoInternetMessage =>
      'Nicio conexiune la internet. Verificați rețeaua și încercați din nou.';

  @override
  String get errorRetry => 'Reîncearcă';

  @override
  String get errorGoHome => 'Mergi la pagina principală';

  @override
  String get errorNoDataTitle => 'Hopa!';

  @override
  String get errorNoDataMessage => 'Încă nu există date aici.';

  @override
  String get errorNotFoundTitle => 'Nu găsim această pagină';

  @override
  String get errorNotFoundMessage =>
      'Pagina pe care o căutați a fost mutată sau nu mai există.';

  @override
  String get homeAllServices => 'Toate serviciile';

  @override
  String get homeSearchServices => 'Căutați servicii';

  @override
  String get homeNoServices => 'Încă nu există servicii';

  @override
  String get homeNoMatchingServices => 'Niciun serviciu găsit';

  @override
  String get homeTryAnotherSearch => 'Încercați alt termen de căutare.';

  @override
  String get homeEmptyMessage => 'Categoriile și meșterii vor apărea aici.';

  @override
  String get homeGoodMorning => 'Bună dimineața';

  @override
  String get homeGoodAfternoon => 'Bună ziua';

  @override
  String get homeGoodEvening => 'Bună seara';

  @override
  String get homeWelcome => 'Bine ați venit';

  @override
  String homeHiName(String name) {
    return 'Bună, $name';
  }

  @override
  String get homeNotifications => 'Notificări';

  @override
  String get homeServiceCategories => 'Categorii de servicii';

  @override
  String get homeSeeAll => 'Vezi tot';

  @override
  String get homeRecommendedArtisans => 'Meșteri recomandați';

  @override
  String get homeViewAll => 'Vezi toți';

  @override
  String get homeInquireQuote => 'Cere un deviz';

  @override
  String get homeService247 => 'SERVICIU NON-STOP';

  @override
  String get homeUrgentHelp => 'Aveți nevoie de ajutor urgent?';

  @override
  String get homeSosMessage =>
      'Trimiteți o solicitare SOS și meșterii din apropiere vor răspunde.';

  @override
  String get homeRequestDispatch => 'Solicită o intervenție';

  @override
  String homeRatesFrom(String rate) {
    return 'De la $rate';
  }

  @override
  String get mainNavHome => 'Acasă';

  @override
  String get mainNavManage => 'Gestionare';

  @override
  String get mainNavPlanner => 'Planificator';

  @override
  String get mainNavAgenda => 'Agendă';

  @override
  String get mainNavActivity => 'Activitate';

  @override
  String get mainNavChat => 'Chat';

  @override
  String get mainNavProfile => 'Profil';

  @override
  String get manageTitle => 'Gestionare';

  @override
  String get manageHoursTitle => 'Program de lucru';

  @override
  String get manageHoursSubtitle => 'Când vă pot rezerva clienții';

  @override
  String get manageOpens => 'Deschidere';

  @override
  String get manageCloses => 'Închidere';

  @override
  String get manageSaveHours => 'Salvează programul';

  @override
  String get manageZoneTitle => 'Zonă de intervenție';

  @override
  String get manageZoneSubtitle => 'Cât de departe vă deplasați pentru lucrări';

  @override
  String manageDistanceKm(int km) {
    return '$km km';
  }

  @override
  String get manageSaveZone => 'Salvează zona';

  @override
  String get manageRouteTitle => 'Oportunități pe traseu';

  @override
  String get manageRouteSubtitle =>
      'Primiți oferte pentru lucrări de pe traseul dvs.';

  @override
  String get manageRouteEnable => 'Activează oportunitățile pe traseu';

  @override
  String get manageCategoriesTitle => 'Categorii';

  @override
  String get manageCategoriesSubtitle => 'Domeniile în care lucrați';

  @override
  String get manageNoCategories => 'Nicio categorie disponibilă.';

  @override
  String get manageSaveCategories => 'Salvează categoriile';

  @override
  String get manageServicesTitle => 'Servicii';

  @override
  String get manageServicesSubtitle => 'Serviciile cu preț pe care le oferiți';

  @override
  String get manageNoServices =>
      'Niciun serviciu încă. Adăugați primul serviciu.';

  @override
  String get manageAddService => 'Adaugă serviciu';

  @override
  String get manageEditService => 'Editează serviciul';

  @override
  String get manageLevelRegular => 'Standard';

  @override
  String get manageLevelEmergency => 'Urgență';

  @override
  String get manageEdit => 'Editează';

  @override
  String get manageDelete => 'Șterge';

  @override
  String get manageDeleteServiceTitle => 'Șterge serviciul';

  @override
  String manageDeleteServiceMessage(String name) {
    return 'Eliminați „$name” din serviciile dvs.?';
  }

  @override
  String get manageVerificationTitle => 'Verificare';

  @override
  String get manageVerificationSubtitle => 'TVA și înregistrare CBE';

  @override
  String get manageVatLabel => 'Cod TVA al firmei';

  @override
  String get manageSaveVat => 'Salvează TVA';

  @override
  String get manageCbeDocument => 'Document CBE';

  @override
  String get manageNoDocument => 'Niciun document încărcat';

  @override
  String get manageUploadNew => 'Încarcă unul nou';

  @override
  String get manageStatusVerified => 'Verificat';

  @override
  String get manageStatusBlocked => 'Blocat';

  @override
  String get manageStatusRejected => 'Respins';

  @override
  String get manageStatusPending => 'În așteptare';

  @override
  String get manageHoursInvalid =>
      'Ora de închidere trebuie să fie după ora de deschidere.';

  @override
  String get manageHoursSaved => 'Programul a fost salvat';

  @override
  String get manageZoneSaved => 'Zona a fost salvată';

  @override
  String get manageRouteSaved => 'Setarea a fost salvată';

  @override
  String get manageSelectCategory => 'Selectați cel puțin o categorie.';

  @override
  String get manageCategoriesSaved => 'Categoriile au fost salvate';

  @override
  String get manageServiceAdded => 'Serviciu adăugat';

  @override
  String get manageServiceUpdated => 'Serviciu actualizat';

  @override
  String get manageServiceRemoved => 'Serviciu eliminat';

  @override
  String get manageVatRequired => 'Codul TVA al firmei este obligatoriu.';

  @override
  String get manageVatSaved => 'Codul TVA a fost salvat';

  @override
  String get manageFilePickerError =>
      'Selectorul de fișiere nu a putut fi deschis.';

  @override
  String get manageCbeUploaded => 'Documentul CBE a fost încărcat';

  @override
  String get manageFileReadError => 'Fișierul selectat nu a putut fi citit.';

  @override
  String get manageServiceName => 'Numele serviciului';

  @override
  String get manageServiceNameHint => 'ex. Întreținere centrală';

  @override
  String get managePriceLabel => 'Preț (€)';

  @override
  String get managePrice => 'Preț';

  @override
  String get manageLevel => 'Nivel';

  @override
  String get manageSaveChanges => 'Salvează modificările';

  @override
  String get modelsRoleCustomer => 'Client';

  @override
  String get modelsRoleTechnician => 'Tehnician';

  @override
  String get modelsRoleEmployee => 'Angajat';

  @override
  String get modelsRoleCompanyAdmin => 'Administrator companie';

  @override
  String get modelsRoleAdmin => 'Administrator';

  @override
  String get modelsJobAwaitingPayment => 'În așteptarea plății';

  @override
  String get modelsJobEscrowFunded => 'Escrow alimentat';

  @override
  String get modelsJobAssigned => 'Atribuită';

  @override
  String get modelsJobInProgress => 'În desfășurare';

  @override
  String get modelsJobEvidenceSubmitted => 'Dovezi trimise';

  @override
  String get modelsJobCompleted => 'Finalizată';

  @override
  String get modelsJobPaidOut => 'Plătită';

  @override
  String get modelsJobDisputed => 'Contestată';

  @override
  String get modelsJobRefunded => 'Rambursată';

  @override
  String get modelsJobCancelled => 'Anulată';

  @override
  String get modelsQuotationAwaitingDecision => 'În așteptarea deciziei';

  @override
  String get modelsQuotationAccepted => 'Acceptat';

  @override
  String get modelsQuotationDeclined => 'Refuzat';

  @override
  String get modelsQuotationWithdrawn => 'Retras';

  @override
  String get modelsAppealUnderReview => 'În analiză';

  @override
  String get modelsAppealReviewRemoved => 'Recenzie eliminată';

  @override
  String get modelsAppealDismissed => 'Respins';

  @override
  String get modelsAssetDispatch => 'Intervenție';

  @override
  String get modelsAssetAnnualRecurring => 'Recurent anual';

  @override
  String get modelsPeriodMonth => 'lună';

  @override
  String modelsPeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de luni',
      few: '$count luni',
      one: '$count lună',
    );
    return '$_temp0';
  }

  @override
  String get modelsArtisanCompany => 'Companie';

  @override
  String get notificationsTitle => 'Notificări';

  @override
  String get notificationsMarkAllRead => 'Marchează toate ca citite';

  @override
  String get notificationsEmptyTitle => 'Nicio notificare';

  @override
  String get notificationsEmptyMessage =>
      'Noutățile despre lucrările și mesajele dvs. vor apărea aici.';

  @override
  String get notificationsDelete => 'Șterge';

  @override
  String get opportunitiesHello => 'Bună';

  @override
  String opportunitiesHelloName(String name) {
    return 'Bună, $name';
  }

  @override
  String get opportunitiesSubtitle => 'Oportunități pe traseul meu';

  @override
  String get opportunitiesNotifications => 'Notificări';

  @override
  String get opportunitiesFilterAll => 'Toate';

  @override
  String get opportunitiesAnnualRecurring => 'Anual recurent';

  @override
  String get opportunitiesDispatch => 'Intervenție';

  @override
  String get opportunitiesEmptyTitle => 'Nicio oportunitate momentan';

  @override
  String get opportunitiesEmptyMessage =>
      'Cererile noi din apropierea traseului dvs. vor apărea aici.';

  @override
  String get opportunitiesUrgencyLow => 'Scăzută';

  @override
  String get opportunitiesUrgencyMedium => 'Medie';

  @override
  String get opportunitiesUrgencyHigh => 'Ridicată';

  @override
  String get plannerTitle => 'Planificator';

  @override
  String get plannerAddAsset => 'Adăugați echipament';

  @override
  String get plannerEditAsset => 'Editați echipamentul';

  @override
  String get plannerEmptyTitle => 'Încă nu există echipamente';

  @override
  String get plannerEmptyMessage =>
      'Adăugați centrala, acoperișul sau orice echipament pentru a planifica inspecții și a primi devize.';

  @override
  String get plannerUncategorised => 'Fără categorie';

  @override
  String get plannerUrgency => 'Urgență';

  @override
  String get plannerUrgencyHigh => 'Ridicată';

  @override
  String get plannerUrgencyMedium => 'Medie';

  @override
  String get plannerUrgencyLow => 'Scăzută';

  @override
  String get plannerUrgencyHighTag => 'Urgență ridicată';

  @override
  String get plannerUrgencyMediumTag => 'Urgență medie';

  @override
  String get plannerUrgencyLowTag => 'Urgență scăzută';

  @override
  String get plannerKindAnnualRecurring => 'Anual recurent';

  @override
  String get plannerKindAnnual => 'Anual';

  @override
  String get plannerKindDispatch => 'Intervenție';

  @override
  String plannerOffersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de devize',
      few: '$count devize',
      one: '1 deviz',
    );
    return '$_temp0';
  }

  @override
  String get plannerAssetName => 'Numele echipamentului';

  @override
  String get plannerAssetNameRequired =>
      'Numele echipamentului este obligatoriu';

  @override
  String get plannerAssetNameHint =>
      'ex. Centrală pe gaz, Acoperiș, Pompă de căldură';

  @override
  String get plannerType => 'Tip';

  @override
  String get plannerAnnualHelp =>
      'Inspecție anuală: vă reamintim dumneavoastră și prestatorilor înainte de dată.';

  @override
  String get plannerDispatchHelp =>
      'Cerere unică: prestatorii din apropiere sunt anunțați acum.';

  @override
  String get plannerMonth => 'Lună';

  @override
  String get plannerDay => 'Zi';

  @override
  String get plannerChooseMonth => 'Alegeți o lună';

  @override
  String get plannerChooseDay => 'Alegeți o zi';

  @override
  String get plannerCategory => 'Categorie';

  @override
  String get plannerChooseCategory => 'Alegeți o categorie';

  @override
  String get plannerCategoriesError => 'Categoriile nu au putut fi încărcate.';

  @override
  String get plannerRetry => 'Reîncercați';

  @override
  String get plannerDescription => 'Descriere';

  @override
  String get plannerDescriptionHint =>
      'Marcă, model, vechime, ce trebuie făcut...';

  @override
  String get plannerAddress => 'Adresă';

  @override
  String get plannerAddressHint => 'Stradă, număr, cod poștal, oraș';

  @override
  String get plannerPhotos => 'Fotografii';

  @override
  String get plannerAddPhoto => 'Adăugați';

  @override
  String get plannerSaveChanges => 'Salvați modificările';

  @override
  String plannerMaxPhotos(int max) {
    return 'Puteți adăuga cel mult $max fotografii.';
  }

  @override
  String get plannerAssetUpdated => 'Echipament actualizat.';

  @override
  String get plannerAssetAdded =>
      'Echipament adăugat. Prestatorii din apropiere vă pot trimite acum devize.';

  @override
  String get plannerPaymentConfirming =>
      'Plată primită. Stripe o confirmă; lucrarea se va actualiza imediat.';

  @override
  String get plannerPaidMessage =>
      'Deviz acceptat și plătit. Banii sunt păstrați în escrow până validați lucrarea.';

  @override
  String get plannerPaidTitle => 'Plătit';

  @override
  String get plannerPaymentCancelled =>
      'Deviz acceptat. Plata a fost anulată; puteți plăti mai târziu din Activitate.';

  @override
  String get plannerPaymentFailedMessage =>
      'Plata a eșuat. Puteți reîncerca din Activitate.';

  @override
  String get plannerPaymentFailedTitle => 'Plată eșuată';

  @override
  String get plannerNoConversation =>
      'Nicio conversație nu este asociată acestui deviz.';

  @override
  String get plannerDeleteTitle => 'Ștergeți echipamentul?';

  @override
  String plannerDeleteMessage(String name) {
    return '„$name” și cererile deschise vor fi eliminate.';
  }

  @override
  String get plannerDelete => 'Ștergeți';

  @override
  String get plannerAssetDeleted => 'Echipament șters.';

  @override
  String get plannerEdit => 'Editați';

  @override
  String get plannerTargetDate => 'Data țintă';

  @override
  String get plannerEveryYearOn => 'În fiecare an pe';

  @override
  String get plannerStatus => 'Stare';

  @override
  String get plannerStatusOpen => 'Deschis';

  @override
  String get plannerStatusInProgress => 'În desfășurare';

  @override
  String get plannerStatusClosed => 'Închis';

  @override
  String get plannerOffers => 'Devize';

  @override
  String get plannerNoOffers =>
      'Încă nu există devize. Prestatorii din apropiere vă vor trimite în curând un deviz.';

  @override
  String plannerLabour(String hours, String rate) {
    return 'Manoperă ($hours h × $rate)';
  }

  @override
  String get plannerParts => 'Piese';

  @override
  String get plannerMaterials => 'Materiale';

  @override
  String get plannerSubtotal => 'Subtotal';

  @override
  String plannerVat(String rate) {
    return 'TVA $rate%';
  }

  @override
  String get plannerChat => 'Chat';

  @override
  String get plannerAcceptPay => 'Acceptați și plătiți';

  @override
  String get plannerQuoteAwaiting => 'În așteptarea deciziei';

  @override
  String get plannerQuoteAccepted => 'Acceptat';

  @override
  String get plannerQuoteDeclined => 'Refuzat';

  @override
  String get plannerQuoteWithdrawn => 'Retras';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileMenuEditProfile => 'Editează profilul';

  @override
  String get profileMenuPassword => 'Parolă';

  @override
  String get profileMenuMyRating => 'Evaluarea mea';

  @override
  String get profileMenuSubscription => 'Abonament';

  @override
  String get profileMenuPayoutHistory => 'Istoricul plăților';

  @override
  String get profileMenuRegionalSubsidy => 'Subvenții regionale';

  @override
  String get profileMenuPrivacy => 'Confidențialitate și politici';

  @override
  String get profileMenuSupport => 'Contactează asistența';

  @override
  String get profileSupportEmailSubject => 'Asistență Belwork';

  @override
  String get profileMenuDeleteAccount => 'Șterge contul';

  @override
  String get profileLogOut => 'Deconectare';

  @override
  String get profileLogOutConfirm => 'Sigur doriți să vă deconectați?';

  @override
  String get profileDeleteDialogTitle => 'Ștergeți contul?';

  @override
  String get profileDeleteDialogMessage =>
      'Această acțiune nu poate fi anulată. Contul și datele dumneavoastră personale vor fi șterse definitiv.';

  @override
  String get profileDeleteConfirmButton => 'Șterge';

  @override
  String get profileDeleteSuccess => 'Contul dumneavoastră a fost șters';

  @override
  String get profileDeleteBeforeContinue => 'Înainte de a continua';

  @override
  String get profileDeleteWarningProfile =>
      'Profilul, fotografiile și datele dumneavoastră personale vor fi șterse definitiv.';

  @override
  String get profileDeleteWarningHistory =>
      'Istoricul lucrărilor, devizele și mesajele nu vor mai fi accesibile.';

  @override
  String get profileDeleteWarningSubscription =>
      'Orice abonament activ va fi anulat.';

  @override
  String get profileDeleteWarningPending =>
      'Plățile în așteptare sau lucrările deschise pot împiedica ștergerea până la finalizarea lor.';

  @override
  String get profileDeleteWarningUndone =>
      'Această acțiune nu poate fi anulată.';

  @override
  String profileDeleteTypeToConfirm(String word) {
    return 'Tastați $word pentru a confirma';
  }

  @override
  String get profileDeleteMyAccount => 'Șterge contul meu';

  @override
  String get profilePayoutSetupFailed =>
      'Configurarea plăților nu a putut porni. Încercați din nou.';

  @override
  String get profileWithdrawTitle => 'Retrage câștigurile';

  @override
  String profileWithdrawMessage(String amount) {
    return 'Transferați $amount în contul dumneavoastră de plată?';
  }

  @override
  String get profileWithdrawConfirm => 'Retrage';

  @override
  String get profileWithdrawSuccess => 'Retragere solicitată';

  @override
  String profileWithdrawAmount(String amount) {
    return 'Retrage $amount';
  }

  @override
  String get profilePayouts => 'Plăți';

  @override
  String get profilePayoutsEmptyTitle => 'Încă nu există plăți';

  @override
  String get profilePayoutsEmptyMessage =>
      'Plățile dumneavoastră vor apărea aici.';

  @override
  String get profileNetEarning => 'Câștig net';

  @override
  String get profilePending => 'În așteptare';

  @override
  String profilePaidJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de lucrări plătite',
      few: '$count lucrări plătite',
      one: '$count lucrare plătită',
    );
    return '$_temp0';
  }

  @override
  String profilePendingJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de lucrări în așteptare',
      few: '$count lucrări în așteptare',
      one: '$count lucrare în așteptare',
    );
    return '$_temp0';
  }

  @override
  String get profilePayoutFinishSetup =>
      'Finalizați configurarea contului de plată pentru a primi câștigurile.';

  @override
  String get profilePayoutStartSetup =>
      'Configurați un cont de plată pentru a primi câștigurile.';

  @override
  String get profileSetUpPayouts => 'Configurează plățile';

  @override
  String get profileMethodStandard => 'Standard';

  @override
  String get profileMethodInstant => 'Instant';

  @override
  String get profileStatusActive => 'Activ';

  @override
  String get profileStatusTrialing => 'Perioadă de probă';

  @override
  String get profileStatusPastDue => 'Restant';

  @override
  String get profileStatusCanceled => 'Anulat';

  @override
  String get profileStatusIncomplete => 'Incomplet';

  @override
  String get profileStatusUnpaid => 'Neplătit';

  @override
  String get profileStatusPaid => 'Plătit';

  @override
  String get profileStatusInTransit => 'În tranzit';

  @override
  String get profileStatusFailed => 'Eșuat';

  @override
  String get profileStatusProcessing => 'În procesare';

  @override
  String get profileStatusCompleted => 'Finalizat';

  @override
  String get profileStatusSucceeded => 'Reușit';

  @override
  String profileMaxChars(int max) {
    return 'Folosiți cel mult $max caractere';
  }

  @override
  String get profilePhotoUpdated => 'Fotografia de profil a fost actualizată';

  @override
  String get profilePhotoUploadFailed =>
      'Fotografia nu a putut fi încărcată. Încercați din nou.';

  @override
  String get profileUpdated => 'Profil actualizat';

  @override
  String get profileTakePhoto => 'Faceți o fotografie';

  @override
  String get profileChooseFromGallery => 'Alegeți din galerie';

  @override
  String get profileFullName => 'Nume complet';

  @override
  String get profileFullNameHint => 'Numele dumneavoastră complet';

  @override
  String get profilePhone => 'Telefon';

  @override
  String get profileAddress => 'Adresă';

  @override
  String get profileAddressHint => 'Stradă, număr, oraș';

  @override
  String get profileBio => 'Despre mine';

  @override
  String get profileBioHint => 'Spuneți câteva cuvinte despre dumneavoastră';

  @override
  String get profileSaveChanges => 'Salvează modificările';

  @override
  String get profileChooseReason => 'Alegeți un motiv';

  @override
  String get profileAppealSubmitted =>
      'Contestația dumneavoastră a fost trimisă';

  @override
  String get profileAppealReview => 'Contestă recenzia';

  @override
  String get profileAppealSheetSubtitle =>
      'Spuneți-ne de ce echipa noastră ar trebui să verifice această recenzie.';

  @override
  String get profileReason => 'Motiv';

  @override
  String get profileDescriptionOptional => 'Descriere (opțional)';

  @override
  String get profileDescriptionHint => 'Adăugați detalii pentru moderator';

  @override
  String get profileSubmitAppeal => 'Trimite contestația';

  @override
  String get profileAppeals => 'Contestații';

  @override
  String get profileAppealAction => 'Contestă';

  @override
  String profileAppealStatusChip(String status) {
    return 'Contestație: $status';
  }

  @override
  String profileReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de recenzii',
      few: '$count recenzii',
      one: '$count recenzie',
    );
    return '$_temp0';
  }

  @override
  String get profileReviewsEmptyTitle => 'Încă nu există recenzii';

  @override
  String get profileReviewsEmptyMessage =>
      'Recenziile lucrărilor finalizate apar aici.';

  @override
  String get profileAppealStatusOpen => 'În analiză';

  @override
  String get profileAppealStatusRemoved => 'Recenzie eliminată';

  @override
  String get profileAppealStatusDismissed => 'Respinsă';

  @override
  String get profileReasonFalseReview => 'Recenzie falsă';

  @override
  String get profileReasonAbuse => 'Abuz';

  @override
  String get profileReasonOffTopic => 'În afara subiectului';

  @override
  String get profileReasonMisleading => 'Înșelătoare';

  @override
  String get profileReasonPolicyViolation => 'Încălcarea regulilor';

  @override
  String get profileReasonSpam => 'Spam';

  @override
  String get profileReasonMistake => 'Greșeală';

  @override
  String get profileReasonOther => 'Altul';

  @override
  String get profileAppealStatusTitle => 'Starea contestațiilor';

  @override
  String get profileAppealsEmptyTitle => 'Nicio contestație';

  @override
  String get profileAppealsEmptyMessage =>
      'Contestațiile trimise pentru recenzii apar aici.';

  @override
  String get profileReviewLabel => 'Recenzie';

  @override
  String profileReviewWithCode(String code) {
    return 'Recenzie $code';
  }

  @override
  String get profileCurrentPasswordRequired =>
      'Parola actuală este obligatorie';

  @override
  String get profilePasswordSameAsCurrent =>
      'Alegeți o parolă diferită de cea actuală';

  @override
  String get profilePasswordChanged => 'Parola dumneavoastră a fost schimbată';

  @override
  String get profileTempPasswordNotice =>
      'V-ați conectat cu o parolă temporară. Alegeți o parolă nouă pentru a continua. Introduceți parola temporară ca parolă actuală.';

  @override
  String get profileCurrentPassword => 'Parola actuală';

  @override
  String get profileCurrentPasswordHint => 'Introduceți parola actuală';

  @override
  String get profileNewPassword => 'Parolă nouă';

  @override
  String get profileNewPasswordHint => 'Cel puțin 8 caractere';

  @override
  String get profileConfirmNewPassword => 'Confirmați parola nouă';

  @override
  String get profileConfirmNewPasswordHint => 'Repetați parola nouă';

  @override
  String get profileUpdatePassword => 'Actualizează parola';

  @override
  String get profileNoPolicy => 'Nicio politică publicată încă';

  @override
  String get profilePrivacyPolicy => 'Politica de confidențialitate';

  @override
  String profileLastUpdated(String date) {
    return 'Ultima actualizare: $date';
  }

  @override
  String get profileRegionAll => 'Toate';

  @override
  String get profileRegionBrussels => 'Bruxelles';

  @override
  String get profileRegionFlanders => 'Flandra';

  @override
  String get profileRegionWallonia => 'Valonia';

  @override
  String get profileSubsidiesEmptyTitle => 'Nu s-au găsit subvenții';

  @override
  String get profileSubsidiesEmptyMessage => 'Încercați altă regiune.';

  @override
  String profileUpTo(String amount) {
    return 'Până la $amount';
  }

  @override
  String get profileLearnMore => 'Aflați mai multe';

  @override
  String profileSubscribedTo(String name) {
    return 'Acum sunteți abonat la $name';
  }

  @override
  String get profilePaymentCancelled => 'Plată anulată';

  @override
  String get profilePaymentFailed => 'Plata a eșuat. Încercați din nou.';

  @override
  String get profileCancelSubscription => 'Anulează abonamentul';

  @override
  String get profileCancelSubscriptionMessage =>
      'Planul rămâne activ până la sfârșitul perioadei curente, apoi nu se va reînnoi.';

  @override
  String get profileKeepPlan => 'Păstrează planul';

  @override
  String get profileSubscriptionEnding =>
      'Abonamentul se va încheia la sfârșitul perioadei';

  @override
  String get profileSubscriptionsUnavailable =>
      'Abonamentele nu sunt disponibile momentan. Toate funcțiile sunt gratuite.';

  @override
  String get profilePlans => 'Planuri';

  @override
  String get profileNoPlans => 'Nu există planuri disponibile.';

  @override
  String get profileCurrentPlan => 'Planul actual';

  @override
  String get profilePlanPremium => 'Premium';

  @override
  String get profilePlanFree => 'Gratuit';

  @override
  String profileEndsOn(String date) {
    return 'Se încheie pe $date (nu se reînnoiește)';
  }

  @override
  String profileRenewsOn(String date) {
    return 'Se reînnoiește pe $date';
  }

  @override
  String profileUpToAssets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Până la $count de echipamente',
      few: 'Până la $count echipamente',
      one: 'Până la $count echipament',
    );
    return '$_temp0';
  }

  @override
  String profileMessagesPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de mesaje pe zi',
      few: '$count mesaje pe zi',
      one: '$count mesaj pe zi',
    );
    return '$_temp0';
  }

  @override
  String get profileStatusCurrent => 'Actual';

  @override
  String get profileSubscribe => 'Abonează-te';

  @override
  String get profilePeriodMonth => 'lună';

  @override
  String profilePeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de luni',
      few: '$count luni',
      one: '$count lună',
    );
    return '$_temp0';
  }

  @override
  String get splashTagline => 'Conectăm abilități, construim încredere';
}
