// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get activityTitle => 'Aktivität';

  @override
  String get activityFilterAll => 'Alle';

  @override
  String get activityFilterAwaitingPayment => 'Zahlung ausstehend';

  @override
  String get activityFilterInProgress => 'In Bearbeitung';

  @override
  String get activityFilterCompleted => 'Abgeschlossen';

  @override
  String get activityEmptyTitle => 'Noch keine Aufträge';

  @override
  String get activityEmptyMessage =>
      'Nehmen Sie ein Angebot eines Dienstleisters an, dann erscheinen Ihre Aufträge hier.';

  @override
  String get activityProvider => 'Dienstleister';

  @override
  String get activityPayNow => 'Jetzt bezahlen';

  @override
  String get activityPaymentProcessingMessage =>
      'Zahlung erhalten. Stripe bestätigt sie gerade; Ihr Auftrag wird gleich aktualisiert.';

  @override
  String get activityPaymentProcessingTitle => 'Wird verarbeitet';

  @override
  String get activityPaymentPaidMessage =>
      'Zahlung erhalten. Das Geld wird sicher treuhänderisch verwahrt.';

  @override
  String get activityPaymentPaidTitle => 'Bezahlt';

  @override
  String get activityPaymentCancelled =>
      'Zahlung abgebrochen. Sie können später unter Aktivität bezahlen.';

  @override
  String get activityPaymentFailedMessage =>
      'Zahlung fehlgeschlagen. Bitte versuchen Sie es erneut.';

  @override
  String get activityPaymentFailedTitle => 'Zahlung fehlgeschlagen';

  @override
  String get activityJobNotFound => 'Dieser Auftrag wurde nicht gefunden.';

  @override
  String get activityValidateDialogTitle => 'Bestätigen und Zahlung freigeben?';

  @override
  String get activityValidateDialogMessage =>
      'Das treuhänderisch verwahrte Geld wird an den Dienstleister ausgezahlt. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get activityReleasePayment => 'Zahlung freigeben';

  @override
  String get activityWorkValidated =>
      'Arbeit bestätigt. Die Zahlung wird an den Dienstleister freigegeben.';

  @override
  String get activityRevisionDialogTitle => 'Nachbesserung anfordern';

  @override
  String get activityRevisionDialogHint => 'Erklären Sie, was noch zu tun ist';

  @override
  String get activitySend => 'Senden';

  @override
  String get activityRevisionRequested =>
      'Nachbesserung angefordert. Der Dienstleister wurde benachrichtigt.';

  @override
  String get activityDisputeDialogTitle => 'Streitfall eröffnen';

  @override
  String get activityDisputeDialogHint =>
      'Beschreiben Sie das Problem (mindestens 3 Zeichen)';

  @override
  String get activityOpenDispute => 'Streitfall eröffnen';

  @override
  String get activityDisputeTooShort =>
      'Bitte beschreiben Sie das Problem mit mindestens 3 Zeichen.';

  @override
  String get activityDisputeOpened =>
      'Streitfall eröffnet. Unser Team prüft ihn und meldet sich bei Ihnen.';

  @override
  String get activityCancelDialogTitle => 'Diesen Auftrag stornieren?';

  @override
  String get activityCancelDialogMessage =>
      'Der Auftrag wird storniert und der Dienstleister benachrichtigt. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get activityCancelJob => 'Auftrag stornieren';

  @override
  String get activityKeep => 'Behalten';

  @override
  String get activityJobCancelled => 'Der Auftrag wurde storniert.';

  @override
  String get activityInvoiceOpenFailed =>
      'Die Rechnung konnte nicht geöffnet werden.';

  @override
  String get activityReviewThanks => 'Danke für Ihre Bewertung!';

  @override
  String get activityTaskEvidenceTitle => 'Arbeitsnachweis';

  @override
  String get activityEvidence => 'Nachweis';

  @override
  String get activityNoEvidence => 'Es wurde noch kein Nachweis eingereicht.';

  @override
  String get activityWorkSummary => 'Zusammenfassung der Arbeit';

  @override
  String get activityNoSummary => 'Keine Zusammenfassung angegeben.';

  @override
  String get activityNote => 'Hinweis';

  @override
  String activitySubmittedAt(String date) {
    return 'Eingereicht am $date';
  }

  @override
  String get activityRevisionHistory => 'Verlauf der Nachbesserungen';

  @override
  String get activityValidateButton => 'Bestätigen und Zahlung freigeben';

  @override
  String get activityRequestRevision => 'Nachbesserung anfordern';

  @override
  String get activityWorkDetailsTitle => 'Auftragsdetails';

  @override
  String get activityAmount => 'Betrag';

  @override
  String get activitySubtotal => 'Zwischensumme';

  @override
  String get activityVat => 'MwSt.';

  @override
  String get activityTotal => 'Gesamt';

  @override
  String get activityEscrowTracker => 'Treuhand-Verlauf';

  @override
  String activityPayAmount(String amount) {
    return '$amount bezahlen';
  }

  @override
  String get activityReviewEvidence => 'Nachweis prüfen';

  @override
  String get activityLeaveReview => 'Bewertung abgeben';

  @override
  String get activityDownloadInvoice => 'Rechnung herunterladen';

  @override
  String get activityOpenChat => 'Chat öffnen';

  @override
  String get activityCategory => 'Kategorie';

  @override
  String get activityAddress => 'Adresse';

  @override
  String get activityScheduled => 'Geplant';

  @override
  String get activityCreated => 'Erstellt';

  @override
  String get activityCompletedOn => 'Abgeschlossen';

  @override
  String activityStepOf(int step, int total, String label) {
    return 'Schritt $step von $total · $label';
  }

  @override
  String get activityStatusAwaitingPayment => 'Zahlung ausstehend';

  @override
  String get activityStatusEscrowFunded => 'Treuhand eingezahlt';

  @override
  String get activityStatusAssigned => 'Zugewiesen';

  @override
  String get activityStatusInProgress => 'In Bearbeitung';

  @override
  String get activityStatusEvidenceSubmitted => 'Nachweis eingereicht';

  @override
  String get activityStatusCompleted => 'Abgeschlossen';

  @override
  String get activityStatusPaidOut => 'Ausgezahlt';

  @override
  String get activityStatusDisputed => 'Strittig';

  @override
  String get activityStatusRefunded => 'Erstattet';

  @override
  String get activityStatusCancelled => 'Storniert';

  @override
  String get activityRateTitle => 'Arbeit bewerten';

  @override
  String get activityChooseRating => 'Wählen Sie eine Bewertung';

  @override
  String get activityReviewHint =>
      'Berichten Sie anderen von Ihrer Erfahrung (optional)';

  @override
  String get activitySubmit => 'Absenden';

  @override
  String get agendaTitlePlanner => 'Planer';

  @override
  String get agendaTitleAssigned => 'Zugewiesene Einsätze';

  @override
  String get agendaSegmentUpcoming => 'Anstehend';

  @override
  String get agendaSegmentInProgress => 'In Bearbeitung';

  @override
  String get agendaSegmentReview => 'In Prüfung';

  @override
  String get agendaSegmentDone => 'Erledigt';

  @override
  String get agendaEmptyUpcoming => 'Keine anstehenden Aufträge';

  @override
  String get agendaEmptyInProgress => 'Keine Aufträge in Bearbeitung';

  @override
  String get agendaEmptyReview => 'Keine Aufträge in Prüfung';

  @override
  String get agendaEmptyDone => 'Keine erledigten Aufträge';

  @override
  String get agendaEmptyMessage =>
      'Aufträge erscheinen hier, sobald sie diese Phase erreichen.';

  @override
  String get agendaStartJob => 'Auftrag starten';

  @override
  String agendaStartJobMessage(String title) {
    return '„$title“ jetzt starten? Der Kunde wird benachrichtigt, dass die Arbeit begonnen hat.';
  }

  @override
  String get agendaStart => 'Starten';

  @override
  String get agendaJobStarted => 'Auftrag gestartet';

  @override
  String get agendaMap => 'Karte';

  @override
  String get agendaChat => 'Chat';

  @override
  String get agendaSubmitEvidence => 'Nachweis einreichen';

  @override
  String get agendaJobNotFound => 'Dieser Auftrag wurde nicht gefunden.';

  @override
  String agendaMaxPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sie können bis zu $count Fotos hinzufügen.',
      one: 'Sie können bis zu $count Foto hinzufügen.',
    );
    return '$_temp0';
  }

  @override
  String get agendaWaitUploads =>
      'Bitte warten Sie, bis alle Fotos hochgeladen sind.';

  @override
  String get agendaUploadsFailed =>
      'Einige Fotos konnten nicht hochgeladen werden. Tippen Sie darauf, um es erneut zu versuchen, oder entfernen Sie sie.';

  @override
  String get agendaEvidenceSubmitted =>
      'Nachweis eingereicht. Der Kunde prüft Ihre Arbeit.';

  @override
  String get agendaEvidenceTitle => 'Arbeitsnachweis';

  @override
  String get agendaEvidenceLocked =>
      'Nachweise können nur eingereicht werden, solange der Auftrag in Bearbeitung ist.';

  @override
  String get agendaRevisionRequests => 'Nachbesserungsanfragen';

  @override
  String get agendaSubmittedReport => 'Eingereichter Bericht';

  @override
  String get agendaSummary => 'Zusammenfassung';

  @override
  String get agendaNote => 'Notiz';

  @override
  String get agendaFormTitle => 'Auftrag abschließen & Nachweis einreichen';

  @override
  String get agendaSummaryHint => 'Was wurde gemacht?';

  @override
  String get agendaNoteOptional => 'Notiz (optional)';

  @override
  String get agendaNoteHint => 'Was der Kunde wissen sollte';

  @override
  String get agendaPhotos => 'Fotos';

  @override
  String agendaUploadingProgress(int uploading, int total) {
    return '$uploading von $total werden hochgeladen…';
  }

  @override
  String get agendaSaveReport => 'Bericht speichern';

  @override
  String get agendaAddPhoto => 'Hinzufügen';

  @override
  String get agendaTakePhoto => 'Foto aufnehmen';

  @override
  String get agendaChooseGallery => 'Aus Galerie wählen';

  @override
  String get artisanTitle => 'Handwerker';

  @override
  String get artisanFilterAll => 'Alle';

  @override
  String get artisanFilterTechnicians => 'Techniker';

  @override
  String get artisanFilterCompanies => 'Unternehmen';

  @override
  String get artisanEmptyTitle => 'Keine Handwerker gefunden';

  @override
  String get artisanEmptyMessage =>
      'Hier sind noch keine Techniker oder Unternehmen verfügbar.';

  @override
  String get artisanChat => 'Chat';

  @override
  String artisanJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufträge',
      one: '1 Auftrag',
    );
    return '$_temp0';
  }

  @override
  String artisanCategoryCompany(String category) {
    return '$category · Unternehmen';
  }

  @override
  String artisanPriceFrom(String price) {
    return 'Ab $price';
  }

  @override
  String get artisanCompany => 'Unternehmen';

  @override
  String get artisanTechnician => 'Techniker';

  @override
  String get artisanChatRequestQuote => 'Chatten & Angebot anfragen';

  @override
  String get artisanNoProjects => 'Noch keine Projekte';

  @override
  String get artisanNoReviews => 'Noch keine Bewertungen';

  @override
  String get artisanHoursAlways => 'Immer';

  @override
  String get artisanInQueue => 'In Warteschlange';

  @override
  String get artisanProjectsDone => 'Projekte erledigt';

  @override
  String get artisanOpenHours => 'Öffnungszeiten';

  @override
  String get artisanPriceFromLabel => 'Preis ab';

  @override
  String get artisanDispatchZone => 'Einsatzgebiet';

  @override
  String get artisanDistance => 'Entfernung';

  @override
  String get artisanPhone => 'Telefon';

  @override
  String get artisanEmail => 'E-Mail';

  @override
  String get artisanTabServices => 'Leistungen';

  @override
  String get artisanTabOldProjects => 'Frühere Projekte';

  @override
  String get artisanTabReviews => 'Bewertungen';

  @override
  String get artisanNoServices => 'Keine Leistungen angegeben';

  @override
  String get artisanEmergency => 'Notfall';

  @override
  String get artisanRegular => 'Regulär';

  @override
  String get artisanFromLower => 'ab';

  @override
  String artisanCompletedOn(String date) {
    return 'Abgeschlossen am $date';
  }

  @override
  String get artisanViewDetails => 'Details ansehen';

  @override
  String get artisanProjectDetails => 'Projektdetails';

  @override
  String get artisanProjectNotFound => 'Projekt nicht gefunden';

  @override
  String get artisanProjectUnavailable =>
      'Dieses Projekt ist nicht mehr verfügbar.';

  @override
  String get artisanStart => 'Beginn';

  @override
  String get artisanEnd => 'Ende';

  @override
  String get artisanCustomerReview => 'Kundenbewertung';

  @override
  String get artisanStatusCompleted => 'Abgeschlossen';

  @override
  String get artisanStatusPaidOut => 'Ausgezahlt';

  @override
  String get artisanProfileUnavailable => 'Dieses Profil ist nicht verfügbar.';

  @override
  String get artisanClose => 'Schließen';

  @override
  String get authChooseRoleTitle => 'Wählen Sie Ihre Rolle';

  @override
  String get authChooseRoleSubtitle => 'Wie möchten Sie Belwork nutzen?';

  @override
  String get authRoleCustomer => 'Kunde';

  @override
  String get authRoleCustomerSubtitle => 'Finden Sie zuverlässige Handwerker';

  @override
  String get authRoleTechnician => 'Techniker';

  @override
  String get authRoleTechnicianSubtitle => 'Aufträge in Ihrer Nähe';

  @override
  String get authForgotPasswordTitle => 'Passwort vergessen?';

  @override
  String get authForgotPasswordSubtitle =>
      'Geben Sie Ihre E-Mail-Adresse ein und wir senden Ihnen einen 6-stelligen Code.';

  @override
  String get authEmail => 'E-Mail';

  @override
  String get authSendCode => 'Code senden';

  @override
  String get authLoginTitle => 'Willkommen zurück';

  @override
  String get authLoginSubtitle => 'Melden Sie sich an, um fortzufahren';

  @override
  String get authPassword => 'Passwort';

  @override
  String get authRememberMe => 'Angemeldet bleiben';

  @override
  String get authSignIn => 'Anmelden';

  @override
  String get authNoAccount => 'Noch kein Konto?';

  @override
  String get authSignUp => 'Registrieren';

  @override
  String get authPrivacyPolicies => 'Datenschutz & Richtlinien';

  @override
  String get authResetPasswordTitle => 'Passwort zurücksetzen';

  @override
  String authResetPasswordSubtitle(String email) {
    return 'Geben Sie den an $email gesendeten Code ein und wählen Sie ein neues Passwort.';
  }

  @override
  String get authVerificationCode => 'Bestätigungscode';

  @override
  String get authNewPassword => 'Neues Passwort';

  @override
  String get authConfirmNewPassword => 'Neues Passwort bestätigen';

  @override
  String authResendCodeIn(int seconds) {
    return 'Code erneut senden in $seconds s';
  }

  @override
  String get authResendCode => 'Code erneut senden';

  @override
  String get authApplicationRejected => 'Antrag abgelehnt';

  @override
  String get authAccountUnderReview => 'Konto wird geprüft';

  @override
  String get authApplicationNotApproved =>
      'Ihr Antrag als Techniker wurde nicht genehmigt.';

  @override
  String authUnderReviewMessage(String name) {
    return 'Danke für Ihre Registrierung, $name! Unser Team prüft Ihre USt-IdNr. und Ihr ZDU-Dokument. Sie können Belwork nutzen, sobald Ihr Konto genehmigt ist.';
  }

  @override
  String authRejectionReason(String reason) {
    return 'Grund: $reason';
  }

  @override
  String get authCheckStatus => 'Status prüfen';

  @override
  String get authLogOut => 'Abmelden';

  @override
  String get authRegisterTitle => 'Konto erstellen';

  @override
  String get authRegisterTechnicianSubtitle =>
      'Techniker-Konto — wird vor der Aktivierung von unserem Team geprüft';

  @override
  String get authRegisterCustomerSubtitle => 'Kundenkonto';

  @override
  String get authCorporateEmail => 'Geschäftliche E-Mail';

  @override
  String get authFullName => 'Vollständiger Name';

  @override
  String get authFullNameHint => 'Max Mustermann';

  @override
  String get authCorporateVat => 'USt-IdNr. des Unternehmens';

  @override
  String get authCbeRequirement => 'ZDU-Sicherheitsanforderung';

  @override
  String get authCbeUpload =>
      'ZDU-Dokument hochladen (PDF oder Bild, max. 10 MB)';

  @override
  String get authCbeRequired => 'Das ZDU-Dokument ist erforderlich';

  @override
  String get authPasswordHint => 'Mindestens 8 Zeichen';

  @override
  String get authConfirmPassword => 'Passwort bestätigen';

  @override
  String get authConfirmPasswordHint => 'Passwort wiederholen';

  @override
  String get authCreateAccountButton => 'Konto erstellen';

  @override
  String get authHaveAccount => 'Haben Sie bereits ein Konto?';

  @override
  String get authCodeResent =>
      'Ein neuer Code wurde an Ihre E-Mail-Adresse gesendet.';

  @override
  String get authPasswordUpdated =>
      'Passwort aktualisiert. Melden Sie sich mit Ihrem neuen Passwort an.';

  @override
  String get authAccountApproved => 'Ihr Konto wurde genehmigt. Willkommen!';

  @override
  String get authApplicationRejectedInfo => 'Ihr Antrag wurde abgelehnt.';

  @override
  String get authStillUnderReview => 'Ihr Konto wird noch geprüft.';

  @override
  String get authFileReadError =>
      'Diese Datei konnte nicht gelesen werden. Versuchen Sie eine andere.';

  @override
  String get authFileTooLarge => 'Die Datei ist zu groß (max. 10 MB).';

  @override
  String authCbeUploadFailed(String error) {
    return 'Konto erstellt, aber das ZDU-Dokument konnte nicht hochgeladen werden: $error';
  }

  @override
  String get chatMessagesTitle => 'Nachrichten';

  @override
  String get chatListEmptyTitle => 'Noch keine Unterhaltungen';

  @override
  String get chatListEmptyMessage =>
      'Ihre Chats mit Kunden und Technikern werden hier angezeigt.';

  @override
  String get chatTyping => 'schreibt…';

  @override
  String get chatConversationFallback => 'Unterhaltung';

  @override
  String get chatNoMessagesYet => 'Noch keine Nachrichten';

  @override
  String get chatEmptyMessage =>
      'Sagen Sie Hallo, um die Unterhaltung zu beginnen.';

  @override
  String get chatAttachment => 'Anhang';

  @override
  String get chatPhoto => 'Foto';

  @override
  String chatPreviewQuotation(String title) {
    return 'Angebot: $title';
  }

  @override
  String get chatPhotoLibrary => 'Fotomediathek';

  @override
  String get chatTakePhoto => 'Foto aufnehmen';

  @override
  String get chatAttachPhoto => 'Foto anhängen';

  @override
  String get chatSendQuotation => 'Angebot senden';

  @override
  String get chatMessageHint => 'Nachricht schreiben…';

  @override
  String get chatFileCannotOpen => 'Diese Datei kann nicht geöffnet werden.';

  @override
  String get chatPaymentConfirming =>
      'Zahlung erhalten. Stripe bestätigt sie; Ihr Auftrag wird gleich aktualisiert.';

  @override
  String get chatPaymentBooked => 'Zahlung erhalten. Ihr Auftrag ist gebucht.';

  @override
  String get chatQuotationAcceptedPayLater =>
      'Angebot angenommen. Sie können die Zahlung in Ihrer Aktivität abschließen.';

  @override
  String get chatPaymentFailed =>
      'Zahlung fehlgeschlagen. Versuchen Sie es in Ihrer Aktivität erneut.';

  @override
  String get chatDeclineTitle => 'Angebot ablehnen?';

  @override
  String chatDeclineMessage(String title) {
    return 'Der Techniker wird informiert, dass Sie „$title“ abgelehnt haben.';
  }

  @override
  String get chatDecline => 'Ablehnen';

  @override
  String get chatQuotationDeclined => 'Angebot abgelehnt.';

  @override
  String get chatWithdrawTitle => 'Angebot zurückziehen?';

  @override
  String chatWithdrawMessage(String title) {
    return 'Der Kunde kann „$title“ dann nicht mehr annehmen.';
  }

  @override
  String get chatWithdraw => 'Zurückziehen';

  @override
  String get chatQuotationWithdrawn => 'Angebot zurückgezogen.';

  @override
  String get chatQuotationSent => 'Angebot gesendet.';

  @override
  String get chatTitleRequired => 'Titel ist erforderlich';

  @override
  String get chatHoursRequired => 'Arbeitsstunden sind erforderlich';

  @override
  String get chatHoursMin => 'Arbeitsstunden müssen mindestens 0,25 betragen';

  @override
  String get chatRateRequired => 'Stundensatz ist erforderlich';

  @override
  String get chatRateMin => 'Stundensatz muss mindestens 0 betragen';

  @override
  String get chatAmountMin => 'Betrag muss mindestens 0 betragen';

  @override
  String get chatEnterNumber => 'Geben Sie eine Zahl ein';

  @override
  String chatLabourLine(String hours, String rate) {
    return 'Arbeit ($hours Std. × $rate)';
  }

  @override
  String get chatLabour => 'Arbeit';

  @override
  String get chatParts => 'Teile';

  @override
  String get chatMaterial => 'Material';

  @override
  String get chatSubtotal => 'Zwischensumme';

  @override
  String chatVatRate(String rate) {
    return 'MwSt. $rate %';
  }

  @override
  String get chatVat => 'MwSt.';

  @override
  String chatPercent(int rate) {
    return '$rate %';
  }

  @override
  String get chatTotal => 'Gesamt';

  @override
  String get chatAcceptAndPay => 'Annehmen und bezahlen';

  @override
  String get chatStatusSent => 'Entscheidung ausstehend';

  @override
  String get chatStatusAccepted => 'Angenommen';

  @override
  String get chatStatusDeclined => 'Abgelehnt';

  @override
  String get chatStatusWithdrawn => 'Zurückgezogen';

  @override
  String get chatQuoteTitleLabel => 'Titel';

  @override
  String get chatQuoteTitleHint => 'z. B. Heizkesselreparatur';

  @override
  String get chatQuoteDescriptionLabel => 'Beschreibung (optional)';

  @override
  String get chatQuoteDescriptionHint => 'Was die Arbeit umfasst';

  @override
  String get chatQuoteHoursLabel => 'Arbeitsstunden';

  @override
  String get chatQuoteRateLabel => 'Stundensatz (€)';

  @override
  String get chatQuotePartsLabel => 'Teile (€)';

  @override
  String get chatQuoteMaterialLabel => 'Material (€)';

  @override
  String get chatQuoteFinalTotalNote =>
      'Der Endbetrag wird von Belwork beim Senden des Angebots berechnet.';

  @override
  String get chatCloseImage => 'Schließen';

  @override
  String get commonContinue => 'Weiter';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonSave => 'Speichern';

  @override
  String get commonRetry => 'Erneut versuchen';

  @override
  String get commonOk => 'OK';

  @override
  String get commonDismiss => 'Schließen';

  @override
  String get languageTitle => 'Wählen Sie Ihre Sprache';

  @override
  String get languageSubtitle =>
      'Sie können sie später in Ihrem Profil ändern.';

  @override
  String get languageMenu => 'Sprache';

  @override
  String get languageSaved => 'Sprache aktualisiert';

  @override
  String get coreAppTagline => 'Fähigkeiten verbinden, Vertrauen aufbauen';

  @override
  String get coreGenericError =>
      'Etwas ist schiefgelaufen. Bitte versuchen Sie es erneut.';

  @override
  String get coreNoInternet =>
      'Keine Internetverbindung. Prüfen Sie Ihr Netzwerk und versuchen Sie es erneut.';

  @override
  String get coreSessionExpired =>
      'Ihre Sitzung ist abgelaufen. Bitte melden Sie sich erneut an.';

  @override
  String get coreRetry => 'Erneut versuchen';

  @override
  String get coreGoHome => 'Zur Startseite';

  @override
  String get coreSubmit => 'Senden';

  @override
  String get coreSeeAll => 'Alle anzeigen';

  @override
  String get coreConfirm => 'Bestätigen';

  @override
  String get coreAppealFalseReview => 'Falsche Bewertung';

  @override
  String get coreAppealAbuse => 'Missbrauch';

  @override
  String get coreAppealOffTopic => 'Themenfremd';

  @override
  String get coreAppealMisleading => 'Irreführend';

  @override
  String get coreAppealPolicyViolation => 'Richtlinienverstoß';

  @override
  String get coreAppealSpam => 'Spam';

  @override
  String get coreAppealMistake => 'Versehen';

  @override
  String get coreAppealOther => 'Sonstiges';

  @override
  String get coreNoConnectionTitle => 'Keine Verbindung';

  @override
  String get coreErrorNoInternetTitle => 'Keine Internetverbindung';

  @override
  String get coreErrorTitle => 'Etwas ist schiefgelaufen';

  @override
  String get coreEmptyTitle => 'Noch nichts vorhanden';

  @override
  String get coreFieldRequired => 'Dieses Feld ist erforderlich';

  @override
  String coreValidationLabelRequired(String label) {
    return '$label ist erforderlich';
  }

  @override
  String get coreValidationEmailRequired => 'E-Mail-Adresse ist erforderlich';

  @override
  String get coreValidationEmailInvalid =>
      'Geben Sie eine gültige E-Mail-Adresse ein';

  @override
  String get coreValidationPasswordRequired => 'Passwort ist erforderlich';

  @override
  String coreValidationMinChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mindestens $count Zeichen verwenden',
    );
    return '$_temp0';
  }

  @override
  String coreValidationMaxChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Höchstens $count Zeichen verwenden',
    );
    return '$_temp0';
  }

  @override
  String get coreValidationConfirmPassword => 'Bestätigen Sie Ihr Passwort';

  @override
  String get coreValidationPasswordsMismatch =>
      'Die Passwörter stimmen nicht überein';

  @override
  String get coreValidationFullNameRequired =>
      'Vollständiger Name ist erforderlich';

  @override
  String get coreValidationFullNameShort =>
      'Geben Sie Ihren vollständigen Namen ein';

  @override
  String get coreValidationVatRequired =>
      'USt-IdNr. des Unternehmens ist erforderlich';

  @override
  String get coreValidationVatInvalid =>
      'Geben Sie eine gültige USt-IdNr. ein, z. B. BE0123456789';

  @override
  String get coreValidationPhoneRequired => 'Telefonnummer ist erforderlich';

  @override
  String get coreValidationPhoneInvalid =>
      'Geben Sie eine gültige Telefonnummer ein';

  @override
  String get coreValidationValue => 'Wert';

  @override
  String get coreValidationNumberInvalid => 'Geben Sie eine Zahl ein';

  @override
  String coreValidationMin(String label, String min) {
    return '$label muss mindestens $min betragen';
  }

  @override
  String coreValidationMax(String label, String max) {
    return '$label darf höchstens $max betragen';
  }

  @override
  String get coreValidationOtp => 'Geben Sie den 6-stelligen Code ein';

  @override
  String get corePaymentsNotConfigured =>
      'Zahlungen sind noch nicht eingerichtet. Bitte versuchen Sie es später erneut.';

  @override
  String get corePaymentFailed => 'Zahlung fehlgeschlagen.';

  @override
  String get corePaymentFailedRetry =>
      'Zahlung fehlgeschlagen. Bitte versuchen Sie es erneut.';

  @override
  String get corePaymentNotStarted =>
      'Die Zahlung konnte nicht gestartet werden. Versuchen Sie es im Auftrag erneut.';

  @override
  String get corePhotoCameraDenied =>
      'Erlauben Sie den Kamerazugriff in den Telefoneinstellungen, um Fotos hinzuzufügen.';

  @override
  String get corePhotoGalleryDenied =>
      'Erlauben Sie den Fotozugriff in den Telefoneinstellungen, um Fotos hinzuzufügen.';

  @override
  String get corePhotoCameraFailed =>
      'Die Kamera konnte nicht geöffnet werden.';

  @override
  String get corePhotoGalleryFailed =>
      'Die Galerie konnte nicht geöffnet werden.';

  @override
  String get coreLinkPhoneFailed =>
      'Die Telefon-App konnte nicht geöffnet werden.';

  @override
  String get coreLinkFailed => 'Der Link konnte nicht geöffnet werden.';

  @override
  String coreHourly(String amount) {
    return '$amount/Std.';
  }

  @override
  String get coreYesterday => 'Gestern';

  @override
  String get coreJustNow => 'Gerade eben';

  @override
  String coreMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Min.',
    );
    return '$_temp0';
  }

  @override
  String coreHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Std.',
    );
    return '$_temp0';
  }

  @override
  String coreDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Tagen',
      one: 'vor $count Tag',
    );
    return '$_temp0';
  }

  @override
  String get customerProfileTitle => 'Kundenprofil';

  @override
  String get customerProfileFallbackName => 'Kunde';

  @override
  String get customerProfileReviewsHeading => 'Bewertungen zu diesem Kunden';

  @override
  String get customerProfileEmptyTitle => 'Noch keine Bewertungen';

  @override
  String get customerProfileEmptyMessage =>
      'Andere Dienstleister haben diesen Kunden noch nicht bewertet.';

  @override
  String get customerProfileChatQuote => 'Chatten und Angebot senden';

  @override
  String get customerProfileNoRatings => 'Keine Bewertungen';

  @override
  String get errorNoInternetTitle => 'Keine Internetverbindung';

  @override
  String get errorNoInternetMessage =>
      'Keine Internetverbindung. Prüfen Sie Ihr Netzwerk und versuchen Sie es erneut.';

  @override
  String get errorRetry => 'Erneut versuchen';

  @override
  String get errorGoHome => 'Zur Startseite';

  @override
  String get errorNoDataTitle => 'Hoppla!';

  @override
  String get errorNoDataMessage => 'Hier gibt es noch keine Daten.';

  @override
  String get errorNotFoundTitle => 'Diese Seite wurde nicht gefunden';

  @override
  String get errorNotFoundMessage =>
      'Die gesuchte Seite wurde verschoben oder existiert nicht mehr.';

  @override
  String get homeAllServices => 'Alle Leistungen';

  @override
  String get homeSearchServices => 'Leistungen suchen';

  @override
  String get homeNoServices => 'Noch keine Leistungen';

  @override
  String get homeNoMatchingServices => 'Keine passenden Leistungen';

  @override
  String get homeTryAnotherSearch => 'Versuchen Sie einen anderen Suchbegriff.';

  @override
  String get homeEmptyMessage =>
      'Kategorien und Handwerker werden hier angezeigt.';

  @override
  String get homeGoodMorning => 'Guten Morgen';

  @override
  String get homeGoodAfternoon => 'Guten Tag';

  @override
  String get homeGoodEvening => 'Guten Abend';

  @override
  String get homeWelcome => 'Willkommen';

  @override
  String homeHiName(String name) {
    return 'Hallo $name';
  }

  @override
  String get homeNotifications => 'Benachrichtigungen';

  @override
  String get homeServiceCategories => 'Leistungskategorien';

  @override
  String get homeSeeAll => 'Alle anzeigen';

  @override
  String get homeRecommendedArtisans => 'Empfohlene Handwerker';

  @override
  String get homeViewAll => 'Alle ansehen';

  @override
  String get homeInquireQuote => 'Angebot anfragen';

  @override
  String get homeService247 => 'SERVICE RUND UM DIE UHR';

  @override
  String get homeUrgentHelp => 'Brauchen Sie dringend Hilfe?';

  @override
  String get homeSosMessage =>
      'Senden Sie einen SOS-Einsatz und Handwerker in der Nähe melden sich.';

  @override
  String get homeRequestDispatch => 'Einsatz anfordern';

  @override
  String homeRatesFrom(String rate) {
    return 'Ab $rate';
  }

  @override
  String get mainNavHome => 'Start';

  @override
  String get mainNavManage => 'Verwalten';

  @override
  String get mainNavPlanner => 'Planer';

  @override
  String get mainNavAgenda => 'Kalender';

  @override
  String get mainNavActivity => 'Aktivität';

  @override
  String get mainNavChat => 'Chat';

  @override
  String get mainNavProfile => 'Profil';

  @override
  String get manageTitle => 'Verwalten';

  @override
  String get manageHoursTitle => 'Arbeitszeiten';

  @override
  String get manageHoursSubtitle => 'Wann Kunden Sie buchen können';

  @override
  String get manageOpens => 'Beginn';

  @override
  String get manageCloses => 'Ende';

  @override
  String get manageSaveHours => 'Zeiten speichern';

  @override
  String get manageZoneTitle => 'Einsatzgebiet';

  @override
  String get manageZoneSubtitle => 'Wie weit Sie für Aufträge fahren';

  @override
  String manageDistanceKm(int km) {
    return '$km km';
  }

  @override
  String get manageSaveZone => 'Gebiet speichern';

  @override
  String get manageRouteTitle => 'Aufträge auf der Route';

  @override
  String get manageRouteSubtitle =>
      'Erhalten Sie Angebote für Aufträge auf Ihrer Route';

  @override
  String get manageRouteEnable => 'Aufträge auf der Route aktivieren';

  @override
  String get manageCategoriesTitle => 'Kategorien';

  @override
  String get manageCategoriesSubtitle => 'Gewerke, in denen Sie arbeiten';

  @override
  String get manageNoCategories => 'Keine Kategorien verfügbar.';

  @override
  String get manageSaveCategories => 'Kategorien speichern';

  @override
  String get manageServicesTitle => 'Leistungen';

  @override
  String get manageServicesSubtitle => 'Ihre Leistungen mit Preisen';

  @override
  String get manageNoServices =>
      'Noch keine Leistungen. Fügen Sie Ihre erste Leistung hinzu.';

  @override
  String get manageAddService => 'Leistung hinzufügen';

  @override
  String get manageEditService => 'Leistung bearbeiten';

  @override
  String get manageLevelRegular => 'Standard';

  @override
  String get manageLevelEmergency => 'Notfall';

  @override
  String get manageEdit => 'Bearbeiten';

  @override
  String get manageDelete => 'Löschen';

  @override
  String get manageDeleteServiceTitle => 'Leistung löschen';

  @override
  String manageDeleteServiceMessage(String name) {
    return '„$name“ aus Ihren Leistungen entfernen?';
  }

  @override
  String get manageVerificationTitle => 'Verifizierung';

  @override
  String get manageVerificationSubtitle => 'USt. und ZDU-Eintragung';

  @override
  String get manageVatLabel => 'USt-IdNr. des Unternehmens';

  @override
  String get manageSaveVat => 'USt-IdNr. speichern';

  @override
  String get manageCbeDocument => 'ZDU-Dokument';

  @override
  String get manageNoDocument => 'Kein Dokument hochgeladen';

  @override
  String get manageUploadNew => 'Neu hochladen';

  @override
  String get manageStatusVerified => 'Verifiziert';

  @override
  String get manageStatusBlocked => 'Gesperrt';

  @override
  String get manageStatusRejected => 'Abgelehnt';

  @override
  String get manageStatusPending => 'Ausstehend';

  @override
  String get manageHoursInvalid => 'Das Ende muss nach dem Beginn liegen.';

  @override
  String get manageHoursSaved => 'Arbeitszeiten gespeichert';

  @override
  String get manageZoneSaved => 'Einsatzgebiet gespeichert';

  @override
  String get manageRouteSaved => 'Einstellung gespeichert';

  @override
  String get manageSelectCategory => 'Wählen Sie mindestens eine Kategorie.';

  @override
  String get manageCategoriesSaved => 'Kategorien gespeichert';

  @override
  String get manageServiceAdded => 'Leistung hinzugefügt';

  @override
  String get manageServiceUpdated => 'Leistung aktualisiert';

  @override
  String get manageServiceRemoved => 'Leistung entfernt';

  @override
  String get manageVatRequired =>
      'Die USt-IdNr. des Unternehmens ist erforderlich.';

  @override
  String get manageVatSaved => 'USt-IdNr. gespeichert';

  @override
  String get manageFilePickerError =>
      'Die Dateiauswahl konnte nicht geöffnet werden.';

  @override
  String get manageCbeUploaded => 'ZDU-Dokument hochgeladen';

  @override
  String get manageFileReadError =>
      'Die ausgewählte Datei konnte nicht gelesen werden.';

  @override
  String get manageServiceName => 'Name der Leistung';

  @override
  String get manageServiceNameHint => 'z. B. Heizkesselwartung';

  @override
  String get managePriceLabel => 'Preis (€)';

  @override
  String get managePrice => 'Preis';

  @override
  String get manageLevel => 'Stufe';

  @override
  String get manageSaveChanges => 'Änderungen speichern';

  @override
  String get modelsRoleCustomer => 'Kunde';

  @override
  String get modelsRoleTechnician => 'Techniker';

  @override
  String get modelsRoleEmployee => 'Mitarbeiter';

  @override
  String get modelsRoleCompanyAdmin => 'Firmenadministrator';

  @override
  String get modelsRoleAdmin => 'Administrator';

  @override
  String get modelsJobAwaitingPayment => 'Zahlung ausstehend';

  @override
  String get modelsJobEscrowFunded => 'Treuhand eingezahlt';

  @override
  String get modelsJobAssigned => 'Zugewiesen';

  @override
  String get modelsJobInProgress => 'In Bearbeitung';

  @override
  String get modelsJobEvidenceSubmitted => 'Nachweis eingereicht';

  @override
  String get modelsJobCompleted => 'Abgeschlossen';

  @override
  String get modelsJobPaidOut => 'Ausgezahlt';

  @override
  String get modelsJobDisputed => 'Strittig';

  @override
  String get modelsJobRefunded => 'Erstattet';

  @override
  String get modelsJobCancelled => 'Storniert';

  @override
  String get modelsQuotationAwaitingDecision => 'Entscheidung ausstehend';

  @override
  String get modelsQuotationAccepted => 'Angenommen';

  @override
  String get modelsQuotationDeclined => 'Abgelehnt';

  @override
  String get modelsQuotationWithdrawn => 'Zurückgezogen';

  @override
  String get modelsAppealUnderReview => 'In Prüfung';

  @override
  String get modelsAppealReviewRemoved => 'Bewertung entfernt';

  @override
  String get modelsAppealDismissed => 'Abgewiesen';

  @override
  String get modelsAssetDispatch => 'Einsatz';

  @override
  String get modelsAssetAnnualRecurring => 'Jährlich wiederkehrend';

  @override
  String get modelsPeriodMonth => 'Monat';

  @override
  String modelsPeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate',
      one: '$count Monat',
    );
    return '$_temp0';
  }

  @override
  String get modelsArtisanCompany => 'Unternehmen';

  @override
  String get notificationsTitle => 'Benachrichtigungen';

  @override
  String get notificationsMarkAllRead => 'Alle als gelesen markieren';

  @override
  String get notificationsEmptyTitle => 'Keine Benachrichtigungen';

  @override
  String get notificationsEmptyMessage =>
      'Neuigkeiten zu Ihren Aufträgen und Nachrichten werden hier angezeigt.';

  @override
  String get notificationsDelete => 'Löschen';

  @override
  String get opportunitiesHello => 'Hallo';

  @override
  String opportunitiesHelloName(String name) {
    return 'Hallo, $name';
  }

  @override
  String get opportunitiesSubtitle => 'Chancen auf meiner Route';

  @override
  String get opportunitiesNotifications => 'Benachrichtigungen';

  @override
  String get opportunitiesFilterAll => 'Alle';

  @override
  String get opportunitiesAnnualRecurring => 'Jährlich wiederkehrend';

  @override
  String get opportunitiesDispatch => 'Einsatz';

  @override
  String get opportunitiesEmptyTitle => 'Derzeit keine Chancen';

  @override
  String get opportunitiesEmptyMessage =>
      'Neue Anfragen in der Nähe Ihrer Route erscheinen hier.';

  @override
  String get opportunitiesUrgencyLow => 'Niedrig';

  @override
  String get opportunitiesUrgencyMedium => 'Mittel';

  @override
  String get opportunitiesUrgencyHigh => 'Hoch';

  @override
  String get plannerTitle => 'Planer';

  @override
  String get plannerAddAsset => 'Anlage hinzufügen';

  @override
  String get plannerEditAsset => 'Anlage bearbeiten';

  @override
  String get plannerEmptyTitle => 'Noch keine Anlagen';

  @override
  String get plannerEmptyMessage =>
      'Fügen Sie Ihren Heizkessel, Ihr Dach oder andere Anlagen hinzu, um Inspektionen zu planen und Angebote zu erhalten.';

  @override
  String get plannerUncategorised => 'Ohne Kategorie';

  @override
  String get plannerUrgency => 'Dringlichkeit';

  @override
  String get plannerUrgencyHigh => 'Hoch';

  @override
  String get plannerUrgencyMedium => 'Mittel';

  @override
  String get plannerUrgencyLow => 'Niedrig';

  @override
  String get plannerUrgencyHighTag => 'Hohe Dringlichkeit';

  @override
  String get plannerUrgencyMediumTag => 'Mittlere Dringlichkeit';

  @override
  String get plannerUrgencyLowTag => 'Niedrige Dringlichkeit';

  @override
  String get plannerKindAnnualRecurring => 'Jährlich wiederkehrend';

  @override
  String get plannerKindAnnual => 'Jährlich';

  @override
  String get plannerKindDispatch => 'Einsatz';

  @override
  String plannerOffersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Angebote',
      one: '1 Angebot',
    );
    return '$_temp0';
  }

  @override
  String get plannerAssetName => 'Name der Anlage';

  @override
  String get plannerAssetNameRequired => 'Name der Anlage ist erforderlich';

  @override
  String get plannerAssetNameHint => 'z. B. Gasheizung, Dach, Wärmepumpe';

  @override
  String get plannerType => 'Typ';

  @override
  String get plannerAnnualHelp =>
      'Jährliche Inspektion: Wir erinnern Sie und die Anbieter vor dem Termin.';

  @override
  String get plannerDispatchHelp =>
      'Einmalige Anfrage: Anbieter in Ihrer Nähe werden jetzt benachrichtigt.';

  @override
  String get plannerMonth => 'Monat';

  @override
  String get plannerDay => 'Tag';

  @override
  String get plannerChooseMonth => 'Wählen Sie einen Monat';

  @override
  String get plannerChooseDay => 'Wählen Sie einen Tag';

  @override
  String get plannerCategory => 'Kategorie';

  @override
  String get plannerChooseCategory => 'Wählen Sie eine Kategorie';

  @override
  String get plannerCategoriesError =>
      'Kategorien konnten nicht geladen werden.';

  @override
  String get plannerRetry => 'Erneut versuchen';

  @override
  String get plannerDescription => 'Beschreibung';

  @override
  String get plannerDescriptionHint =>
      'Marke, Modell, Alter, was zu tun ist...';

  @override
  String get plannerAddress => 'Adresse';

  @override
  String get plannerAddressHint => 'Straße, Hausnummer, PLZ, Ort';

  @override
  String get plannerPhotos => 'Fotos';

  @override
  String get plannerAddPhoto => 'Hinzufügen';

  @override
  String get plannerSaveChanges => 'Änderungen speichern';

  @override
  String plannerMaxPhotos(int max) {
    return 'Sie können bis zu $max Fotos hinzufügen.';
  }

  @override
  String get plannerAssetUpdated => 'Anlage aktualisiert.';

  @override
  String get plannerAssetAdded =>
      'Anlage hinzugefügt. Anbieter in Ihrer Nähe können jetzt Angebote senden.';

  @override
  String get plannerPaymentConfirming =>
      'Zahlung erhalten. Stripe bestätigt sie; Ihr Auftrag wird gleich aktualisiert.';

  @override
  String get plannerPaidMessage =>
      'Angebot angenommen und bezahlt. Das Geld wird treuhänderisch verwahrt, bis Sie die Arbeit bestätigen.';

  @override
  String get plannerPaidTitle => 'Bezahlt';

  @override
  String get plannerPaymentCancelled =>
      'Angebot angenommen. Die Zahlung wurde abgebrochen; Sie können später unter Aktivität bezahlen.';

  @override
  String get plannerPaymentFailedMessage =>
      'Zahlung fehlgeschlagen. Sie können es unter Aktivität erneut versuchen.';

  @override
  String get plannerPaymentFailedTitle => 'Zahlung fehlgeschlagen';

  @override
  String get plannerNoConversation =>
      'Mit diesem Angebot ist kein Chat verknüpft.';

  @override
  String get plannerDeleteTitle => 'Anlage löschen?';

  @override
  String plannerDeleteMessage(String name) {
    return '„$name“ und die offenen Anfragen werden entfernt.';
  }

  @override
  String get plannerDelete => 'Löschen';

  @override
  String get plannerAssetDeleted => 'Anlage gelöscht.';

  @override
  String get plannerEdit => 'Bearbeiten';

  @override
  String get plannerTargetDate => 'Zieldatum';

  @override
  String get plannerEveryYearOn => 'Jedes Jahr am';

  @override
  String get plannerStatus => 'Status';

  @override
  String get plannerStatusOpen => 'Offen';

  @override
  String get plannerStatusInProgress => 'In Bearbeitung';

  @override
  String get plannerStatusClosed => 'Geschlossen';

  @override
  String get plannerOffers => 'Angebote';

  @override
  String get plannerNoOffers =>
      'Noch keine Angebote. Anbieter in Ihrer Nähe senden Ihnen bald ein Angebot.';

  @override
  String plannerLabour(String hours, String rate) {
    return 'Arbeitszeit ($hours Std. × $rate)';
  }

  @override
  String get plannerParts => 'Teile';

  @override
  String get plannerMaterials => 'Material';

  @override
  String get plannerSubtotal => 'Zwischensumme';

  @override
  String plannerVat(String rate) {
    return 'MwSt. $rate %';
  }

  @override
  String get plannerChat => 'Chat';

  @override
  String get plannerAcceptPay => 'Annehmen & bezahlen';

  @override
  String get plannerQuoteAwaiting => 'Entscheidung ausstehend';

  @override
  String get plannerQuoteAccepted => 'Angenommen';

  @override
  String get plannerQuoteDeclined => 'Abgelehnt';

  @override
  String get plannerQuoteWithdrawn => 'Zurückgezogen';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileMenuEditProfile => 'Profil bearbeiten';

  @override
  String get profileMenuPassword => 'Passwort';

  @override
  String get profileMenuMyRating => 'Meine Bewertung';

  @override
  String get profileMenuSubscription => 'Abonnement';

  @override
  String get profileMenuPayoutHistory => 'Auszahlungsverlauf';

  @override
  String get profileMenuRegionalSubsidy => 'Regionale Förderung';

  @override
  String get profileMenuPrivacy => 'Datenschutz & Richtlinien';

  @override
  String get profileMenuSupport => 'Support kontaktieren';

  @override
  String get profileSupportEmailSubject => 'Belwork-Support';

  @override
  String get profileMenuDeleteAccount => 'Konto löschen';

  @override
  String get profileLogOut => 'Abmelden';

  @override
  String get profileLogOutConfirm => 'Möchten Sie sich wirklich abmelden?';

  @override
  String get profileDeleteDialogTitle => 'Konto löschen?';

  @override
  String get profileDeleteDialogMessage =>
      'Dies kann nicht rückgängig gemacht werden. Ihr Konto und Ihre persönlichen Daten werden dauerhaft gelöscht.';

  @override
  String get profileDeleteConfirmButton => 'Löschen';

  @override
  String get profileDeleteSuccess => 'Ihr Konto wurde gelöscht';

  @override
  String get profileDeleteBeforeContinue => 'Bevor Sie fortfahren';

  @override
  String get profileDeleteWarningProfile =>
      'Ihr Profil, Ihre Fotos und persönlichen Angaben werden dauerhaft gelöscht.';

  @override
  String get profileDeleteWarningHistory =>
      'Ihr Auftragsverlauf, Ihre Angebote und Nachrichten sind nicht mehr zugänglich.';

  @override
  String get profileDeleteWarningSubscription =>
      'Ein aktives Abonnement wird gekündigt.';

  @override
  String get profileDeleteWarningPending =>
      'Ausstehende Auszahlungen oder offene Aufträge können das Löschen verhindern, bis sie abgeschlossen sind.';

  @override
  String get profileDeleteWarningUndone =>
      'Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String profileDeleteTypeToConfirm(String word) {
    return 'Geben Sie $word zur Bestätigung ein';
  }

  @override
  String get profileDeleteMyAccount => 'Mein Konto löschen';

  @override
  String get profilePayoutSetupFailed =>
      'Die Einrichtung der Auszahlungen konnte nicht gestartet werden. Bitte versuchen Sie es erneut.';

  @override
  String get profileWithdrawTitle => 'Einnahmen auszahlen';

  @override
  String profileWithdrawMessage(String amount) {
    return '$amount auf Ihr Auszahlungskonto überweisen?';
  }

  @override
  String get profileWithdrawConfirm => 'Auszahlen';

  @override
  String get profileWithdrawSuccess => 'Auszahlung angefordert';

  @override
  String profileWithdrawAmount(String amount) {
    return '$amount auszahlen';
  }

  @override
  String get profilePayouts => 'Auszahlungen';

  @override
  String get profilePayoutsEmptyTitle => 'Noch keine Auszahlungen';

  @override
  String get profilePayoutsEmptyMessage =>
      'Ihre Auszahlungen werden hier aufgelistet.';

  @override
  String get profileNetEarning => 'Nettoeinnahmen';

  @override
  String get profilePending => 'Ausstehend';

  @override
  String profilePaidJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bezahlte Aufträge',
      one: '$count bezahlter Auftrag',
    );
    return '$_temp0';
  }

  @override
  String profilePendingJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ausstehende Aufträge',
      one: '$count ausstehender Auftrag',
    );
    return '$_temp0';
  }

  @override
  String get profilePayoutFinishSetup =>
      'Schließen Sie die Einrichtung Ihres Auszahlungskontos ab, um Ihre Einnahmen zu erhalten.';

  @override
  String get profilePayoutStartSetup =>
      'Richten Sie ein Auszahlungskonto ein, um Ihre Einnahmen zu erhalten.';

  @override
  String get profileSetUpPayouts => 'Auszahlungen einrichten';

  @override
  String get profileMethodStandard => 'Standard';

  @override
  String get profileMethodInstant => 'Sofort';

  @override
  String get profileStatusActive => 'Aktiv';

  @override
  String get profileStatusTrialing => 'Testphase';

  @override
  String get profileStatusPastDue => 'Überfällig';

  @override
  String get profileStatusCanceled => 'Storniert';

  @override
  String get profileStatusIncomplete => 'Unvollständig';

  @override
  String get profileStatusUnpaid => 'Unbezahlt';

  @override
  String get profileStatusPaid => 'Bezahlt';

  @override
  String get profileStatusInTransit => 'Unterwegs';

  @override
  String get profileStatusFailed => 'Fehlgeschlagen';

  @override
  String get profileStatusProcessing => 'In Bearbeitung';

  @override
  String get profileStatusCompleted => 'Abgeschlossen';

  @override
  String get profileStatusSucceeded => 'Erfolgreich';

  @override
  String profileMaxChars(int max) {
    return 'Verwenden Sie höchstens $max Zeichen';
  }

  @override
  String get profilePhotoUpdated => 'Profilfoto aktualisiert';

  @override
  String get profilePhotoUploadFailed =>
      'Das Foto konnte nicht hochgeladen werden. Bitte versuchen Sie es erneut.';

  @override
  String get profileUpdated => 'Profil aktualisiert';

  @override
  String get profileTakePhoto => 'Foto aufnehmen';

  @override
  String get profileChooseFromGallery => 'Aus Galerie wählen';

  @override
  String get profileFullName => 'Vollständiger Name';

  @override
  String get profileFullNameHint => 'Ihr vollständiger Name';

  @override
  String get profilePhone => 'Telefon';

  @override
  String get profileAddress => 'Adresse';

  @override
  String get profileAddressHint => 'Straße, Hausnummer, Ort';

  @override
  String get profileBio => 'Über mich';

  @override
  String get profileBioHint => 'Erzählen Sie etwas über sich';

  @override
  String get profileSaveChanges => 'Änderungen speichern';

  @override
  String get profileChooseReason => 'Wählen Sie einen Grund';

  @override
  String get profileAppealSubmitted => 'Ihr Einspruch wurde eingereicht';

  @override
  String get profileAppealReview => 'Bewertung anfechten';

  @override
  String get profileAppealSheetSubtitle =>
      'Sagen Sie uns, warum unser Team diese Bewertung prüfen sollte.';

  @override
  String get profileReason => 'Grund';

  @override
  String get profileDescriptionOptional => 'Beschreibung (optional)';

  @override
  String get profileDescriptionHint =>
      'Fügen Sie Details für den Moderator hinzu';

  @override
  String get profileSubmitAppeal => 'Einspruch einreichen';

  @override
  String get profileAppeals => 'Einsprüche';

  @override
  String get profileAppealAction => 'Anfechten';

  @override
  String profileAppealStatusChip(String status) {
    return 'Einspruch: $status';
  }

  @override
  String profileReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bewertungen',
      one: '$count Bewertung',
    );
    return '$_temp0';
  }

  @override
  String get profileReviewsEmptyTitle => 'Noch keine Bewertungen';

  @override
  String get profileReviewsEmptyMessage =>
      'Bewertungen abgeschlossener Aufträge erscheinen hier.';

  @override
  String get profileAppealStatusOpen => 'In Prüfung';

  @override
  String get profileAppealStatusRemoved => 'Bewertung entfernt';

  @override
  String get profileAppealStatusDismissed => 'Abgelehnt';

  @override
  String get profileReasonFalseReview => 'Falsche Bewertung';

  @override
  String get profileReasonAbuse => 'Missbrauch';

  @override
  String get profileReasonOffTopic => 'Themenfremd';

  @override
  String get profileReasonMisleading => 'Irreführend';

  @override
  String get profileReasonPolicyViolation => 'Verstoß gegen Richtlinien';

  @override
  String get profileReasonSpam => 'Spam';

  @override
  String get profileReasonMistake => 'Irrtum';

  @override
  String get profileReasonOther => 'Sonstiges';

  @override
  String get profileAppealStatusTitle => 'Einspruchsstatus';

  @override
  String get profileAppealsEmptyTitle => 'Keine Einsprüche';

  @override
  String get profileAppealsEmptyMessage =>
      'Ihre Einsprüche gegen Bewertungen erscheinen hier.';

  @override
  String get profileReviewLabel => 'Bewertung';

  @override
  String profileReviewWithCode(String code) {
    return 'Bewertung $code';
  }

  @override
  String get profileCurrentPasswordRequired =>
      'Aktuelles Passwort ist erforderlich';

  @override
  String get profilePasswordSameAsCurrent =>
      'Wählen Sie ein anderes Passwort als das aktuelle';

  @override
  String get profilePasswordChanged => 'Ihr Passwort wurde geändert';

  @override
  String get profileTempPasswordNotice =>
      'Sie haben sich mit einem temporären Passwort angemeldet. Bitte wählen Sie ein neues Passwort, um fortzufahren. Geben Sie das temporäre Passwort als aktuelles Passwort ein.';

  @override
  String get profileCurrentPassword => 'Aktuelles Passwort';

  @override
  String get profileCurrentPasswordHint =>
      'Geben Sie Ihr aktuelles Passwort ein';

  @override
  String get profileNewPassword => 'Neues Passwort';

  @override
  String get profileNewPasswordHint => 'Mindestens 8 Zeichen';

  @override
  String get profileConfirmNewPassword => 'Neues Passwort bestätigen';

  @override
  String get profileConfirmNewPasswordHint => 'Neues Passwort wiederholen';

  @override
  String get profileUpdatePassword => 'Passwort aktualisieren';

  @override
  String get profileNoPolicy => 'Noch keine Richtlinie veröffentlicht';

  @override
  String get profilePrivacyPolicy => 'Datenschutzerklärung';

  @override
  String profileLastUpdated(String date) {
    return 'Zuletzt aktualisiert am $date';
  }

  @override
  String get profileRegionAll => 'Alle';

  @override
  String get profileRegionBrussels => 'Brüssel';

  @override
  String get profileRegionFlanders => 'Flandern';

  @override
  String get profileRegionWallonia => 'Wallonien';

  @override
  String get profileSubsidiesEmptyTitle => 'Keine Förderungen gefunden';

  @override
  String get profileSubsidiesEmptyMessage =>
      'Versuchen Sie eine andere Region.';

  @override
  String profileUpTo(String amount) {
    return 'Bis zu $amount';
  }

  @override
  String get profileLearnMore => 'Mehr erfahren';

  @override
  String profileSubscribedTo(String name) {
    return 'Sie haben jetzt $name abonniert';
  }

  @override
  String get profilePaymentCancelled => 'Zahlung abgebrochen';

  @override
  String get profilePaymentFailed =>
      'Zahlung fehlgeschlagen. Bitte versuchen Sie es erneut.';

  @override
  String get profileCancelSubscription => 'Abonnement kündigen';

  @override
  String get profileCancelSubscriptionMessage =>
      'Ihr Tarif bleibt bis zum Ende des aktuellen Zeitraums aktiv und wird danach nicht verlängert.';

  @override
  String get profileKeepPlan => 'Tarif behalten';

  @override
  String get profileSubscriptionEnding =>
      'Ihr Abonnement endet zum Ende des Zeitraums';

  @override
  String get profileSubscriptionsUnavailable =>
      'Abonnements sind derzeit nicht verfügbar. Alle Funktionen sind kostenlos nutzbar.';

  @override
  String get profilePlans => 'Tarife';

  @override
  String get profileNoPlans => 'Keine Tarife verfügbar.';

  @override
  String get profileCurrentPlan => 'Aktueller Tarif';

  @override
  String get profilePlanPremium => 'Premium';

  @override
  String get profilePlanFree => 'Kostenlos';

  @override
  String profileEndsOn(String date) {
    return 'Endet am $date (keine Verlängerung)';
  }

  @override
  String profileRenewsOn(String date) {
    return 'Verlängert sich am $date';
  }

  @override
  String profileUpToAssets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bis zu $count Anlagen',
      one: 'Bis zu $count Anlage',
    );
    return '$_temp0';
  }

  @override
  String profileMessagesPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nachrichten pro Tag',
      one: '$count Nachricht pro Tag',
    );
    return '$_temp0';
  }

  @override
  String get profileStatusCurrent => 'Aktuell';

  @override
  String get profileSubscribe => 'Abonnieren';

  @override
  String get profilePeriodMonth => 'Monat';

  @override
  String profilePeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate',
      one: '$count Monat',
    );
    return '$_temp0';
  }

  @override
  String get splashTagline => 'Können verbinden, Vertrauen schaffen';
}
