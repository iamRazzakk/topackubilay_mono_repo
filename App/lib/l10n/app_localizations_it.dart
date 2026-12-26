// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get activityTitle => 'Attività';

  @override
  String get activityFilterAll => 'Tutti';

  @override
  String get activityFilterAwaitingPayment => 'In attesa di pagamento';

  @override
  String get activityFilterInProgress => 'In corso';

  @override
  String get activityFilterCompleted => 'Completati';

  @override
  String get activityEmptyTitle => 'Nessun lavoro per ora';

  @override
  String get activityEmptyMessage =>
      'Accetti il preventivo di un professionista e i suoi lavori appariranno qui.';

  @override
  String get activityProvider => 'Professionista';

  @override
  String get activityPayNow => 'Paga ora';

  @override
  String get activityPaymentProcessingMessage =>
      'Pagamento ricevuto. Stripe lo sta confermando; il lavoro si aggiornerà a breve.';

  @override
  String get activityPaymentProcessingTitle => 'In elaborazione';

  @override
  String get activityPaymentPaidMessage =>
      'Pagamento ricevuto. Il denaro è custodito in sicurezza nel deposito a garanzia.';

  @override
  String get activityPaymentPaidTitle => 'Pagato';

  @override
  String get activityPaymentCancelled =>
      'Pagamento annullato. Può pagare più tardi da Attività.';

  @override
  String get activityPaymentFailedMessage => 'Pagamento non riuscito. Riprovi.';

  @override
  String get activityPaymentFailedTitle => 'Pagamento non riuscito';

  @override
  String get activityJobNotFound => 'Impossibile trovare questo lavoro.';

  @override
  String get activityValidateDialogTitle =>
      'Convalidare e sbloccare il pagamento?';

  @override
  String get activityValidateDialogMessage =>
      'Il denaro nel deposito a garanzia sarà versato al professionista. Questa azione è irreversibile.';

  @override
  String get activityReleasePayment => 'Sblocca pagamento';

  @override
  String get activityWorkValidated =>
      'Lavoro convalidato. Il pagamento è stato versato al professionista.';

  @override
  String get activityRevisionDialogTitle => 'Richiedi una revisione';

  @override
  String get activityRevisionDialogHint => 'Spieghi cosa resta da fare';

  @override
  String get activitySend => 'Invia';

  @override
  String get activityRevisionRequested =>
      'Revisione richiesta. Il professionista è stato avvisato.';

  @override
  String get activityDisputeDialogTitle => 'Apri una contestazione';

  @override
  String get activityDisputeDialogHint =>
      'Descriva il problema (almeno 3 caratteri)';

  @override
  String get activityOpenDispute => 'Apri contestazione';

  @override
  String get activityDisputeTooShort =>
      'Descriva il problema con almeno 3 caratteri.';

  @override
  String get activityDisputeOpened =>
      'Contestazione aperta. Il nostro team la esaminerà e la contatterà.';

  @override
  String get activityCancelDialogTitle => 'Annullare questo lavoro?';

  @override
  String get activityCancelDialogMessage =>
      'Il lavoro sarà annullato e il professionista avvisato. Questa azione è irreversibile.';

  @override
  String get activityCancelJob => 'Annulla lavoro';

  @override
  String get activityKeep => 'Mantieni';

  @override
  String get activityJobCancelled => 'Il lavoro è stato annullato.';

  @override
  String get activityInvoiceOpenFailed => 'Impossibile aprire la fattura.';

  @override
  String get activityReviewThanks => 'Grazie per la recensione!';

  @override
  String get activityTaskEvidenceTitle => 'Prove del lavoro';

  @override
  String get activityEvidence => 'Prove';

  @override
  String get activityNoEvidence => 'Non sono ancora state inviate prove.';

  @override
  String get activityWorkSummary => 'Riepilogo del lavoro';

  @override
  String get activityNoSummary => 'Nessun riepilogo fornito.';

  @override
  String get activityNote => 'Nota';

  @override
  String activitySubmittedAt(String date) {
    return 'Inviato il $date';
  }

  @override
  String get activityRevisionHistory => 'Cronologia delle revisioni';

  @override
  String get activityValidateButton => 'Convalida e sblocca il pagamento';

  @override
  String get activityRequestRevision => 'Richiedi revisione';

  @override
  String get activityWorkDetailsTitle => 'Dettagli del lavoro';

  @override
  String get activityAmount => 'Importo';

  @override
  String get activitySubtotal => 'Subtotale';

  @override
  String get activityVat => 'IVA';

  @override
  String get activityTotal => 'Totale';

  @override
  String get activityEscrowTracker => 'Stato del deposito a garanzia';

  @override
  String activityPayAmount(String amount) {
    return 'Paga $amount';
  }

  @override
  String get activityReviewEvidence => 'Esamina le prove';

  @override
  String get activityLeaveReview => 'Lascia una recensione';

  @override
  String get activityDownloadInvoice => 'Scarica fattura';

  @override
  String get activityOpenChat => 'Apri chat';

  @override
  String get activityCategory => 'Categoria';

  @override
  String get activityAddress => 'Indirizzo';

  @override
  String get activityScheduled => 'Programmato';

  @override
  String get activityCreated => 'Creato';

  @override
  String get activityCompletedOn => 'Completato';

  @override
  String activityStepOf(int step, int total, String label) {
    return 'Passaggio $step di $total · $label';
  }

  @override
  String get activityStatusAwaitingPayment => 'In attesa di pagamento';

  @override
  String get activityStatusEscrowFunded => 'Deposito versato';

  @override
  String get activityStatusAssigned => 'Assegnato';

  @override
  String get activityStatusInProgress => 'In corso';

  @override
  String get activityStatusEvidenceSubmitted => 'Prove inviate';

  @override
  String get activityStatusCompleted => 'Completato';

  @override
  String get activityStatusPaidOut => 'Liquidato';

  @override
  String get activityStatusDisputed => 'Contestato';

  @override
  String get activityStatusRefunded => 'Rimborsato';

  @override
  String get activityStatusCancelled => 'Annullato';

  @override
  String get activityRateTitle => 'Valuti il lavoro';

  @override
  String get activityChooseRating => 'Scelga una valutazione';

  @override
  String get activityReviewHint =>
      'Racconti la sua esperienza agli altri (facoltativo)';

  @override
  String get activitySubmit => 'Invia';

  @override
  String get agendaTitlePlanner => 'Agenda';

  @override
  String get agendaTitleAssigned => 'Interventi assegnati';

  @override
  String get agendaSegmentUpcoming => 'In arrivo';

  @override
  String get agendaSegmentInProgress => 'In corso';

  @override
  String get agendaSegmentReview => 'In verifica';

  @override
  String get agendaSegmentDone => 'Completati';

  @override
  String get agendaEmptyUpcoming => 'Nessun lavoro in arrivo';

  @override
  String get agendaEmptyInProgress => 'Nessun lavoro in corso';

  @override
  String get agendaEmptyReview => 'Nessun lavoro in verifica';

  @override
  String get agendaEmptyDone => 'Nessun lavoro completato';

  @override
  String get agendaEmptyMessage =>
      'I lavori appariranno qui quando raggiungeranno questa fase.';

  @override
  String get agendaStartJob => 'Avvia lavoro';

  @override
  String agendaStartJobMessage(String title) {
    return 'Avviare \"$title\" ora? Il cliente riceverà una notifica dell’inizio dei lavori.';
  }

  @override
  String get agendaStart => 'Avvia';

  @override
  String get agendaJobStarted => 'Lavoro avviato';

  @override
  String get agendaMap => 'Mappa';

  @override
  String get agendaChat => 'Chat';

  @override
  String get agendaSubmitEvidence => 'Invia prove';

  @override
  String get agendaJobNotFound => 'Impossibile trovare questo lavoro.';

  @override
  String agendaMaxPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Può aggiungere fino a $count foto.',
      one: 'Può aggiungere fino a $count foto.',
    );
    return '$_temp0';
  }

  @override
  String get agendaWaitUploads => 'Attenda il caricamento di tutte le foto.';

  @override
  String get agendaUploadsFailed =>
      'Alcune foto non sono state caricate. Le tocchi per riprovare o le rimuova.';

  @override
  String get agendaEvidenceSubmitted =>
      'Prove inviate. Il cliente verificherà il suo lavoro.';

  @override
  String get agendaEvidenceTitle => 'Prove del lavoro';

  @override
  String get agendaEvidenceLocked =>
      'Le prove possono essere inviate solo mentre il lavoro è in corso.';

  @override
  String get agendaRevisionRequests => 'Richieste di revisione';

  @override
  String get agendaSubmittedReport => 'Rapporto inviato';

  @override
  String get agendaSummary => 'Riepilogo';

  @override
  String get agendaNote => 'Nota';

  @override
  String get agendaFormTitle => 'Concludi e invia le prove';

  @override
  String get agendaSummaryHint => 'Cosa è stato fatto?';

  @override
  String get agendaNoteOptional => 'Nota (facoltativa)';

  @override
  String get agendaNoteHint => 'Cosa deve sapere il cliente';

  @override
  String get agendaPhotos => 'Foto';

  @override
  String agendaUploadingProgress(int uploading, int total) {
    return 'Caricamento di $uploading su $total…';
  }

  @override
  String get agendaSaveReport => 'Salva rapporto';

  @override
  String get agendaAddPhoto => 'Aggiungi';

  @override
  String get agendaTakePhoto => 'Scatta una foto';

  @override
  String get agendaChooseGallery => 'Scegli dalla galleria';

  @override
  String get artisanTitle => 'Artigiani';

  @override
  String get artisanFilterAll => 'Tutti';

  @override
  String get artisanFilterTechnicians => 'Tecnici';

  @override
  String get artisanFilterCompanies => 'Aziende';

  @override
  String get artisanEmptyTitle => 'Nessun artigiano trovato';

  @override
  String get artisanEmptyMessage =>
      'Non ci sono ancora tecnici o aziende disponibili qui.';

  @override
  String get artisanChat => 'Chat';

  @override
  String artisanJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lavori',
      one: '1 lavoro',
    );
    return '$_temp0';
  }

  @override
  String artisanCategoryCompany(String category) {
    return '$category · Azienda';
  }

  @override
  String artisanPriceFrom(String price) {
    return 'Da $price';
  }

  @override
  String get artisanCompany => 'Azienda';

  @override
  String get artisanTechnician => 'Tecnico';

  @override
  String get artisanChatRequestQuote => 'Chatta e chiedi un preventivo';

  @override
  String get artisanNoProjects => 'Nessun progetto';

  @override
  String get artisanNoReviews => 'Nessuna recensione';

  @override
  String get artisanHoursAlways => 'Sempre';

  @override
  String get artisanInQueue => 'In coda';

  @override
  String get artisanProjectsDone => 'Progetti completati';

  @override
  String get artisanOpenHours => 'Orari';

  @override
  String get artisanPriceFromLabel => 'Prezzo da';

  @override
  String get artisanDispatchZone => 'Zona di intervento';

  @override
  String get artisanDistance => 'Distanza';

  @override
  String get artisanPhone => 'Telefono';

  @override
  String get artisanEmail => 'Email';

  @override
  String get artisanTabServices => 'Servizi';

  @override
  String get artisanTabOldProjects => 'Progetti precedenti';

  @override
  String get artisanTabReviews => 'Recensioni';

  @override
  String get artisanNoServices => 'Nessun servizio indicato';

  @override
  String get artisanEmergency => 'Urgenza';

  @override
  String get artisanRegular => 'Ordinario';

  @override
  String get artisanFromLower => 'da';

  @override
  String artisanCompletedOn(String date) {
    return 'Completato il $date';
  }

  @override
  String get artisanViewDetails => 'Vedi dettagli';

  @override
  String get artisanProjectDetails => 'Dettagli del progetto';

  @override
  String get artisanProjectNotFound => 'Progetto non trovato';

  @override
  String get artisanProjectUnavailable =>
      'Questo progetto non è più disponibile.';

  @override
  String get artisanStart => 'Inizio';

  @override
  String get artisanEnd => 'Fine';

  @override
  String get artisanCustomerReview => 'Recensione del cliente';

  @override
  String get artisanStatusCompleted => 'Completato';

  @override
  String get artisanStatusPaidOut => 'Pagato';

  @override
  String get artisanProfileUnavailable => 'Questo profilo non è disponibile.';

  @override
  String get artisanClose => 'Chiudi';

  @override
  String get authChooseRoleTitle => 'Scegli il tuo ruolo';

  @override
  String get authChooseRoleSubtitle => 'Come userai Belwork?';

  @override
  String get authRoleCustomer => 'Cliente';

  @override
  String get authRoleCustomerSubtitle => 'Trova artigiani affidabili';

  @override
  String get authRoleTechnician => 'Tecnico';

  @override
  String get authRoleTechnicianSubtitle => 'Lavori vicino a te';

  @override
  String get authForgotPasswordTitle => 'Password dimenticata?';

  @override
  String get authForgotPasswordSubtitle =>
      'Inserisci la tua email e ti invieremo un codice di 6 cifre.';

  @override
  String get authEmail => 'Email';

  @override
  String get authSendCode => 'Invia codice';

  @override
  String get authLoginTitle => 'Bentornato';

  @override
  String get authLoginSubtitle => 'Accedi per continuare';

  @override
  String get authPassword => 'Password';

  @override
  String get authRememberMe => 'Ricordami';

  @override
  String get authSignIn => 'Accedi';

  @override
  String get authNoAccount => 'Non hai un account?';

  @override
  String get authSignUp => 'Registrati';

  @override
  String get authPrivacyPolicies => 'Privacy e condizioni';

  @override
  String get authResetPasswordTitle => 'Reimposta password';

  @override
  String authResetPasswordSubtitle(String email) {
    return 'Inserisci il codice inviato a $email e scegli una nuova password.';
  }

  @override
  String get authVerificationCode => 'Codice di verifica';

  @override
  String get authNewPassword => 'Nuova password';

  @override
  String get authConfirmNewPassword => 'Conferma nuova password';

  @override
  String authResendCodeIn(int seconds) {
    return 'Invia di nuovo il codice tra $seconds s';
  }

  @override
  String get authResendCode => 'Invia di nuovo il codice';

  @override
  String get authApplicationRejected => 'Richiesta respinta';

  @override
  String get authAccountUnderReview => 'Account in fase di verifica';

  @override
  String get authApplicationNotApproved =>
      'La tua richiesta come tecnico non è stata approvata.';

  @override
  String authUnderReviewMessage(String name) {
    return 'Grazie per la registrazione, $name! Il nostro team sta verificando la tua partita IVA e il documento CBE. Potrai usare Belwork appena il tuo account sarà approvato.';
  }

  @override
  String authRejectionReason(String reason) {
    return 'Motivo: $reason';
  }

  @override
  String get authCheckStatus => 'Verifica stato';

  @override
  String get authLogOut => 'Esci';

  @override
  String get authRegisterTitle => 'Crea un account';

  @override
  String get authRegisterTechnicianSubtitle =>
      'Account tecnico — verificato dal nostro team prima dell\'attivazione';

  @override
  String get authRegisterCustomerSubtitle => 'Account cliente';

  @override
  String get authCorporateEmail => 'Email aziendale';

  @override
  String get authFullName => 'Nome completo';

  @override
  String get authFullNameHint => 'Mario Rossi';

  @override
  String get authCorporateVat => 'Partita IVA dell\'azienda';

  @override
  String get authCbeRequirement => 'Requisito di sicurezza CBE';

  @override
  String get authCbeUpload =>
      'Carica il documento CBE (PDF o immagine, max 10 MB)';

  @override
  String get authCbeRequired => 'Il documento CBE è obbligatorio';

  @override
  String get authPasswordHint => 'Almeno 8 caratteri';

  @override
  String get authConfirmPassword => 'Conferma password';

  @override
  String get authConfirmPasswordHint => 'Ripeti la password';

  @override
  String get authCreateAccountButton => 'Crea un account';

  @override
  String get authHaveAccount => 'Hai già un account?';

  @override
  String get authCodeResent =>
      'Un nuovo codice è stato inviato alla tua email.';

  @override
  String get authPasswordUpdated =>
      'Password aggiornata. Accedi con la nuova password.';

  @override
  String get authAccountApproved =>
      'Il tuo account è stato approvato. Benvenuto!';

  @override
  String get authApplicationRejectedInfo =>
      'La tua richiesta è stata respinta.';

  @override
  String get authStillUnderReview =>
      'Il tuo account è ancora in fase di verifica.';

  @override
  String get authFileReadError =>
      'Impossibile leggere questo file. Prova con un altro.';

  @override
  String get authFileTooLarge => 'Il file è troppo grande (max 10 MB).';

  @override
  String authCbeUploadFailed(String error) {
    return 'Account creato, ma non è stato possibile caricare il documento CBE: $error';
  }

  @override
  String get chatMessagesTitle => 'Messaggi';

  @override
  String get chatListEmptyTitle => 'Ancora nessuna conversazione';

  @override
  String get chatListEmptyMessage =>
      'Le chat con clienti e tecnici appariranno qui.';

  @override
  String get chatTyping => 'sta scrivendo…';

  @override
  String get chatConversationFallback => 'Conversazione';

  @override
  String get chatNoMessagesYet => 'Ancora nessun messaggio';

  @override
  String get chatEmptyMessage => 'Saluta per iniziare la conversazione.';

  @override
  String get chatAttachment => 'Allegato';

  @override
  String get chatPhoto => 'Foto';

  @override
  String chatPreviewQuotation(String title) {
    return 'Preventivo: $title';
  }

  @override
  String get chatPhotoLibrary => 'Libreria foto';

  @override
  String get chatTakePhoto => 'Scatta una foto';

  @override
  String get chatAttachPhoto => 'Allega foto';

  @override
  String get chatSendQuotation => 'Invia preventivo';

  @override
  String get chatMessageHint => 'Scrivi un messaggio…';

  @override
  String get chatFileCannotOpen => 'Impossibile aprire questo file.';

  @override
  String get chatPaymentConfirming =>
      'Pagamento ricevuto. Stripe lo sta confermando; il lavoro si aggiornerà a breve.';

  @override
  String get chatPaymentBooked => 'Pagamento ricevuto. Il lavoro è prenotato.';

  @override
  String get chatQuotationAcceptedPayLater =>
      'Preventivo accettato. Puoi completare il pagamento dalla tua attività.';

  @override
  String get chatPaymentFailed =>
      'Pagamento non riuscito. Riprova dalla tua attività.';

  @override
  String get chatDeclineTitle => 'Rifiutare il preventivo?';

  @override
  String chatDeclineMessage(String title) {
    return 'Il tecnico verrà informato che hai rifiutato \"$title\".';
  }

  @override
  String get chatDecline => 'Rifiuta';

  @override
  String get chatQuotationDeclined => 'Preventivo rifiutato.';

  @override
  String get chatWithdrawTitle => 'Ritirare il preventivo?';

  @override
  String chatWithdrawMessage(String title) {
    return 'Il cliente non potrà più accettare \"$title\".';
  }

  @override
  String get chatWithdraw => 'Ritira';

  @override
  String get chatQuotationWithdrawn => 'Preventivo ritirato.';

  @override
  String get chatQuotationSent => 'Preventivo inviato.';

  @override
  String get chatTitleRequired => 'Il titolo è obbligatorio';

  @override
  String get chatHoursRequired => 'Le ore di lavoro sono obbligatorie';

  @override
  String get chatHoursMin => 'Le ore di lavoro devono essere almeno 0,25';

  @override
  String get chatRateRequired => 'La tariffa oraria è obbligatoria';

  @override
  String get chatRateMin => 'La tariffa oraria deve essere almeno 0';

  @override
  String get chatAmountMin => 'L\'importo deve essere almeno 0';

  @override
  String get chatEnterNumber => 'Inserisci un numero';

  @override
  String chatLabourLine(String hours, String rate) {
    return 'Manodopera ($hours h × $rate)';
  }

  @override
  String get chatLabour => 'Manodopera';

  @override
  String get chatParts => 'Ricambi';

  @override
  String get chatMaterial => 'Materiale';

  @override
  String get chatSubtotal => 'Subtotale';

  @override
  String chatVatRate(String rate) {
    return 'IVA $rate%';
  }

  @override
  String get chatVat => 'IVA';

  @override
  String chatPercent(int rate) {
    return '$rate%';
  }

  @override
  String get chatTotal => 'Totale';

  @override
  String get chatAcceptAndPay => 'Accetta e paga';

  @override
  String get chatStatusSent => 'In attesa di decisione';

  @override
  String get chatStatusAccepted => 'Accettato';

  @override
  String get chatStatusDeclined => 'Rifiutato';

  @override
  String get chatStatusWithdrawn => 'Ritirato';

  @override
  String get chatQuoteTitleLabel => 'Titolo';

  @override
  String get chatQuoteTitleHint => 'es. Riparazione caldaia';

  @override
  String get chatQuoteDescriptionLabel => 'Descrizione (facoltativa)';

  @override
  String get chatQuoteDescriptionHint => 'Cosa include il lavoro';

  @override
  String get chatQuoteHoursLabel => 'Ore di lavoro';

  @override
  String get chatQuoteRateLabel => 'Tariffa oraria (€)';

  @override
  String get chatQuotePartsLabel => 'Ricambi (€)';

  @override
  String get chatQuoteMaterialLabel => 'Materiale (€)';

  @override
  String get chatQuoteFinalTotalNote =>
      'Il totale finale viene calcolato da Belwork all\'invio del preventivo.';

  @override
  String get chatCloseImage => 'Chiudi';

  @override
  String get commonContinue => 'Continua';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonSave => 'Salva';

  @override
  String get commonRetry => 'Riprova';

  @override
  String get commonOk => 'OK';

  @override
  String get commonDismiss => 'Chiudi';

  @override
  String get languageTitle => 'Scegli la tua lingua';

  @override
  String get languageSubtitle => 'Puoi cambiarla più tardi nel tuo profilo.';

  @override
  String get languageMenu => 'Lingua';

  @override
  String get languageSaved => 'Lingua aggiornata';

  @override
  String get coreAppTagline => 'Connettiamo competenze, costruiamo fiducia';

  @override
  String get coreGenericError =>
      'Si è verificato un errore. Si prega di riprovare.';

  @override
  String get coreNoInternet =>
      'Nessuna connessione a Internet. Controllare la rete e riprovare.';

  @override
  String get coreSessionExpired =>
      'La sessione è scaduta. Effettuare di nuovo l\'accesso.';

  @override
  String get coreRetry => 'Riprova';

  @override
  String get coreGoHome => 'Vai alla home';

  @override
  String get coreSubmit => 'Invia';

  @override
  String get coreSeeAll => 'Vedi tutti';

  @override
  String get coreConfirm => 'Conferma';

  @override
  String get coreAppealFalseReview => 'Recensione falsa';

  @override
  String get coreAppealAbuse => 'Abuso';

  @override
  String get coreAppealOffTopic => 'Fuori tema';

  @override
  String get coreAppealMisleading => 'Fuorviante';

  @override
  String get coreAppealPolicyViolation => 'Violazione delle regole';

  @override
  String get coreAppealSpam => 'Spam';

  @override
  String get coreAppealMistake => 'Errore';

  @override
  String get coreAppealOther => 'Altro';

  @override
  String get coreNoConnectionTitle => 'Nessuna connessione';

  @override
  String get coreErrorNoInternetTitle => 'Nessuna connessione a Internet';

  @override
  String get coreErrorTitle => 'Si è verificato un errore';

  @override
  String get coreEmptyTitle => 'Ancora niente qui';

  @override
  String get coreFieldRequired => 'Questo campo è obbligatorio';

  @override
  String coreValidationLabelRequired(String label) {
    return '$label: campo obbligatorio';
  }

  @override
  String get coreValidationEmailRequired => 'L\'e-mail è obbligatoria';

  @override
  String get coreValidationEmailInvalid =>
      'Inserire un indirizzo e-mail valido';

  @override
  String get coreValidationPasswordRequired => 'La password è obbligatoria';

  @override
  String coreValidationMinChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usare almeno $count caratteri',
      one: 'Usare almeno $count carattere',
    );
    return '$_temp0';
  }

  @override
  String coreValidationMaxChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usare al massimo $count caratteri',
      one: 'Usare al massimo $count carattere',
    );
    return '$_temp0';
  }

  @override
  String get coreValidationConfirmPassword => 'Confermare la password';

  @override
  String get coreValidationPasswordsMismatch => 'Le password non corrispondono';

  @override
  String get coreValidationFullNameRequired =>
      'Il nome completo è obbligatorio';

  @override
  String get coreValidationFullNameShort => 'Inserire il nome completo';

  @override
  String get coreValidationVatRequired => 'La partita IVA è obbligatoria';

  @override
  String get coreValidationVatInvalid =>
      'Inserire una partita IVA valida, ad es. BE0123456789';

  @override
  String get coreValidationPhoneRequired =>
      'Il numero di telefono è obbligatorio';

  @override
  String get coreValidationPhoneInvalid =>
      'Inserire un numero di telefono valido';

  @override
  String get coreValidationValue => 'Valore';

  @override
  String get coreValidationNumberInvalid => 'Inserire un numero';

  @override
  String coreValidationMin(String label, String min) {
    return '$label: almeno $min';
  }

  @override
  String coreValidationMax(String label, String max) {
    return '$label: al massimo $max';
  }

  @override
  String get coreValidationOtp => 'Inserire il codice a 6 cifre';

  @override
  String get corePaymentsNotConfigured =>
      'I pagamenti non sono ancora configurati. Riprovare più tardi.';

  @override
  String get corePaymentFailed => 'Pagamento non riuscito.';

  @override
  String get corePaymentFailedRetry => 'Pagamento non riuscito. Riprovare.';

  @override
  String get corePaymentNotStarted =>
      'Impossibile avviare il pagamento. Riprovare dal lavoro.';

  @override
  String get corePhotoCameraDenied =>
      'Consentire l\'accesso alla fotocamera nelle impostazioni del telefono per aggiungere foto.';

  @override
  String get corePhotoGalleryDenied =>
      'Consentire l\'accesso alle foto nelle impostazioni del telefono per aggiungere foto.';

  @override
  String get corePhotoCameraFailed => 'Impossibile aprire la fotocamera.';

  @override
  String get corePhotoGalleryFailed => 'Impossibile aprire la galleria.';

  @override
  String get coreLinkPhoneFailed => 'Impossibile aprire l\'app Telefono.';

  @override
  String get coreLinkFailed => 'Impossibile aprire il link.';

  @override
  String coreHourly(String amount) {
    return '$amount/h';
  }

  @override
  String get coreYesterday => 'Ieri';

  @override
  String get coreJustNow => 'Proprio ora';

  @override
  String coreMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min fa',
    );
    return '$_temp0';
  }

  @override
  String coreHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h fa',
    );
    return '$_temp0';
  }

  @override
  String coreDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni fa',
      one: '$count giorno fa',
    );
    return '$_temp0';
  }

  @override
  String get customerProfileTitle => 'Profilo del cliente';

  @override
  String get customerProfileFallbackName => 'Cliente';

  @override
  String get customerProfileReviewsHeading => 'Recensioni su questo cliente';

  @override
  String get customerProfileEmptyTitle => 'Nessuna recensione per ora';

  @override
  String get customerProfileEmptyMessage =>
      'Altri professionisti non hanno ancora valutato questo cliente.';

  @override
  String get customerProfileChatQuote => 'Chatta e invia preventivo';

  @override
  String get customerProfileNoRatings => 'Nessuna valutazione';

  @override
  String get errorNoInternetTitle => 'Nessuna connessione a Internet';

  @override
  String get errorNoInternetMessage =>
      'Nessuna connessione a Internet. Controlla la rete e riprova.';

  @override
  String get errorRetry => 'Riprova';

  @override
  String get errorGoHome => 'Vai alla home';

  @override
  String get errorNoDataTitle => 'Ops!';

  @override
  String get errorNoDataMessage => 'Non ci sono ancora dati qui.';

  @override
  String get errorNotFoundTitle => 'Impossibile trovare questa pagina';

  @override
  String get errorNotFoundMessage =>
      'La pagina che stai cercando è stata spostata o non esiste più.';

  @override
  String get homeAllServices => 'Tutti i servizi';

  @override
  String get homeSearchServices => 'Cerca servizi';

  @override
  String get homeNoServices => 'Ancora nessun servizio';

  @override
  String get homeNoMatchingServices => 'Nessun servizio corrispondente';

  @override
  String get homeTryAnotherSearch => 'Prova con un altro termine di ricerca.';

  @override
  String get homeEmptyMessage => 'Qui appariranno categorie e artigiani.';

  @override
  String get homeGoodMorning => 'Buongiorno';

  @override
  String get homeGoodAfternoon => 'Buon pomeriggio';

  @override
  String get homeGoodEvening => 'Buonasera';

  @override
  String get homeWelcome => 'Benvenuto';

  @override
  String homeHiName(String name) {
    return 'Ciao, $name';
  }

  @override
  String get homeNotifications => 'Notifiche';

  @override
  String get homeServiceCategories => 'Categorie di servizi';

  @override
  String get homeSeeAll => 'Vedi tutto';

  @override
  String get homeRecommendedArtisans => 'Artigiani consigliati';

  @override
  String get homeViewAll => 'Vedi tutti';

  @override
  String get homeInquireQuote => 'Richiedi preventivo';

  @override
  String get homeService247 => 'SERVIZIO 24/7';

  @override
  String get homeUrgentHelp => 'Hai bisogno di aiuto urgente?';

  @override
  String get homeSosMessage =>
      'Invia una richiesta SOS e gli artigiani nelle vicinanze risponderanno.';

  @override
  String get homeRequestDispatch => 'Richiedi intervento';

  @override
  String homeRatesFrom(String rate) {
    return 'Da $rate';
  }

  @override
  String get mainNavHome => 'Home';

  @override
  String get mainNavManage => 'Gestisci';

  @override
  String get mainNavPlanner => 'Planner';

  @override
  String get mainNavAgenda => 'Agenda';

  @override
  String get mainNavActivity => 'Attività';

  @override
  String get mainNavChat => 'Chat';

  @override
  String get mainNavProfile => 'Profilo';

  @override
  String get manageTitle => 'Gestisci';

  @override
  String get manageHoursTitle => 'Orari di lavoro';

  @override
  String get manageHoursSubtitle => 'Quando i clienti possono prenotarla';

  @override
  String get manageOpens => 'Apertura';

  @override
  String get manageCloses => 'Chiusura';

  @override
  String get manageSaveHours => 'Salva orari';

  @override
  String get manageZoneTitle => 'Zona di intervento';

  @override
  String get manageZoneSubtitle => 'Quanto lontano si sposta per i lavori';

  @override
  String manageDistanceKm(int km) {
    return '$km km';
  }

  @override
  String get manageSaveZone => 'Salva zona';

  @override
  String get manageRouteTitle => 'Opportunità lungo il percorso';

  @override
  String get manageRouteSubtitle =>
      'Riceva offerte di lavori lungo il suo percorso';

  @override
  String get manageRouteEnable => 'Attiva opportunità lungo il percorso';

  @override
  String get manageCategoriesTitle => 'Categorie';

  @override
  String get manageCategoriesSubtitle => 'Settori in cui lavora';

  @override
  String get manageNoCategories => 'Nessuna categoria disponibile.';

  @override
  String get manageSaveCategories => 'Salva categorie';

  @override
  String get manageServicesTitle => 'Servizi';

  @override
  String get manageServicesSubtitle => 'Servizi a prezzo che offre';

  @override
  String get manageNoServices =>
      'Nessun servizio ancora. Aggiunga il suo primo servizio.';

  @override
  String get manageAddService => 'Aggiungi servizio';

  @override
  String get manageEditService => 'Modifica servizio';

  @override
  String get manageLevelRegular => 'Standard';

  @override
  String get manageLevelEmergency => 'Urgenza';

  @override
  String get manageEdit => 'Modifica';

  @override
  String get manageDelete => 'Elimina';

  @override
  String get manageDeleteServiceTitle => 'Elimina servizio';

  @override
  String manageDeleteServiceMessage(String name) {
    return 'Rimuovere \"$name\" dai suoi servizi?';
  }

  @override
  String get manageVerificationTitle => 'Verifica';

  @override
  String get manageVerificationSubtitle => 'IVA e iscrizione CBE';

  @override
  String get manageVatLabel => 'Partita IVA aziendale';

  @override
  String get manageSaveVat => 'Salva IVA';

  @override
  String get manageCbeDocument => 'Documento CBE';

  @override
  String get manageNoDocument => 'Nessun documento caricato';

  @override
  String get manageUploadNew => 'Carica nuovo';

  @override
  String get manageStatusVerified => 'Verificato';

  @override
  String get manageStatusBlocked => 'Bloccato';

  @override
  String get manageStatusRejected => 'Rifiutato';

  @override
  String get manageStatusPending => 'In attesa';

  @override
  String get manageHoursInvalid =>
      'L’orario di chiusura deve essere successivo a quello di apertura.';

  @override
  String get manageHoursSaved => 'Orari salvati';

  @override
  String get manageZoneSaved => 'Zona salvata';

  @override
  String get manageRouteSaved => 'Impostazione salvata';

  @override
  String get manageSelectCategory => 'Selezioni almeno una categoria.';

  @override
  String get manageCategoriesSaved => 'Categorie salvate';

  @override
  String get manageServiceAdded => 'Servizio aggiunto';

  @override
  String get manageServiceUpdated => 'Servizio aggiornato';

  @override
  String get manageServiceRemoved => 'Servizio rimosso';

  @override
  String get manageVatRequired => 'La partita IVA aziendale è obbligatoria.';

  @override
  String get manageVatSaved => 'Partita IVA salvata';

  @override
  String get manageFilePickerError =>
      'Impossibile aprire il selettore di file.';

  @override
  String get manageCbeUploaded => 'Documento CBE caricato';

  @override
  String get manageFileReadError => 'Impossibile leggere il file selezionato.';

  @override
  String get manageServiceName => 'Nome del servizio';

  @override
  String get manageServiceNameHint => 'es. Manutenzione caldaia';

  @override
  String get managePriceLabel => 'Prezzo (€)';

  @override
  String get managePrice => 'Prezzo';

  @override
  String get manageLevel => 'Livello';

  @override
  String get manageSaveChanges => 'Salva modifiche';

  @override
  String get modelsRoleCustomer => 'Cliente';

  @override
  String get modelsRoleTechnician => 'Tecnico';

  @override
  String get modelsRoleEmployee => 'Dipendente';

  @override
  String get modelsRoleCompanyAdmin => 'Amministratore aziendale';

  @override
  String get modelsRoleAdmin => 'Amministratore';

  @override
  String get modelsJobAwaitingPayment => 'In attesa di pagamento';

  @override
  String get modelsJobEscrowFunded => 'Deposito a garanzia versato';

  @override
  String get modelsJobAssigned => 'Assegnato';

  @override
  String get modelsJobInProgress => 'In corso';

  @override
  String get modelsJobEvidenceSubmitted => 'Prove inviate';

  @override
  String get modelsJobCompleted => 'Completato';

  @override
  String get modelsJobPaidOut => 'Pagato';

  @override
  String get modelsJobDisputed => 'Contestato';

  @override
  String get modelsJobRefunded => 'Rimborsato';

  @override
  String get modelsJobCancelled => 'Annullato';

  @override
  String get modelsQuotationAwaitingDecision => 'In attesa di decisione';

  @override
  String get modelsQuotationAccepted => 'Accettato';

  @override
  String get modelsQuotationDeclined => 'Rifiutato';

  @override
  String get modelsQuotationWithdrawn => 'Ritirato';

  @override
  String get modelsAppealUnderReview => 'In revisione';

  @override
  String get modelsAppealReviewRemoved => 'Recensione rimossa';

  @override
  String get modelsAppealDismissed => 'Respinto';

  @override
  String get modelsAssetDispatch => 'Intervento';

  @override
  String get modelsAssetAnnualRecurring => 'Ricorrente annuale';

  @override
  String get modelsPeriodMonth => 'mese';

  @override
  String modelsPeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesi',
      one: '$count mese',
    );
    return '$_temp0';
  }

  @override
  String get modelsArtisanCompany => 'Azienda';

  @override
  String get notificationsTitle => 'Notifiche';

  @override
  String get notificationsMarkAllRead => 'Segna tutte come lette';

  @override
  String get notificationsEmptyTitle => 'Nessuna notifica';

  @override
  String get notificationsEmptyMessage =>
      'Gli aggiornamenti su lavori e messaggi appariranno qui.';

  @override
  String get notificationsDelete => 'Elimina';

  @override
  String get opportunitiesHello => 'Ciao';

  @override
  String opportunitiesHelloName(String name) {
    return 'Ciao, $name';
  }

  @override
  String get opportunitiesSubtitle => 'Opportunità lungo il mio percorso';

  @override
  String get opportunitiesNotifications => 'Notifiche';

  @override
  String get opportunitiesFilterAll => 'Tutte';

  @override
  String get opportunitiesAnnualRecurring => 'Ricorrente annuale';

  @override
  String get opportunitiesDispatch => 'Intervento';

  @override
  String get opportunitiesEmptyTitle => 'Nessuna opportunità al momento';

  @override
  String get opportunitiesEmptyMessage =>
      'Le nuove richieste vicino al suo percorso appariranno qui.';

  @override
  String get opportunitiesUrgencyLow => 'Bassa';

  @override
  String get opportunitiesUrgencyMedium => 'Media';

  @override
  String get opportunitiesUrgencyHigh => 'Alta';

  @override
  String get plannerTitle => 'Pianificatore';

  @override
  String get plannerAddAsset => 'Aggiungi impianto';

  @override
  String get plannerEditAsset => 'Modifica impianto';

  @override
  String get plannerEmptyTitle => 'Nessun impianto';

  @override
  String get plannerEmptyMessage =>
      'Aggiunga la caldaia, il tetto o qualsiasi impianto per pianificare ispezioni e ricevere preventivi.';

  @override
  String get plannerUncategorised => 'Senza categoria';

  @override
  String get plannerUrgency => 'Urgenza';

  @override
  String get plannerUrgencyHigh => 'Alta';

  @override
  String get plannerUrgencyMedium => 'Media';

  @override
  String get plannerUrgencyLow => 'Bassa';

  @override
  String get plannerUrgencyHighTag => 'Urgenza alta';

  @override
  String get plannerUrgencyMediumTag => 'Urgenza media';

  @override
  String get plannerUrgencyLowTag => 'Urgenza bassa';

  @override
  String get plannerKindAnnualRecurring => 'Annuale ricorrente';

  @override
  String get plannerKindAnnual => 'Annuale';

  @override
  String get plannerKindDispatch => 'Intervento';

  @override
  String plannerOffersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count preventivi',
      one: '1 preventivo',
    );
    return '$_temp0';
  }

  @override
  String get plannerAssetName => 'Nome dell\'impianto';

  @override
  String get plannerAssetNameRequired =>
      'Il nome dell\'impianto è obbligatorio';

  @override
  String get plannerAssetNameHint =>
      'es. Caldaia a gas, Tetto, Pompa di calore';

  @override
  String get plannerType => 'Tipo';

  @override
  String get plannerAnnualHelp =>
      'Ispezione annuale: un promemoria a lei e ai professionisti prima della data.';

  @override
  String get plannerDispatchHelp =>
      'Richiesta singola: i professionisti vicini vengono avvisati subito.';

  @override
  String get plannerMonth => 'Mese';

  @override
  String get plannerDay => 'Giorno';

  @override
  String get plannerChooseMonth => 'Scegli un mese';

  @override
  String get plannerChooseDay => 'Scegli un giorno';

  @override
  String get plannerCategory => 'Categoria';

  @override
  String get plannerChooseCategory => 'Scegli una categoria';

  @override
  String get plannerCategoriesError => 'Impossibile caricare le categorie.';

  @override
  String get plannerRetry => 'Riprova';

  @override
  String get plannerDescription => 'Descrizione';

  @override
  String get plannerDescriptionHint => 'Marca, modello, età, cosa va fatto...';

  @override
  String get plannerAddress => 'Indirizzo';

  @override
  String get plannerAddressHint => 'Via, numero, CAP, città';

  @override
  String get plannerPhotos => 'Foto';

  @override
  String get plannerAddPhoto => 'Aggiungi';

  @override
  String get plannerSaveChanges => 'Salva modifiche';

  @override
  String plannerMaxPhotos(int max) {
    return 'Può aggiungere fino a $max foto.';
  }

  @override
  String get plannerAssetUpdated => 'Impianto aggiornato.';

  @override
  String get plannerAssetAdded =>
      'Impianto aggiunto. I professionisti vicini possono ora inviare preventivi.';

  @override
  String get plannerPaymentConfirming =>
      'Pagamento ricevuto. Stripe lo sta confermando; il lavoro si aggiornerà a breve.';

  @override
  String get plannerPaidMessage =>
      'Preventivo accettato e pagato. Il denaro resta in deposito a garanzia finché non convalida il lavoro.';

  @override
  String get plannerPaidTitle => 'Pagato';

  @override
  String get plannerPaymentCancelled =>
      'Preventivo accettato. Il pagamento è stato annullato; può pagare più tardi da Attività.';

  @override
  String get plannerPaymentFailedMessage =>
      'Pagamento non riuscito. Può riprovare da Attività.';

  @override
  String get plannerPaymentFailedTitle => 'Pagamento non riuscito';

  @override
  String get plannerNoConversation =>
      'Nessuna conversazione è collegata a questo preventivo.';

  @override
  String get plannerDeleteTitle => 'Eliminare l\'impianto?';

  @override
  String plannerDeleteMessage(String name) {
    return '\"$name\" e le richieste aperte verranno rimossi.';
  }

  @override
  String get plannerDelete => 'Elimina';

  @override
  String get plannerAssetDeleted => 'Impianto eliminato.';

  @override
  String get plannerEdit => 'Modifica';

  @override
  String get plannerTargetDate => 'Data prevista';

  @override
  String get plannerEveryYearOn => 'Ogni anno il';

  @override
  String get plannerStatus => 'Stato';

  @override
  String get plannerStatusOpen => 'Aperto';

  @override
  String get plannerStatusInProgress => 'In corso';

  @override
  String get plannerStatusClosed => 'Chiuso';

  @override
  String get plannerOffers => 'Preventivi';

  @override
  String get plannerNoOffers =>
      'Ancora nessun preventivo. I professionisti vicini ne invieranno presto uno.';

  @override
  String plannerLabour(String hours, String rate) {
    return 'Manodopera ($hours h × $rate)';
  }

  @override
  String get plannerParts => 'Ricambi';

  @override
  String get plannerMaterials => 'Materiali';

  @override
  String get plannerSubtotal => 'Subtotale';

  @override
  String plannerVat(String rate) {
    return 'IVA $rate%';
  }

  @override
  String get plannerChat => 'Chat';

  @override
  String get plannerAcceptPay => 'Accetta e paga';

  @override
  String get plannerQuoteAwaiting => 'In attesa di decisione';

  @override
  String get plannerQuoteAccepted => 'Accettato';

  @override
  String get plannerQuoteDeclined => 'Rifiutato';

  @override
  String get plannerQuoteWithdrawn => 'Ritirato';

  @override
  String get profileTitle => 'Profilo';

  @override
  String get profileMenuEditProfile => 'Modifica profilo';

  @override
  String get profileMenuPassword => 'Password';

  @override
  String get profileMenuMyRating => 'La mia valutazione';

  @override
  String get profileMenuSubscription => 'Abbonamento';

  @override
  String get profileMenuPayoutHistory => 'Storico dei pagamenti';

  @override
  String get profileMenuRegionalSubsidy => 'Incentivi regionali';

  @override
  String get profileMenuPrivacy => 'Privacy e informative';

  @override
  String get profileMenuSupport => 'Contatta l’assistenza';

  @override
  String get profileSupportEmailSubject => 'Assistenza Belwork';

  @override
  String get profileMenuDeleteAccount => 'Elimina account';

  @override
  String get profileLogOut => 'Esci';

  @override
  String get profileLogOutConfirm => 'Vuoi davvero uscire?';

  @override
  String get profileDeleteDialogTitle => 'Eliminare l\'account?';

  @override
  String get profileDeleteDialogMessage =>
      'L\'operazione non può essere annullata. L\'account e i dati personali verranno eliminati definitivamente.';

  @override
  String get profileDeleteConfirmButton => 'Elimina';

  @override
  String get profileDeleteSuccess => 'L\'account è stato eliminato';

  @override
  String get profileDeleteBeforeContinue => 'Prima di continuare';

  @override
  String get profileDeleteWarningProfile =>
      'Il profilo, le foto e i dati personali verranno eliminati definitivamente.';

  @override
  String get profileDeleteWarningHistory =>
      'Lo storico dei lavori, i preventivi e i messaggi non saranno più accessibili.';

  @override
  String get profileDeleteWarningSubscription =>
      'Eventuali abbonamenti attivi verranno annullati.';

  @override
  String get profileDeleteWarningPending =>
      'Pagamenti in sospeso o lavori aperti possono impedire l\'eliminazione finché non vengono chiusi.';

  @override
  String get profileDeleteWarningUndone =>
      'L\'operazione non può essere annullata.';

  @override
  String profileDeleteTypeToConfirm(String word) {
    return 'Digita $word per confermare';
  }

  @override
  String get profileDeleteMyAccount => 'Elimina il mio account';

  @override
  String get profilePayoutSetupFailed =>
      'Impossibile avviare la configurazione dei pagamenti. Riprova.';

  @override
  String get profileWithdrawTitle => 'Preleva i guadagni';

  @override
  String profileWithdrawMessage(String amount) {
    return 'Trasferire $amount sul conto di pagamento?';
  }

  @override
  String get profileWithdrawConfirm => 'Preleva';

  @override
  String get profileWithdrawSuccess => 'Prelievo richiesto';

  @override
  String profileWithdrawAmount(String amount) {
    return 'Preleva $amount';
  }

  @override
  String get profilePayouts => 'Pagamenti';

  @override
  String get profilePayoutsEmptyTitle => 'Nessun pagamento';

  @override
  String get profilePayoutsEmptyMessage =>
      'I tuoi pagamenti verranno elencati qui.';

  @override
  String get profileNetEarning => 'Guadagno netto';

  @override
  String get profilePending => 'In sospeso';

  @override
  String profilePaidJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lavori pagati',
      one: '$count lavoro pagato',
    );
    return '$_temp0';
  }

  @override
  String profilePendingJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lavori in sospeso',
      one: '$count lavoro in sospeso',
    );
    return '$_temp0';
  }

  @override
  String get profilePayoutFinishSetup =>
      'Completa la configurazione del conto di pagamento per ricevere i tuoi guadagni.';

  @override
  String get profilePayoutStartSetup =>
      'Configura un conto di pagamento per ricevere i tuoi guadagni.';

  @override
  String get profileSetUpPayouts => 'Configura i pagamenti';

  @override
  String get profileMethodStandard => 'Standard';

  @override
  String get profileMethodInstant => 'Istantaneo';

  @override
  String get profileStatusActive => 'Attivo';

  @override
  String get profileStatusTrialing => 'In prova';

  @override
  String get profileStatusPastDue => 'Scaduto';

  @override
  String get profileStatusCanceled => 'Annullato';

  @override
  String get profileStatusIncomplete => 'Incompleto';

  @override
  String get profileStatusUnpaid => 'Non pagato';

  @override
  String get profileStatusPaid => 'Pagato';

  @override
  String get profileStatusInTransit => 'In transito';

  @override
  String get profileStatusFailed => 'Non riuscito';

  @override
  String get profileStatusProcessing => 'In elaborazione';

  @override
  String get profileStatusCompleted => 'Completato';

  @override
  String get profileStatusSucceeded => 'Riuscito';

  @override
  String profileMaxChars(int max) {
    return 'Usa al massimo $max caratteri';
  }

  @override
  String get profilePhotoUpdated => 'Foto profilo aggiornata';

  @override
  String get profilePhotoUploadFailed =>
      'Impossibile caricare la foto. Riprova.';

  @override
  String get profileUpdated => 'Profilo aggiornato';

  @override
  String get profileTakePhoto => 'Scatta una foto';

  @override
  String get profileChooseFromGallery => 'Scegli dalla galleria';

  @override
  String get profileFullName => 'Nome completo';

  @override
  String get profileFullNameHint => 'Il tuo nome completo';

  @override
  String get profilePhone => 'Telefono';

  @override
  String get profileAddress => 'Indirizzo';

  @override
  String get profileAddressHint => 'Via, numero, città';

  @override
  String get profileBio => 'Bio';

  @override
  String get profileBioHint => 'Racconta qualcosa di te';

  @override
  String get profileSaveChanges => 'Salva modifiche';

  @override
  String get profileChooseReason => 'Scegli un motivo';

  @override
  String get profileAppealSubmitted => 'Il tuo ricorso è stato inviato';

  @override
  String get profileAppealReview => 'Contesta la recensione';

  @override
  String get profileAppealSheetSubtitle =>
      'Spiegaci perché il nostro team dovrebbe verificare questa recensione.';

  @override
  String get profileReason => 'Motivo';

  @override
  String get profileDescriptionOptional => 'Descrizione (facoltativa)';

  @override
  String get profileDescriptionHint => 'Aggiungi dettagli per il moderatore';

  @override
  String get profileSubmitAppeal => 'Invia ricorso';

  @override
  String get profileAppeals => 'Ricorsi';

  @override
  String get profileAppealAction => 'Contesta';

  @override
  String profileAppealStatusChip(String status) {
    return 'Ricorso: $status';
  }

  @override
  String profileReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recensioni',
      one: '$count recensione',
    );
    return '$_temp0';
  }

  @override
  String get profileReviewsEmptyTitle => 'Nessuna recensione';

  @override
  String get profileReviewsEmptyMessage =>
      'Qui compaiono le recensioni dei lavori completati.';

  @override
  String get profileAppealStatusOpen => 'In revisione';

  @override
  String get profileAppealStatusRemoved => 'Recensione rimossa';

  @override
  String get profileAppealStatusDismissed => 'Respinto';

  @override
  String get profileReasonFalseReview => 'Recensione falsa';

  @override
  String get profileReasonAbuse => 'Abuso';

  @override
  String get profileReasonOffTopic => 'Fuori tema';

  @override
  String get profileReasonMisleading => 'Fuorviante';

  @override
  String get profileReasonPolicyViolation => 'Violazione delle regole';

  @override
  String get profileReasonSpam => 'Spam';

  @override
  String get profileReasonMistake => 'Errore';

  @override
  String get profileReasonOther => 'Altro';

  @override
  String get profileAppealStatusTitle => 'Stato dei ricorsi';

  @override
  String get profileAppealsEmptyTitle => 'Nessun ricorso';

  @override
  String get profileAppealsEmptyMessage =>
      'Qui compaiono i ricorsi inviati sulle recensioni.';

  @override
  String get profileReviewLabel => 'Recensione';

  @override
  String profileReviewWithCode(String code) {
    return 'Recensione $code';
  }

  @override
  String get profileCurrentPasswordRequired =>
      'La password attuale è obbligatoria';

  @override
  String get profilePasswordSameAsCurrent =>
      'Scegli una password diversa da quella attuale';

  @override
  String get profilePasswordChanged => 'La password è stata modificata';

  @override
  String get profileTempPasswordNotice =>
      'Hai effettuato l\'accesso con una password temporanea. Scegli una nuova password per continuare. Inserisci la password temporanea come password attuale.';

  @override
  String get profileCurrentPassword => 'Password attuale';

  @override
  String get profileCurrentPasswordHint => 'Inserisci la password attuale';

  @override
  String get profileNewPassword => 'Nuova password';

  @override
  String get profileNewPasswordHint => 'Almeno 8 caratteri';

  @override
  String get profileConfirmNewPassword => 'Conferma nuova password';

  @override
  String get profileConfirmNewPasswordHint => 'Ripeti la nuova password';

  @override
  String get profileUpdatePassword => 'Aggiorna password';

  @override
  String get profileNoPolicy => 'Nessuna informativa pubblicata';

  @override
  String get profilePrivacyPolicy => 'Informativa sulla privacy';

  @override
  String profileLastUpdated(String date) {
    return 'Ultimo aggiornamento: $date';
  }

  @override
  String get profileRegionAll => 'Tutte';

  @override
  String get profileRegionBrussels => 'Bruxelles';

  @override
  String get profileRegionFlanders => 'Fiandre';

  @override
  String get profileRegionWallonia => 'Vallonia';

  @override
  String get profileSubsidiesEmptyTitle => 'Nessun incentivo trovato';

  @override
  String get profileSubsidiesEmptyMessage => 'Prova un\'altra regione.';

  @override
  String profileUpTo(String amount) {
    return 'Fino a $amount';
  }

  @override
  String get profileLearnMore => 'Scopri di più';

  @override
  String profileSubscribedTo(String name) {
    return 'Ora sei abbonato a $name';
  }

  @override
  String get profilePaymentCancelled => 'Pagamento annullato';

  @override
  String get profilePaymentFailed => 'Pagamento non riuscito. Riprova.';

  @override
  String get profileCancelSubscription => 'Annulla abbonamento';

  @override
  String get profileCancelSubscriptionMessage =>
      'Il piano resta attivo fino alla fine del periodo in corso, poi non verrà rinnovato.';

  @override
  String get profileKeepPlan => 'Mantieni il piano';

  @override
  String get profileSubscriptionEnding =>
      'L\'abbonamento terminerà alla fine del periodo';

  @override
  String get profileSubscriptionsUnavailable =>
      'Gli abbonamenti non sono disponibili al momento. Tutte le funzioni sono gratuite.';

  @override
  String get profilePlans => 'Piani';

  @override
  String get profileNoPlans => 'Nessun piano disponibile.';

  @override
  String get profileCurrentPlan => 'Piano attuale';

  @override
  String get profilePlanPremium => 'Premium';

  @override
  String get profilePlanFree => 'Gratuito';

  @override
  String profileEndsOn(String date) {
    return 'Termina il $date (non verrà rinnovato)';
  }

  @override
  String profileRenewsOn(String date) {
    return 'Si rinnova il $date';
  }

  @override
  String profileUpToAssets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fino a $count impianti',
      one: 'Fino a $count impianto',
    );
    return '$_temp0';
  }

  @override
  String profileMessagesPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi al giorno',
      one: '$count messaggio al giorno',
    );
    return '$_temp0';
  }

  @override
  String get profileStatusCurrent => 'Attuale';

  @override
  String get profileSubscribe => 'Abbonati';

  @override
  String get profilePeriodMonth => 'mese';

  @override
  String profilePeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesi',
      one: '$count mese',
    );
    return '$_temp0';
  }

  @override
  String get splashTagline => 'Uniamo competenze, costruiamo fiducia';
}
