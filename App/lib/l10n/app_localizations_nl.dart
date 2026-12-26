// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get activityTitle => 'Activiteit';

  @override
  String get activityFilterAll => 'Alle';

  @override
  String get activityFilterAwaitingPayment => 'Wacht op betaling';

  @override
  String get activityFilterInProgress => 'Bezig';

  @override
  String get activityFilterCompleted => 'Afgerond';

  @override
  String get activityEmptyTitle => 'Nog geen opdrachten';

  @override
  String get activityEmptyMessage =>
      'Accepteer een offerte van een vakman en uw opdrachten verschijnen hier.';

  @override
  String get activityProvider => 'Vakman';

  @override
  String get activityPayNow => 'Nu betalen';

  @override
  String get activityPaymentProcessingMessage =>
      'Betaling ontvangen. Stripe bevestigt deze; uw opdracht wordt zo bijgewerkt.';

  @override
  String get activityPaymentProcessingTitle => 'Bezig met verwerken';

  @override
  String get activityPaymentPaidMessage =>
      'Betaling ontvangen. Het geld staat veilig in escrow.';

  @override
  String get activityPaymentPaidTitle => 'Betaald';

  @override
  String get activityPaymentCancelled =>
      'Betaling geannuleerd. U kunt later betalen via Activiteit.';

  @override
  String get activityPaymentFailedMessage =>
      'Betaling mislukt. Probeer het opnieuw.';

  @override
  String get activityPaymentFailedTitle => 'Betaling mislukt';

  @override
  String get activityJobNotFound => 'Deze opdracht is niet gevonden.';

  @override
  String get activityValidateDialogTitle => 'Goedkeuren en betaling vrijgeven?';

  @override
  String get activityValidateDialogMessage =>
      'Het geld in escrow wordt vrijgegeven aan de vakman. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get activityReleasePayment => 'Betaling vrijgeven';

  @override
  String get activityWorkValidated =>
      'Werk goedgekeurd. De betaling is vrijgegeven aan de vakman.';

  @override
  String get activityRevisionDialogTitle => 'Een aanpassing vragen';

  @override
  String get activityRevisionDialogHint => 'Leg uit wat er nog moet gebeuren';

  @override
  String get activitySend => 'Versturen';

  @override
  String get activityRevisionRequested =>
      'Aanpassing gevraagd. De vakman is op de hoogte gebracht.';

  @override
  String get activityDisputeDialogTitle => 'Een geschil openen';

  @override
  String get activityDisputeDialogHint =>
      'Beschrijf het probleem (minstens 3 tekens)';

  @override
  String get activityOpenDispute => 'Geschil openen';

  @override
  String get activityDisputeTooShort =>
      'Beschrijf het probleem in minstens 3 tekens.';

  @override
  String get activityDisputeOpened =>
      'Geschil geopend. Ons team bekijkt het en neemt contact met u op.';

  @override
  String get activityCancelDialogTitle => 'Deze opdracht annuleren?';

  @override
  String get activityCancelDialogMessage =>
      'De opdracht wordt geannuleerd en de vakman op de hoogte gebracht. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get activityCancelJob => 'Opdracht annuleren';

  @override
  String get activityKeep => 'Behouden';

  @override
  String get activityJobCancelled => 'De opdracht is geannuleerd.';

  @override
  String get activityInvoiceOpenFailed => 'Kan de factuur niet openen.';

  @override
  String get activityReviewThanks => 'Bedankt voor uw beoordeling!';

  @override
  String get activityTaskEvidenceTitle => 'Bewijs van het werk';

  @override
  String get activityEvidence => 'Bewijs';

  @override
  String get activityNoEvidence => 'Er is nog geen bewijs ingediend.';

  @override
  String get activityWorkSummary => 'Samenvatting van het werk';

  @override
  String get activityNoSummary => 'Geen samenvatting opgegeven.';

  @override
  String get activityNote => 'Opmerking';

  @override
  String activitySubmittedAt(String date) {
    return 'Ingediend op $date';
  }

  @override
  String get activityRevisionHistory => 'Geschiedenis van aanpassingen';

  @override
  String get activityValidateButton => 'Goedkeuren en betaling vrijgeven';

  @override
  String get activityRequestRevision => 'Aanpassing vragen';

  @override
  String get activityWorkDetailsTitle => 'Details van de opdracht';

  @override
  String get activityAmount => 'Bedrag';

  @override
  String get activitySubtotal => 'Subtotaal';

  @override
  String get activityVat => 'Btw';

  @override
  String get activityTotal => 'Totaal';

  @override
  String get activityEscrowTracker => 'Escrow-overzicht';

  @override
  String activityPayAmount(String amount) {
    return '$amount betalen';
  }

  @override
  String get activityReviewEvidence => 'Bewijs bekijken';

  @override
  String get activityLeaveReview => 'Beoordeling achterlaten';

  @override
  String get activityDownloadInvoice => 'Factuur downloaden';

  @override
  String get activityOpenChat => 'Chat openen';

  @override
  String get activityCategory => 'Categorie';

  @override
  String get activityAddress => 'Adres';

  @override
  String get activityScheduled => 'Gepland';

  @override
  String get activityCreated => 'Aangemaakt';

  @override
  String get activityCompletedOn => 'Afgerond';

  @override
  String activityStepOf(int step, int total, String label) {
    return 'Stap $step van $total · $label';
  }

  @override
  String get activityStatusAwaitingPayment => 'Wacht op betaling';

  @override
  String get activityStatusEscrowFunded => 'Escrow gestort';

  @override
  String get activityStatusAssigned => 'Toegewezen';

  @override
  String get activityStatusInProgress => 'Bezig';

  @override
  String get activityStatusEvidenceSubmitted => 'Bewijs ingediend';

  @override
  String get activityStatusCompleted => 'Afgerond';

  @override
  String get activityStatusPaidOut => 'Uitbetaald';

  @override
  String get activityStatusDisputed => 'Betwist';

  @override
  String get activityStatusRefunded => 'Terugbetaald';

  @override
  String get activityStatusCancelled => 'Geannuleerd';

  @override
  String get activityRateTitle => 'Beoordeel het werk';

  @override
  String get activityChooseRating => 'Kies een score';

  @override
  String get activityReviewHint =>
      'Vertel anderen over uw ervaring (optioneel)';

  @override
  String get activitySubmit => 'Versturen';

  @override
  String get agendaTitlePlanner => 'Planning';

  @override
  String get agendaTitleAssigned => 'Toegewezen inzet';

  @override
  String get agendaSegmentUpcoming => 'Gepland';

  @override
  String get agendaSegmentInProgress => 'Bezig';

  @override
  String get agendaSegmentReview => 'In beoordeling';

  @override
  String get agendaSegmentDone => 'Afgerond';

  @override
  String get agendaEmptyUpcoming => 'Geen geplande opdrachten';

  @override
  String get agendaEmptyInProgress => 'Geen opdrachten bezig';

  @override
  String get agendaEmptyReview => 'Geen opdrachten in beoordeling';

  @override
  String get agendaEmptyDone => 'Geen afgeronde opdrachten';

  @override
  String get agendaEmptyMessage =>
      'Opdrachten verschijnen hier zodra ze deze fase bereiken.';

  @override
  String get agendaStartJob => 'Opdracht starten';

  @override
  String agendaStartJobMessage(String title) {
    return '\"$title\" nu starten? De klant krijgt een melding dat het werk is begonnen.';
  }

  @override
  String get agendaStart => 'Starten';

  @override
  String get agendaJobStarted => 'Opdracht gestart';

  @override
  String get agendaMap => 'Kaart';

  @override
  String get agendaChat => 'Chat';

  @override
  String get agendaSubmitEvidence => 'Bewijs indienen';

  @override
  String get agendaJobNotFound => 'Deze opdracht is niet gevonden.';

  @override
  String agendaMaxPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'U kunt maximaal $count foto’s toevoegen.',
      one: 'U kunt maximaal $count foto toevoegen.',
    );
    return '$_temp0';
  }

  @override
  String get agendaWaitUploads => 'Wacht tot alle foto’s zijn geüpload.';

  @override
  String get agendaUploadsFailed =>
      'Sommige foto’s zijn niet geüpload. Tik erop om het opnieuw te proberen of verwijder ze.';

  @override
  String get agendaEvidenceSubmitted =>
      'Bewijs ingediend. De klant beoordeelt uw werk.';

  @override
  String get agendaEvidenceTitle => 'Bewijs van uitvoering';

  @override
  String get agendaEvidenceLocked =>
      'Bewijs kan alleen worden ingediend terwijl de opdracht bezig is.';

  @override
  String get agendaRevisionRequests => 'Verzoeken om aanpassing';

  @override
  String get agendaSubmittedReport => 'Ingediend rapport';

  @override
  String get agendaSummary => 'Samenvatting';

  @override
  String get agendaNote => 'Opmerking';

  @override
  String get agendaFormTitle => 'Taak afronden en bewijs indienen';

  @override
  String get agendaSummaryHint => 'Wat is er gedaan?';

  @override
  String get agendaNoteOptional => 'Opmerking (optioneel)';

  @override
  String get agendaNoteHint => 'Wat de klant moet weten';

  @override
  String get agendaPhotos => 'Foto’s';

  @override
  String agendaUploadingProgress(int uploading, int total) {
    return '$uploading van $total uploaden…';
  }

  @override
  String get agendaSaveReport => 'Rapport opslaan';

  @override
  String get agendaAddPhoto => 'Toevoegen';

  @override
  String get agendaTakePhoto => 'Foto maken';

  @override
  String get agendaChooseGallery => 'Kiezen uit galerij';

  @override
  String get artisanTitle => 'Vakmensen';

  @override
  String get artisanFilterAll => 'Alle';

  @override
  String get artisanFilterTechnicians => 'Technici';

  @override
  String get artisanFilterCompanies => 'Bedrijven';

  @override
  String get artisanEmptyTitle => 'Geen vakmensen gevonden';

  @override
  String get artisanEmptyMessage =>
      'Hier zijn nog geen technici of bedrijven beschikbaar.';

  @override
  String get artisanChat => 'Chatten';

  @override
  String artisanJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opdrachten',
      one: '1 opdracht',
    );
    return '$_temp0';
  }

  @override
  String artisanCategoryCompany(String category) {
    return '$category · Bedrijf';
  }

  @override
  String artisanPriceFrom(String price) {
    return 'Vanaf $price';
  }

  @override
  String get artisanCompany => 'Bedrijf';

  @override
  String get artisanTechnician => 'Technicus';

  @override
  String get artisanChatRequestQuote => 'Chatten en offerte vragen';

  @override
  String get artisanNoProjects => 'Nog geen projecten';

  @override
  String get artisanNoReviews => 'Nog geen beoordelingen';

  @override
  String get artisanHoursAlways => 'Altijd';

  @override
  String get artisanInQueue => 'In wachtrij';

  @override
  String get artisanProjectsDone => 'Projecten voltooid';

  @override
  String get artisanOpenHours => 'Openingsuren';

  @override
  String get artisanPriceFromLabel => 'Prijs vanaf';

  @override
  String get artisanDispatchZone => 'Interventiezone';

  @override
  String get artisanDistance => 'Afstand';

  @override
  String get artisanPhone => 'Telefoon';

  @override
  String get artisanEmail => 'E-mail';

  @override
  String get artisanTabServices => 'Diensten';

  @override
  String get artisanTabOldProjects => 'Eerdere projecten';

  @override
  String get artisanTabReviews => 'Beoordelingen';

  @override
  String get artisanNoServices => 'Geen diensten vermeld';

  @override
  String get artisanEmergency => 'Spoed';

  @override
  String get artisanRegular => 'Standaard';

  @override
  String get artisanFromLower => 'vanaf';

  @override
  String artisanCompletedOn(String date) {
    return 'Voltooid op $date';
  }

  @override
  String get artisanViewDetails => 'Details bekijken';

  @override
  String get artisanProjectDetails => 'Projectdetails';

  @override
  String get artisanProjectNotFound => 'Project niet gevonden';

  @override
  String get artisanProjectUnavailable =>
      'Dit project is niet langer beschikbaar.';

  @override
  String get artisanStart => 'Start';

  @override
  String get artisanEnd => 'Einde';

  @override
  String get artisanCustomerReview => 'Beoordeling van de klant';

  @override
  String get artisanStatusCompleted => 'Voltooid';

  @override
  String get artisanStatusPaidOut => 'Uitbetaald';

  @override
  String get artisanProfileUnavailable => 'Dit profiel is niet beschikbaar.';

  @override
  String get artisanClose => 'Sluiten';

  @override
  String get authChooseRoleTitle => 'Kies uw rol';

  @override
  String get authChooseRoleSubtitle => 'Hoe gaat u Belwork gebruiken?';

  @override
  String get authRoleCustomer => 'Klant';

  @override
  String get authRoleCustomerSubtitle => 'Vind betrouwbare vakmannen';

  @override
  String get authRoleTechnician => 'Technicus';

  @override
  String get authRoleTechnicianSubtitle => 'Vind opdrachten in uw buurt';

  @override
  String get authForgotPasswordTitle => 'Wachtwoord vergeten?';

  @override
  String get authForgotPasswordSubtitle =>
      'Vul uw e-mailadres in en wij sturen u een code van 6 cijfers.';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authSendCode => 'Code verzenden';

  @override
  String get authLoginTitle => 'Welkom terug';

  @override
  String get authLoginSubtitle => 'Meld u aan om verder te gaan';

  @override
  String get authPassword => 'Wachtwoord';

  @override
  String get authRememberMe => 'Onthoud mij';

  @override
  String get authSignIn => 'Aanmelden';

  @override
  String get authNoAccount => 'Nog geen account?';

  @override
  String get authSignUp => 'Registreren';

  @override
  String get authPrivacyPolicies => 'Privacy en voorwaarden';

  @override
  String get authResetPasswordTitle => 'Wachtwoord opnieuw instellen';

  @override
  String authResetPasswordSubtitle(String email) {
    return 'Vul de code in die naar $email is gestuurd en kies een nieuw wachtwoord.';
  }

  @override
  String get authVerificationCode => 'Verificatiecode';

  @override
  String get authNewPassword => 'Nieuw wachtwoord';

  @override
  String get authConfirmNewPassword => 'Bevestig nieuw wachtwoord';

  @override
  String authResendCodeIn(int seconds) {
    return 'Code opnieuw verzenden over $seconds s';
  }

  @override
  String get authResendCode => 'Code opnieuw verzenden';

  @override
  String get authApplicationRejected => 'Aanvraag afgewezen';

  @override
  String get authAccountUnderReview => 'Account wordt beoordeeld';

  @override
  String get authApplicationNotApproved =>
      'Uw aanvraag als technicus is niet goedgekeurd.';

  @override
  String authUnderReviewMessage(String name) {
    return 'Bedankt voor uw registratie, $name! Ons team controleert uw btw-nummer en KBO-document. U kunt Belwork gebruiken zodra uw account is goedgekeurd.';
  }

  @override
  String authRejectionReason(String reason) {
    return 'Reden: $reason';
  }

  @override
  String get authCheckStatus => 'Status controleren';

  @override
  String get authLogOut => 'Afmelden';

  @override
  String get authRegisterTitle => 'Account aanmaken';

  @override
  String get authRegisterTechnicianSubtitle =>
      'Technicus-account — door ons team beoordeeld vóór activering';

  @override
  String get authRegisterCustomerSubtitle => 'Klantaccount';

  @override
  String get authCorporateEmail => 'Zakelijk e-mailadres';

  @override
  String get authFullName => 'Volledige naam';

  @override
  String get authFullNameHint => 'Jan Janssens';

  @override
  String get authCorporateVat => 'Btw-nummer van het bedrijf';

  @override
  String get authCbeRequirement => 'KBO-veiligheidsvereiste';

  @override
  String get authCbeUpload =>
      'KBO-document uploaden (pdf of afbeelding, max. 10 MB)';

  @override
  String get authCbeRequired => 'Het KBO-document is verplicht';

  @override
  String get authPasswordHint => 'Minstens 8 tekens';

  @override
  String get authConfirmPassword => 'Bevestig wachtwoord';

  @override
  String get authConfirmPasswordHint => 'Herhaal uw wachtwoord';

  @override
  String get authCreateAccountButton => 'Account aanmaken';

  @override
  String get authHaveAccount => 'Hebt u al een account?';

  @override
  String get authCodeResent =>
      'Er is een nieuwe code naar uw e-mailadres gestuurd.';

  @override
  String get authPasswordUpdated =>
      'Wachtwoord bijgewerkt. Meld u aan met uw nieuwe wachtwoord.';

  @override
  String get authAccountApproved => 'Uw account is goedgekeurd. Welkom!';

  @override
  String get authApplicationRejectedInfo => 'Uw aanvraag is afgewezen.';

  @override
  String get authStillUnderReview => 'Uw account wordt nog beoordeeld.';

  @override
  String get authFileReadError =>
      'Dit bestand kan niet worden gelezen. Probeer een ander bestand.';

  @override
  String get authFileTooLarge => 'Het bestand is te groot (max. 10 MB).';

  @override
  String authCbeUploadFailed(String error) {
    return 'Account aangemaakt, maar het KBO-document kon niet worden geüpload: $error';
  }

  @override
  String get chatMessagesTitle => 'Berichten';

  @override
  String get chatListEmptyTitle => 'Nog geen gesprekken';

  @override
  String get chatListEmptyMessage =>
      'Uw gesprekken met klanten en technici verschijnen hier.';

  @override
  String get chatTyping => 'typt…';

  @override
  String get chatConversationFallback => 'Gesprek';

  @override
  String get chatNoMessagesYet => 'Nog geen berichten';

  @override
  String get chatEmptyMessage => 'Zeg hallo om het gesprek te beginnen.';

  @override
  String get chatAttachment => 'Bijlage';

  @override
  String get chatPhoto => 'Foto';

  @override
  String chatPreviewQuotation(String title) {
    return 'Offerte: $title';
  }

  @override
  String get chatPhotoLibrary => 'Fotobibliotheek';

  @override
  String get chatTakePhoto => 'Foto maken';

  @override
  String get chatAttachPhoto => 'Foto bijvoegen';

  @override
  String get chatSendQuotation => 'Offerte versturen';

  @override
  String get chatMessageHint => 'Schrijf een bericht…';

  @override
  String get chatFileCannotOpen => 'Dit bestand kan niet worden geopend.';

  @override
  String get chatPaymentConfirming =>
      'Betaling ontvangen. Stripe bevestigt deze; uw opdracht wordt zo bijgewerkt.';

  @override
  String get chatPaymentBooked => 'Betaling ontvangen. Uw opdracht is geboekt.';

  @override
  String get chatQuotationAcceptedPayLater =>
      'Offerte geaccepteerd. U kunt de betaling afronden via uw activiteit.';

  @override
  String get chatPaymentFailed =>
      'Betaling mislukt. Probeer het opnieuw via uw activiteit.';

  @override
  String get chatDeclineTitle => 'Offerte weigeren?';

  @override
  String chatDeclineMessage(String title) {
    return 'De technicus krijgt te horen dat u \"$title\" hebt geweigerd.';
  }

  @override
  String get chatDecline => 'Weigeren';

  @override
  String get chatQuotationDeclined => 'Offerte geweigerd.';

  @override
  String get chatWithdrawTitle => 'Offerte intrekken?';

  @override
  String chatWithdrawMessage(String title) {
    return 'De klant kan \"$title\" niet meer accepteren.';
  }

  @override
  String get chatWithdraw => 'Intrekken';

  @override
  String get chatQuotationWithdrawn => 'Offerte ingetrokken.';

  @override
  String get chatQuotationSent => 'Offerte verstuurd.';

  @override
  String get chatTitleRequired => 'Titel is verplicht';

  @override
  String get chatHoursRequired => 'Arbeidsuren zijn verplicht';

  @override
  String get chatHoursMin => 'Arbeidsuren moeten minstens 0,25 zijn';

  @override
  String get chatRateRequired => 'Uurtarief is verplicht';

  @override
  String get chatRateMin => 'Uurtarief moet minstens 0 zijn';

  @override
  String get chatAmountMin => 'Bedrag moet minstens 0 zijn';

  @override
  String get chatEnterNumber => 'Voer een getal in';

  @override
  String chatLabourLine(String hours, String rate) {
    return 'Arbeid ($hours u × $rate)';
  }

  @override
  String get chatLabour => 'Arbeid';

  @override
  String get chatParts => 'Onderdelen';

  @override
  String get chatMaterial => 'Materiaal';

  @override
  String get chatSubtotal => 'Subtotaal';

  @override
  String chatVatRate(String rate) {
    return 'Btw $rate%';
  }

  @override
  String get chatVat => 'Btw';

  @override
  String chatPercent(int rate) {
    return '$rate%';
  }

  @override
  String get chatTotal => 'Totaal';

  @override
  String get chatAcceptAndPay => 'Accepteren en betalen';

  @override
  String get chatStatusSent => 'Wacht op beslissing';

  @override
  String get chatStatusAccepted => 'Geaccepteerd';

  @override
  String get chatStatusDeclined => 'Geweigerd';

  @override
  String get chatStatusWithdrawn => 'Ingetrokken';

  @override
  String get chatQuoteTitleLabel => 'Titel';

  @override
  String get chatQuoteTitleHint => 'bijv. Reparatie cv-ketel';

  @override
  String get chatQuoteDescriptionLabel => 'Beschrijving (optioneel)';

  @override
  String get chatQuoteDescriptionHint => 'Wat het werk omvat';

  @override
  String get chatQuoteHoursLabel => 'Arbeidsuren';

  @override
  String get chatQuoteRateLabel => 'Uurtarief (€)';

  @override
  String get chatQuotePartsLabel => 'Onderdelen (€)';

  @override
  String get chatQuoteMaterialLabel => 'Materiaal (€)';

  @override
  String get chatQuoteFinalTotalNote =>
      'Het eindtotaal wordt door Belwork berekend wanneer de offerte wordt verstuurd.';

  @override
  String get chatCloseImage => 'Sluiten';

  @override
  String get commonContinue => 'Doorgaan';

  @override
  String get commonCancel => 'Annuleren';

  @override
  String get commonSave => 'Opslaan';

  @override
  String get commonRetry => 'Opnieuw proberen';

  @override
  String get commonOk => 'OK';

  @override
  String get commonDismiss => 'Sluiten';

  @override
  String get languageTitle => 'Kies uw taal';

  @override
  String get languageSubtitle => 'U kunt dit later wijzigen in uw profiel.';

  @override
  String get languageMenu => 'Taal';

  @override
  String get languageSaved => 'Taal bijgewerkt';

  @override
  String get coreAppTagline => 'Vakmanschap verbinden, vertrouwen opbouwen';

  @override
  String get coreGenericError => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get coreNoInternet =>
      'Geen internetverbinding. Controleer uw netwerk en probeer het opnieuw.';

  @override
  String get coreSessionExpired => 'Uw sessie is verlopen. Meld u opnieuw aan.';

  @override
  String get coreRetry => 'Opnieuw';

  @override
  String get coreGoHome => 'Naar startpagina';

  @override
  String get coreSubmit => 'Verzenden';

  @override
  String get coreSeeAll => 'Alles bekijken';

  @override
  String get coreConfirm => 'Bevestigen';

  @override
  String get coreAppealFalseReview => 'Valse beoordeling';

  @override
  String get coreAppealAbuse => 'Misbruik';

  @override
  String get coreAppealOffTopic => 'Niet relevant';

  @override
  String get coreAppealMisleading => 'Misleidend';

  @override
  String get coreAppealPolicyViolation => 'Schending van het beleid';

  @override
  String get coreAppealSpam => 'Spam';

  @override
  String get coreAppealMistake => 'Vergissing';

  @override
  String get coreAppealOther => 'Overig';

  @override
  String get coreNoConnectionTitle => 'Geen verbinding';

  @override
  String get coreErrorNoInternetTitle => 'Geen internetverbinding';

  @override
  String get coreErrorTitle => 'Er ging iets mis';

  @override
  String get coreEmptyTitle => 'Nog niets te zien';

  @override
  String get coreFieldRequired => 'Dit veld is verplicht';

  @override
  String coreValidationLabelRequired(String label) {
    return '$label is verplicht';
  }

  @override
  String get coreValidationEmailRequired => 'E-mailadres is verplicht';

  @override
  String get coreValidationEmailInvalid => 'Voer een geldig e-mailadres in';

  @override
  String get coreValidationPasswordRequired => 'Wachtwoord is verplicht';

  @override
  String coreValidationMinChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gebruik minstens $count tekens',
      one: 'Gebruik minstens $count teken',
    );
    return '$_temp0';
  }

  @override
  String coreValidationMaxChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gebruik maximaal $count tekens',
      one: 'Gebruik maximaal $count teken',
    );
    return '$_temp0';
  }

  @override
  String get coreValidationConfirmPassword => 'Bevestig uw wachtwoord';

  @override
  String get coreValidationPasswordsMismatch =>
      'Wachtwoorden komen niet overeen';

  @override
  String get coreValidationFullNameRequired => 'Volledige naam is verplicht';

  @override
  String get coreValidationFullNameShort => 'Voer uw volledige naam in';

  @override
  String get coreValidationVatRequired =>
      'Btw-nummer van het bedrijf is verplicht';

  @override
  String get coreValidationVatInvalid =>
      'Voer een geldig btw-nummer in, bijv. BE0123456789';

  @override
  String get coreValidationPhoneRequired => 'Telefoonnummer is verplicht';

  @override
  String get coreValidationPhoneInvalid => 'Voer een geldig telefoonnummer in';

  @override
  String get coreValidationValue => 'Waarde';

  @override
  String get coreValidationNumberInvalid => 'Voer een getal in';

  @override
  String coreValidationMin(String label, String min) {
    return '$label moet minstens $min zijn';
  }

  @override
  String coreValidationMax(String label, String max) {
    return '$label mag maximaal $max zijn';
  }

  @override
  String get coreValidationOtp => 'Voer de 6-cijferige code in';

  @override
  String get corePaymentsNotConfigured =>
      'Betalingen zijn nog niet ingesteld. Probeer het later opnieuw.';

  @override
  String get corePaymentFailed => 'Betaling mislukt.';

  @override
  String get corePaymentFailedRetry => 'Betaling mislukt. Probeer het opnieuw.';

  @override
  String get corePaymentNotStarted =>
      'De betaling kon niet worden gestart. Probeer het opnieuw vanuit de opdracht.';

  @override
  String get corePhotoCameraDenied =>
      'Geef toegang tot de camera in de instellingen van uw telefoon om foto\'s toe te voegen.';

  @override
  String get corePhotoGalleryDenied =>
      'Geef toegang tot foto\'s in de instellingen van uw telefoon om foto\'s toe te voegen.';

  @override
  String get corePhotoCameraFailed => 'Kan de camera niet openen.';

  @override
  String get corePhotoGalleryFailed => 'Kan de galerij niet openen.';

  @override
  String get coreLinkPhoneFailed => 'Kan de telefoon-app niet openen.';

  @override
  String get coreLinkFailed => 'Kan de link niet openen.';

  @override
  String coreHourly(String amount) {
    return '$amount/u';
  }

  @override
  String get coreYesterday => 'Gisteren';

  @override
  String get coreJustNow => 'Zojuist';

  @override
  String coreMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min geleden',
    );
    return '$_temp0';
  }

  @override
  String coreHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count u geleden',
    );
    return '$_temp0';
  }

  @override
  String coreDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen geleden',
      one: '$count dag geleden',
    );
    return '$_temp0';
  }

  @override
  String get customerProfileTitle => 'Klantprofiel';

  @override
  String get customerProfileFallbackName => 'Klant';

  @override
  String get customerProfileReviewsHeading => 'Beoordelingen over deze klant';

  @override
  String get customerProfileEmptyTitle => 'Nog geen beoordelingen';

  @override
  String get customerProfileEmptyMessage =>
      'Andere vakmensen hebben deze klant nog niet beoordeeld.';

  @override
  String get customerProfileChatQuote => 'Chatten en offerte sturen';

  @override
  String get customerProfileNoRatings => 'Geen scores';

  @override
  String get errorNoInternetTitle => 'Geen internetverbinding';

  @override
  String get errorNoInternetMessage =>
      'Geen internetverbinding. Controleer uw netwerk en probeer het opnieuw.';

  @override
  String get errorRetry => 'Opnieuw proberen';

  @override
  String get errorGoHome => 'Naar startpagina';

  @override
  String get errorNoDataTitle => 'Oeps!';

  @override
  String get errorNoDataMessage => 'Hier zijn nog geen gegevens.';

  @override
  String get errorNotFoundTitle => 'We kunnen deze pagina niet vinden';

  @override
  String get errorNotFoundMessage =>
      'De pagina die u zoekt is verplaatst of bestaat niet meer.';

  @override
  String get homeAllServices => 'Alle diensten';

  @override
  String get homeSearchServices => 'Diensten zoeken';

  @override
  String get homeNoServices => 'Nog geen diensten';

  @override
  String get homeNoMatchingServices => 'Geen overeenkomende diensten';

  @override
  String get homeTryAnotherSearch => 'Probeer een andere zoekterm.';

  @override
  String get homeEmptyMessage => 'Categorieën en vakmannen verschijnen hier.';

  @override
  String get homeGoodMorning => 'Goedemorgen';

  @override
  String get homeGoodAfternoon => 'Goedemiddag';

  @override
  String get homeGoodEvening => 'Goedenavond';

  @override
  String get homeWelcome => 'Welkom';

  @override
  String homeHiName(String name) {
    return 'Hallo $name';
  }

  @override
  String get homeNotifications => 'Meldingen';

  @override
  String get homeServiceCategories => 'Dienstcategorieën';

  @override
  String get homeSeeAll => 'Alles bekijken';

  @override
  String get homeRecommendedArtisans => 'Aanbevolen vakmannen';

  @override
  String get homeViewAll => 'Alles bekijken';

  @override
  String get homeInquireQuote => 'Offerte aanvragen';

  @override
  String get homeService247 => 'SERVICE 24/7';

  @override
  String get homeUrgentHelp => 'Dringend hulp nodig?';

  @override
  String get homeSosMessage =>
      'Verstuur een SOS-oproep en vakmannen in de buurt reageren.';

  @override
  String get homeRequestDispatch => 'Interventie aanvragen';

  @override
  String homeRatesFrom(String rate) {
    return 'Vanaf $rate';
  }

  @override
  String get mainNavHome => 'Home';

  @override
  String get mainNavManage => 'Beheren';

  @override
  String get mainNavPlanner => 'Planner';

  @override
  String get mainNavAgenda => 'Agenda';

  @override
  String get mainNavActivity => 'Activiteit';

  @override
  String get mainNavChat => 'Chat';

  @override
  String get mainNavProfile => 'Profiel';

  @override
  String get manageTitle => 'Beheren';

  @override
  String get manageHoursTitle => 'Werkuren';

  @override
  String get manageHoursSubtitle => 'Wanneer klanten u kunnen boeken';

  @override
  String get manageOpens => 'Opent';

  @override
  String get manageCloses => 'Sluit';

  @override
  String get manageSaveHours => 'Uren opslaan';

  @override
  String get manageZoneTitle => 'Werkgebied';

  @override
  String get manageZoneSubtitle => 'Hoe ver u reist voor opdrachten';

  @override
  String manageDistanceKm(int km) {
    return '$km km';
  }

  @override
  String get manageSaveZone => 'Gebied opslaan';

  @override
  String get manageRouteTitle => 'Kansen onderweg';

  @override
  String get manageRouteSubtitle =>
      'Ontvang aanbiedingen voor opdrachten op uw route';

  @override
  String get manageRouteEnable => 'Kansen onderweg inschakelen';

  @override
  String get manageCategoriesTitle => 'Categorieën';

  @override
  String get manageCategoriesSubtitle => 'Vakgebieden waarin u werkt';

  @override
  String get manageNoCategories => 'Geen categorieën beschikbaar.';

  @override
  String get manageSaveCategories => 'Categorieën opslaan';

  @override
  String get manageServicesTitle => 'Diensten';

  @override
  String get manageServicesSubtitle => 'Diensten met prijs die u aanbiedt';

  @override
  String get manageNoServices =>
      'Nog geen diensten. Voeg uw eerste dienst toe.';

  @override
  String get manageAddService => 'Dienst toevoegen';

  @override
  String get manageEditService => 'Dienst bewerken';

  @override
  String get manageLevelRegular => 'Standaard';

  @override
  String get manageLevelEmergency => 'Spoed';

  @override
  String get manageEdit => 'Bewerken';

  @override
  String get manageDelete => 'Verwijderen';

  @override
  String get manageDeleteServiceTitle => 'Dienst verwijderen';

  @override
  String manageDeleteServiceMessage(String name) {
    return '\"$name\" uit uw diensten verwijderen?';
  }

  @override
  String get manageVerificationTitle => 'Verificatie';

  @override
  String get manageVerificationSubtitle => 'Btw en KBO-inschrijving';

  @override
  String get manageVatLabel => 'Btw-nummer van het bedrijf';

  @override
  String get manageSaveVat => 'Btw opslaan';

  @override
  String get manageCbeDocument => 'KBO-document';

  @override
  String get manageNoDocument => 'Geen document geüpload';

  @override
  String get manageUploadNew => 'Nieuw uploaden';

  @override
  String get manageStatusVerified => 'Geverifieerd';

  @override
  String get manageStatusBlocked => 'Geblokkeerd';

  @override
  String get manageStatusRejected => 'Afgewezen';

  @override
  String get manageStatusPending => 'In afwachting';

  @override
  String get manageHoursInvalid =>
      'De sluitingstijd moet na de openingstijd liggen.';

  @override
  String get manageHoursSaved => 'Werkuren opgeslagen';

  @override
  String get manageZoneSaved => 'Werkgebied opgeslagen';

  @override
  String get manageRouteSaved => 'Kansen onderweg opgeslagen';

  @override
  String get manageSelectCategory => 'Selecteer minstens één categorie.';

  @override
  String get manageCategoriesSaved => 'Categorieën opgeslagen';

  @override
  String get manageServiceAdded => 'Dienst toegevoegd';

  @override
  String get manageServiceUpdated => 'Dienst bijgewerkt';

  @override
  String get manageServiceRemoved => 'Dienst verwijderd';

  @override
  String get manageVatRequired =>
      'Het btw-nummer van het bedrijf is verplicht.';

  @override
  String get manageVatSaved => 'Btw-nummer opgeslagen';

  @override
  String get manageFilePickerError => 'Kan de bestandskiezer niet openen.';

  @override
  String get manageCbeUploaded => 'KBO-document geüpload';

  @override
  String get manageFileReadError => 'Kan het geselecteerde bestand niet lezen.';

  @override
  String get manageServiceName => 'Naam van de dienst';

  @override
  String get manageServiceNameHint => 'bv. Onderhoud cv-ketel';

  @override
  String get managePriceLabel => 'Prijs (€)';

  @override
  String get managePrice => 'Prijs';

  @override
  String get manageLevel => 'Niveau';

  @override
  String get manageSaveChanges => 'Wijzigingen opslaan';

  @override
  String get modelsRoleCustomer => 'Klant';

  @override
  String get modelsRoleTechnician => 'Technicus';

  @override
  String get modelsRoleEmployee => 'Medewerker';

  @override
  String get modelsRoleCompanyAdmin => 'Bedrijfsbeheerder';

  @override
  String get modelsRoleAdmin => 'Beheerder';

  @override
  String get modelsJobAwaitingPayment => 'Wacht op betaling';

  @override
  String get modelsJobEscrowFunded => 'Escrow gestort';

  @override
  String get modelsJobAssigned => 'Toegewezen';

  @override
  String get modelsJobInProgress => 'Bezig';

  @override
  String get modelsJobEvidenceSubmitted => 'Bewijs ingediend';

  @override
  String get modelsJobCompleted => 'Voltooid';

  @override
  String get modelsJobPaidOut => 'Uitbetaald';

  @override
  String get modelsJobDisputed => 'Betwist';

  @override
  String get modelsJobRefunded => 'Terugbetaald';

  @override
  String get modelsJobCancelled => 'Geannuleerd';

  @override
  String get modelsQuotationAwaitingDecision => 'Wacht op beslissing';

  @override
  String get modelsQuotationAccepted => 'Geaccepteerd';

  @override
  String get modelsQuotationDeclined => 'Geweigerd';

  @override
  String get modelsQuotationWithdrawn => 'Ingetrokken';

  @override
  String get modelsAppealUnderReview => 'In behandeling';

  @override
  String get modelsAppealReviewRemoved => 'Beoordeling verwijderd';

  @override
  String get modelsAppealDismissed => 'Afgewezen';

  @override
  String get modelsAssetDispatch => 'Interventie';

  @override
  String get modelsAssetAnnualRecurring => 'Jaarlijks terugkerend';

  @override
  String get modelsPeriodMonth => 'maand';

  @override
  String modelsPeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maanden',
      one: '$count maand',
    );
    return '$_temp0';
  }

  @override
  String get modelsArtisanCompany => 'Bedrijf';

  @override
  String get notificationsTitle => 'Meldingen';

  @override
  String get notificationsMarkAllRead => 'Alles als gelezen markeren';

  @override
  String get notificationsEmptyTitle => 'Geen meldingen';

  @override
  String get notificationsEmptyMessage =>
      'Updates over uw opdrachten en berichten verschijnen hier.';

  @override
  String get notificationsDelete => 'Verwijderen';

  @override
  String get opportunitiesHello => 'Hallo';

  @override
  String opportunitiesHelloName(String name) {
    return 'Hallo, $name';
  }

  @override
  String get opportunitiesSubtitle => 'Kansen langs mijn route';

  @override
  String get opportunitiesNotifications => 'Meldingen';

  @override
  String get opportunitiesFilterAll => 'Alle';

  @override
  String get opportunitiesAnnualRecurring => 'Jaarlijks terugkerend';

  @override
  String get opportunitiesDispatch => 'Interventie';

  @override
  String get opportunitiesEmptyTitle => 'Momenteel geen kansen';

  @override
  String get opportunitiesEmptyMessage =>
      'Nieuwe aanvragen in de buurt van uw route verschijnen hier.';

  @override
  String get opportunitiesUrgencyLow => 'Laag';

  @override
  String get opportunitiesUrgencyMedium => 'Gemiddeld';

  @override
  String get opportunitiesUrgencyHigh => 'Hoog';

  @override
  String get plannerTitle => 'Planner';

  @override
  String get plannerAddAsset => 'Installatie toevoegen';

  @override
  String get plannerEditAsset => 'Installatie bewerken';

  @override
  String get plannerEmptyTitle => 'Nog geen installaties';

  @override
  String get plannerEmptyMessage =>
      'Voeg uw ketel, dak of andere installatie toe om inspecties te plannen en offertes te ontvangen.';

  @override
  String get plannerUncategorised => 'Geen categorie';

  @override
  String get plannerUrgency => 'Urgentie';

  @override
  String get plannerUrgencyHigh => 'Hoog';

  @override
  String get plannerUrgencyMedium => 'Gemiddeld';

  @override
  String get plannerUrgencyLow => 'Laag';

  @override
  String get plannerUrgencyHighTag => 'Hoge urgentie';

  @override
  String get plannerUrgencyMediumTag => 'Gemiddelde urgentie';

  @override
  String get plannerUrgencyLowTag => 'Lage urgentie';

  @override
  String get plannerKindAnnualRecurring => 'Jaarlijks terugkerend';

  @override
  String get plannerKindAnnual => 'Jaarlijks';

  @override
  String get plannerKindDispatch => 'Interventie';

  @override
  String plannerOffersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offertes',
      one: '1 offerte',
    );
    return '$_temp0';
  }

  @override
  String get plannerAssetName => 'Naam van de installatie';

  @override
  String get plannerAssetNameRequired => 'Naam van de installatie is verplicht';

  @override
  String get plannerAssetNameHint => 'bv. Gasketel, Dak, Warmtepomp';

  @override
  String get plannerType => 'Type';

  @override
  String get plannerAnnualHelp =>
      'Jaarlijkse inspectie: we herinneren u en de vakmensen vóór de datum.';

  @override
  String get plannerDispatchHelp =>
      'Eenmalige aanvraag: vakmensen in uw buurt worden nu verwittigd.';

  @override
  String get plannerMonth => 'Maand';

  @override
  String get plannerDay => 'Dag';

  @override
  String get plannerChooseMonth => 'Kies een maand';

  @override
  String get plannerChooseDay => 'Kies een dag';

  @override
  String get plannerCategory => 'Categorie';

  @override
  String get plannerChooseCategory => 'Kies een categorie';

  @override
  String get plannerCategoriesError =>
      'Categorieën konden niet worden geladen.';

  @override
  String get plannerRetry => 'Opnieuw';

  @override
  String get plannerDescription => 'Beschrijving';

  @override
  String get plannerDescriptionHint =>
      'Merk, model, leeftijd, wat er moet gebeuren...';

  @override
  String get plannerAddress => 'Adres';

  @override
  String get plannerAddressHint => 'Straat, nummer, postcode, gemeente';

  @override
  String get plannerPhotos => 'Foto\'s';

  @override
  String get plannerAddPhoto => 'Toevoegen';

  @override
  String get plannerSaveChanges => 'Wijzigingen opslaan';

  @override
  String plannerMaxPhotos(int max) {
    return 'U kunt tot $max foto\'s toevoegen.';
  }

  @override
  String get plannerAssetUpdated => 'Installatie bijgewerkt.';

  @override
  String get plannerAssetAdded =>
      'Installatie toegevoegd. Vakmensen in uw buurt kunnen nu offertes sturen.';

  @override
  String get plannerPaymentConfirming =>
      'Betaling ontvangen. Stripe bevestigt ze; uw opdracht wordt zo bijgewerkt.';

  @override
  String get plannerPaidMessage =>
      'Offerte aanvaard en betaald. Het geld staat in escrow tot u het werk goedkeurt.';

  @override
  String get plannerPaidTitle => 'Betaald';

  @override
  String get plannerPaymentCancelled =>
      'Offerte aanvaard. De betaling is geannuleerd; u kunt later betalen via Activiteit.';

  @override
  String get plannerPaymentFailedMessage =>
      'Betaling mislukt. U kunt het opnieuw proberen via Activiteit.';

  @override
  String get plannerPaymentFailedTitle => 'Betaling mislukt';

  @override
  String get plannerNoConversation =>
      'Er is geen gesprek gekoppeld aan deze offerte.';

  @override
  String get plannerDeleteTitle => 'Installatie verwijderen?';

  @override
  String plannerDeleteMessage(String name) {
    return '\"$name\" en de openstaande aanvragen worden verwijderd.';
  }

  @override
  String get plannerDelete => 'Verwijderen';

  @override
  String get plannerAssetDeleted => 'Installatie verwijderd.';

  @override
  String get plannerEdit => 'Bewerken';

  @override
  String get plannerTargetDate => 'Streefdatum';

  @override
  String get plannerEveryYearOn => 'Elk jaar op';

  @override
  String get plannerStatus => 'Status';

  @override
  String get plannerStatusOpen => 'Open';

  @override
  String get plannerStatusInProgress => 'Bezig';

  @override
  String get plannerStatusClosed => 'Afgesloten';

  @override
  String get plannerOffers => 'Offertes';

  @override
  String get plannerNoOffers =>
      'Nog geen offertes. Vakmensen in uw buurt sturen binnenkort een offerte.';

  @override
  String plannerLabour(String hours, String rate) {
    return 'Arbeid ($hours u × $rate)';
  }

  @override
  String get plannerParts => 'Onderdelen';

  @override
  String get plannerMaterials => 'Materialen';

  @override
  String get plannerSubtotal => 'Subtotaal';

  @override
  String plannerVat(String rate) {
    return 'Btw $rate%';
  }

  @override
  String get plannerChat => 'Chatten';

  @override
  String get plannerAcceptPay => 'Aanvaarden en betalen';

  @override
  String get plannerQuoteAwaiting => 'Wacht op beslissing';

  @override
  String get plannerQuoteAccepted => 'Aanvaard';

  @override
  String get plannerQuoteDeclined => 'Geweigerd';

  @override
  String get plannerQuoteWithdrawn => 'Ingetrokken';

  @override
  String get profileTitle => 'Profiel';

  @override
  String get profileMenuEditProfile => 'Profiel bewerken';

  @override
  String get profileMenuPassword => 'Wachtwoord';

  @override
  String get profileMenuMyRating => 'Mijn beoordeling';

  @override
  String get profileMenuSubscription => 'Abonnement';

  @override
  String get profileMenuPayoutHistory => 'Uitbetalingsgeschiedenis';

  @override
  String get profileMenuRegionalSubsidy => 'Regionale premies';

  @override
  String get profileMenuPrivacy => 'Privacy en beleid';

  @override
  String get profileMenuSupport => 'Contact opnemen met support';

  @override
  String get profileSupportEmailSubject => 'Belwork-support';

  @override
  String get profileMenuDeleteAccount => 'Account verwijderen';

  @override
  String get profileLogOut => 'Uitloggen';

  @override
  String get profileLogOutConfirm => 'Weet u zeker dat u wilt uitloggen?';

  @override
  String get profileDeleteDialogTitle => 'Account verwijderen?';

  @override
  String get profileDeleteDialogMessage =>
      'Dit kan niet ongedaan worden gemaakt. Uw account en persoonsgegevens worden definitief verwijderd.';

  @override
  String get profileDeleteConfirmButton => 'Verwijderen';

  @override
  String get profileDeleteSuccess => 'Uw account is verwijderd';

  @override
  String get profileDeleteBeforeContinue => 'Voordat u verdergaat';

  @override
  String get profileDeleteWarningProfile =>
      'Uw profiel, foto\'s en persoonlijke gegevens worden definitief verwijderd.';

  @override
  String get profileDeleteWarningHistory =>
      'Uw opdrachtgeschiedenis, offertes en berichten zijn niet langer toegankelijk.';

  @override
  String get profileDeleteWarningSubscription =>
      'Een actief abonnement wordt opgezegd.';

  @override
  String get profileDeleteWarningPending =>
      'Openstaande uitbetalingen of lopende opdrachten kunnen verwijdering verhinderen tot ze zijn afgehandeld.';

  @override
  String get profileDeleteWarningUndone =>
      'Deze actie kan niet ongedaan worden gemaakt.';

  @override
  String profileDeleteTypeToConfirm(String word) {
    return 'Typ $word om te bevestigen';
  }

  @override
  String get profileDeleteMyAccount => 'Mijn account verwijderen';

  @override
  String get profilePayoutSetupFailed =>
      'Kan het instellen van uitbetalingen niet starten. Probeer het opnieuw.';

  @override
  String get profileWithdrawTitle => 'Inkomsten opnemen';

  @override
  String profileWithdrawMessage(String amount) {
    return '$amount overmaken naar uw uitbetalingsrekening?';
  }

  @override
  String get profileWithdrawConfirm => 'Opnemen';

  @override
  String get profileWithdrawSuccess => 'Opname aangevraagd';

  @override
  String profileWithdrawAmount(String amount) {
    return '$amount opnemen';
  }

  @override
  String get profilePayouts => 'Uitbetalingen';

  @override
  String get profilePayoutsEmptyTitle => 'Nog geen uitbetalingen';

  @override
  String get profilePayoutsEmptyMessage =>
      'Uw uitbetalingen worden hier weergegeven.';

  @override
  String get profileNetEarning => 'Netto-inkomsten';

  @override
  String get profilePending => 'In behandeling';

  @override
  String profilePaidJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count betaalde opdrachten',
      one: '$count betaalde opdracht',
    );
    return '$_temp0';
  }

  @override
  String profilePendingJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count openstaande opdrachten',
      one: '$count openstaande opdracht',
    );
    return '$_temp0';
  }

  @override
  String get profilePayoutFinishSetup =>
      'Rond het instellen van uw uitbetalingsrekening af om uw inkomsten te ontvangen.';

  @override
  String get profilePayoutStartSetup =>
      'Stel een uitbetalingsrekening in om uw inkomsten te ontvangen.';

  @override
  String get profileSetUpPayouts => 'Uitbetalingen instellen';

  @override
  String get profileMethodStandard => 'Standaard';

  @override
  String get profileMethodInstant => 'Direct';

  @override
  String get profileStatusActive => 'Actief';

  @override
  String get profileStatusTrialing => 'Proefperiode';

  @override
  String get profileStatusPastDue => 'Achterstallig';

  @override
  String get profileStatusCanceled => 'Geannuleerd';

  @override
  String get profileStatusIncomplete => 'Onvolledig';

  @override
  String get profileStatusUnpaid => 'Onbetaald';

  @override
  String get profileStatusPaid => 'Betaald';

  @override
  String get profileStatusInTransit => 'Onderweg';

  @override
  String get profileStatusFailed => 'Mislukt';

  @override
  String get profileStatusProcessing => 'In verwerking';

  @override
  String get profileStatusCompleted => 'Voltooid';

  @override
  String get profileStatusSucceeded => 'Geslaagd';

  @override
  String profileMaxChars(int max) {
    return 'Gebruik maximaal $max tekens';
  }

  @override
  String get profilePhotoUpdated => 'Profielfoto bijgewerkt';

  @override
  String get profilePhotoUploadFailed =>
      'Kan de foto niet uploaden. Probeer het opnieuw.';

  @override
  String get profileUpdated => 'Profiel bijgewerkt';

  @override
  String get profileTakePhoto => 'Foto maken';

  @override
  String get profileChooseFromGallery => 'Kiezen uit galerij';

  @override
  String get profileFullName => 'Volledige naam';

  @override
  String get profileFullNameHint => 'Uw volledige naam';

  @override
  String get profilePhone => 'Telefoon';

  @override
  String get profileAddress => 'Adres';

  @override
  String get profileAddressHint => 'Straat, nummer, gemeente';

  @override
  String get profileBio => 'Bio';

  @override
  String get profileBioHint => 'Vertel iets over uzelf';

  @override
  String get profileSaveChanges => 'Wijzigingen opslaan';

  @override
  String get profileChooseReason => 'Kies een reden';

  @override
  String get profileAppealSubmitted => 'Uw bezwaar is ingediend';

  @override
  String get profileAppealReview => 'Bezwaar tegen beoordeling';

  @override
  String get profileAppealSheetSubtitle =>
      'Vertel ons waarom ons team deze beoordeling moet controleren.';

  @override
  String get profileReason => 'Reden';

  @override
  String get profileDescriptionOptional => 'Beschrijving (optioneel)';

  @override
  String get profileDescriptionHint => 'Voeg details toe voor de moderator';

  @override
  String get profileSubmitAppeal => 'Bezwaar indienen';

  @override
  String get profileAppeals => 'Bezwaren';

  @override
  String get profileAppealAction => 'Bezwaar maken';

  @override
  String profileAppealStatusChip(String status) {
    return 'Bezwaar: $status';
  }

  @override
  String profileReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count beoordelingen',
      one: '$count beoordeling',
    );
    return '$_temp0';
  }

  @override
  String get profileReviewsEmptyTitle => 'Nog geen beoordelingen';

  @override
  String get profileReviewsEmptyMessage =>
      'Beoordelingen van voltooide opdrachten verschijnen hier.';

  @override
  String get profileAppealStatusOpen => 'In behandeling';

  @override
  String get profileAppealStatusRemoved => 'Beoordeling verwijderd';

  @override
  String get profileAppealStatusDismissed => 'Afgewezen';

  @override
  String get profileReasonFalseReview => 'Valse beoordeling';

  @override
  String get profileReasonAbuse => 'Misbruik';

  @override
  String get profileReasonOffTopic => 'Niet relevant';

  @override
  String get profileReasonMisleading => 'Misleidend';

  @override
  String get profileReasonPolicyViolation => 'Schending van het beleid';

  @override
  String get profileReasonSpam => 'Spam';

  @override
  String get profileReasonMistake => 'Vergissing';

  @override
  String get profileReasonOther => 'Andere';

  @override
  String get profileAppealStatusTitle => 'Status van bezwaren';

  @override
  String get profileAppealsEmptyTitle => 'Geen bezwaren';

  @override
  String get profileAppealsEmptyMessage =>
      'Bezwaren die u over beoordelingen indient, verschijnen hier.';

  @override
  String get profileReviewLabel => 'Beoordeling';

  @override
  String profileReviewWithCode(String code) {
    return 'Beoordeling $code';
  }

  @override
  String get profileCurrentPasswordRequired => 'Huidig wachtwoord is verplicht';

  @override
  String get profilePasswordSameAsCurrent =>
      'Kies een ander wachtwoord dan het huidige';

  @override
  String get profilePasswordChanged => 'Uw wachtwoord is gewijzigd';

  @override
  String get profileTempPasswordNotice =>
      'U bent ingelogd met een tijdelijk wachtwoord. Kies een nieuw wachtwoord om verder te gaan. Voer het tijdelijke wachtwoord in als huidig wachtwoord.';

  @override
  String get profileCurrentPassword => 'Huidig wachtwoord';

  @override
  String get profileCurrentPasswordHint => 'Voer uw huidige wachtwoord in';

  @override
  String get profileNewPassword => 'Nieuw wachtwoord';

  @override
  String get profileNewPasswordHint => 'Minimaal 8 tekens';

  @override
  String get profileConfirmNewPassword => 'Nieuw wachtwoord bevestigen';

  @override
  String get profileConfirmNewPasswordHint => 'Herhaal het nieuwe wachtwoord';

  @override
  String get profileUpdatePassword => 'Wachtwoord bijwerken';

  @override
  String get profileNoPolicy => 'Nog geen beleid gepubliceerd';

  @override
  String get profilePrivacyPolicy => 'Privacybeleid';

  @override
  String profileLastUpdated(String date) {
    return 'Laatst bijgewerkt op $date';
  }

  @override
  String get profileRegionAll => 'Alle';

  @override
  String get profileRegionBrussels => 'Brussel';

  @override
  String get profileRegionFlanders => 'Vlaanderen';

  @override
  String get profileRegionWallonia => 'Wallonië';

  @override
  String get profileSubsidiesEmptyTitle => 'Geen premies gevonden';

  @override
  String get profileSubsidiesEmptyMessage => 'Probeer een andere regio.';

  @override
  String profileUpTo(String amount) {
    return 'Tot $amount';
  }

  @override
  String get profileLearnMore => 'Meer info';

  @override
  String profileSubscribedTo(String name) {
    return 'U bent nu geabonneerd op $name';
  }

  @override
  String get profilePaymentCancelled => 'Betaling geannuleerd';

  @override
  String get profilePaymentFailed => 'Betaling mislukt. Probeer het opnieuw.';

  @override
  String get profileCancelSubscription => 'Abonnement opzeggen';

  @override
  String get profileCancelSubscriptionMessage =>
      'Uw abonnement blijft actief tot het einde van de huidige periode en wordt daarna niet verlengd.';

  @override
  String get profileKeepPlan => 'Abonnement behouden';

  @override
  String get profileSubscriptionEnding =>
      'Uw abonnement eindigt aan het einde van de periode';

  @override
  String get profileSubscriptionsUnavailable =>
      'Abonnementen zijn momenteel niet beschikbaar. Alle functies zijn gratis te gebruiken.';

  @override
  String get profilePlans => 'Abonnementen';

  @override
  String get profileNoPlans => 'Geen abonnementen beschikbaar.';

  @override
  String get profileCurrentPlan => 'Huidig abonnement';

  @override
  String get profilePlanPremium => 'Premium';

  @override
  String get profilePlanFree => 'Gratis';

  @override
  String profileEndsOn(String date) {
    return 'Eindigt op $date (wordt niet verlengd)';
  }

  @override
  String profileRenewsOn(String date) {
    return 'Wordt verlengd op $date';
  }

  @override
  String profileUpToAssets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tot $count installaties',
      one: 'Tot $count installatie',
    );
    return '$_temp0';
  }

  @override
  String profileMessagesPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count berichten per dag',
      one: '$count bericht per dag',
    );
    return '$_temp0';
  }

  @override
  String get profileStatusCurrent => 'Huidig';

  @override
  String get profileSubscribe => 'Abonneren';

  @override
  String get profilePeriodMonth => 'maand';

  @override
  String profilePeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maanden',
      one: '$count maand',
    );
    return '$_temp0';
  }

  @override
  String get splashTagline => 'Vakmanschap verbinden, vertrouwen opbouwen';
}
