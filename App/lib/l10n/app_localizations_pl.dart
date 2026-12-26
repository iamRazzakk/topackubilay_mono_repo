// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get activityTitle => 'Aktywność';

  @override
  String get activityFilterAll => 'Wszystkie';

  @override
  String get activityFilterAwaitingPayment => 'Oczekuje na płatność';

  @override
  String get activityFilterInProgress => 'W toku';

  @override
  String get activityFilterCompleted => 'Zakończone';

  @override
  String get activityEmptyTitle => 'Brak zleceń';

  @override
  String get activityEmptyMessage =>
      'Zaakceptuj wycenę wykonawcy, a Twoje zlecenia pojawią się tutaj.';

  @override
  String get activityProvider => 'Wykonawca';

  @override
  String get activityPayNow => 'Zapłać teraz';

  @override
  String get activityPaymentProcessingMessage =>
      'Płatność otrzymana. Stripe ją potwierdza; zlecenie zaraz się zaktualizuje.';

  @override
  String get activityPaymentProcessingTitle => 'Przetwarzanie';

  @override
  String get activityPaymentPaidMessage =>
      'Płatność otrzymana. Pieniądze są bezpiecznie przechowywane w depozycie.';

  @override
  String get activityPaymentPaidTitle => 'Opłacono';

  @override
  String get activityPaymentCancelled =>
      'Płatność anulowana. Możesz zapłacić później w zakładce Aktywność.';

  @override
  String get activityPaymentFailedMessage =>
      'Płatność nie powiodła się. Spróbuj ponownie.';

  @override
  String get activityPaymentFailedTitle => 'Płatność nieudana';

  @override
  String get activityJobNotFound => 'Nie znaleziono tego zlecenia.';

  @override
  String get activityValidateDialogTitle => 'Zatwierdzić i zwolnić płatność?';

  @override
  String get activityValidateDialogMessage =>
      'Pieniądze z depozytu zostaną przekazane wykonawcy. Tej operacji nie można cofnąć.';

  @override
  String get activityReleasePayment => 'Zwolnij płatność';

  @override
  String get activityWorkValidated =>
      'Praca zatwierdzona. Płatność została przekazana wykonawcy.';

  @override
  String get activityRevisionDialogTitle => 'Poproś o poprawkę';

  @override
  String get activityRevisionDialogHint => 'Wyjaśnij, co jeszcze trzeba zrobić';

  @override
  String get activitySend => 'Wyślij';

  @override
  String get activityRevisionRequested =>
      'Poprawka zgłoszona. Wykonawca został powiadomiony.';

  @override
  String get activityDisputeDialogTitle => 'Otwórz spór';

  @override
  String get activityDisputeDialogHint => 'Opisz problem (co najmniej 3 znaki)';

  @override
  String get activityOpenDispute => 'Otwórz spór';

  @override
  String get activityDisputeTooShort =>
      'Opisz problem, używając co najmniej 3 znaków.';

  @override
  String get activityDisputeOpened =>
      'Spór otwarty. Nasz zespół go przeanalizuje i skontaktuje się z Tobą.';

  @override
  String get activityCancelDialogTitle => 'Anulować to zlecenie?';

  @override
  String get activityCancelDialogMessage =>
      'Zlecenie zostanie anulowane, a wykonawca powiadomiony. Tej operacji nie można cofnąć.';

  @override
  String get activityCancelJob => 'Anuluj zlecenie';

  @override
  String get activityKeep => 'Zachowaj';

  @override
  String get activityJobCancelled => 'Zlecenie zostało anulowane.';

  @override
  String get activityInvoiceOpenFailed => 'Nie udało się otworzyć faktury.';

  @override
  String get activityReviewThanks => 'Dziękujemy za opinię!';

  @override
  String get activityTaskEvidenceTitle => 'Dowody wykonania';

  @override
  String get activityEvidence => 'Dowody';

  @override
  String get activityNoEvidence => 'Nie przesłano jeszcze dowodów.';

  @override
  String get activityWorkSummary => 'Podsumowanie pracy';

  @override
  String get activityNoSummary => 'Brak podsumowania.';

  @override
  String get activityNote => 'Uwaga';

  @override
  String activitySubmittedAt(String date) {
    return 'Przesłano $date';
  }

  @override
  String get activityRevisionHistory => 'Historia poprawek';

  @override
  String get activityValidateButton => 'Zatwierdź i zwolnij płatność';

  @override
  String get activityRequestRevision => 'Poproś o poprawkę';

  @override
  String get activityWorkDetailsTitle => 'Szczegóły zlecenia';

  @override
  String get activityAmount => 'Kwota';

  @override
  String get activitySubtotal => 'Suma częściowa';

  @override
  String get activityVat => 'VAT';

  @override
  String get activityTotal => 'Razem';

  @override
  String get activityEscrowTracker => 'Śledzenie depozytu';

  @override
  String activityPayAmount(String amount) {
    return 'Zapłać $amount';
  }

  @override
  String get activityReviewEvidence => 'Sprawdź dowody';

  @override
  String get activityLeaveReview => 'Wystaw opinię';

  @override
  String get activityDownloadInvoice => 'Pobierz fakturę';

  @override
  String get activityOpenChat => 'Otwórz czat';

  @override
  String get activityCategory => 'Kategoria';

  @override
  String get activityAddress => 'Adres';

  @override
  String get activityScheduled => 'Zaplanowano';

  @override
  String get activityCreated => 'Utworzono';

  @override
  String get activityCompletedOn => 'Zakończono';

  @override
  String activityStepOf(int step, int total, String label) {
    return 'Krok $step z $total · $label';
  }

  @override
  String get activityStatusAwaitingPayment => 'Oczekuje na płatność';

  @override
  String get activityStatusEscrowFunded => 'Depozyt wpłacony';

  @override
  String get activityStatusAssigned => 'Przydzielone';

  @override
  String get activityStatusInProgress => 'W toku';

  @override
  String get activityStatusEvidenceSubmitted => 'Dowody przesłane';

  @override
  String get activityStatusCompleted => 'Zakończone';

  @override
  String get activityStatusPaidOut => 'Wypłacone';

  @override
  String get activityStatusDisputed => 'Sporne';

  @override
  String get activityStatusRefunded => 'Zwrócone';

  @override
  String get activityStatusCancelled => 'Anulowane';

  @override
  String get activityRateTitle => 'Oceń pracę';

  @override
  String get activityChooseRating => 'Wybierz ocenę';

  @override
  String get activityReviewHint =>
      'Opowiedz innym o swoich wrażeniach (opcjonalnie)';

  @override
  String get activitySubmit => 'Wyślij';

  @override
  String get agendaTitlePlanner => 'Planer';

  @override
  String get agendaTitleAssigned => 'Przydzielone zlecenia';

  @override
  String get agendaSegmentUpcoming => 'Nadchodzące';

  @override
  String get agendaSegmentInProgress => 'W toku';

  @override
  String get agendaSegmentReview => 'Do weryfikacji';

  @override
  String get agendaSegmentDone => 'Zakończone';

  @override
  String get agendaEmptyUpcoming => 'Brak nadchodzących zleceń';

  @override
  String get agendaEmptyInProgress => 'Brak zleceń w toku';

  @override
  String get agendaEmptyReview => 'Brak zleceń do weryfikacji';

  @override
  String get agendaEmptyDone => 'Brak zakończonych zleceń';

  @override
  String get agendaEmptyMessage =>
      'Zlecenia pojawią się tutaj, gdy dotrą do tego etapu.';

  @override
  String get agendaStartJob => 'Rozpocznij zlecenie';

  @override
  String agendaStartJobMessage(String title) {
    return 'Rozpocząć „$title” teraz? Klient zostanie powiadomiony o rozpoczęciu prac.';
  }

  @override
  String get agendaStart => 'Rozpocznij';

  @override
  String get agendaJobStarted => 'Zlecenie rozpoczęte';

  @override
  String get agendaMap => 'Mapa';

  @override
  String get agendaChat => 'Czat';

  @override
  String get agendaSubmitEvidence => 'Prześlij dowody';

  @override
  String get agendaJobNotFound => 'Nie znaleziono tego zlecenia.';

  @override
  String agendaMaxPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Możesz dodać maksymalnie $count zdjęcia.',
      many: 'Możesz dodać maksymalnie $count zdjęć.',
      few: 'Możesz dodać maksymalnie $count zdjęcia.',
      one: 'Możesz dodać maksymalnie $count zdjęcie.',
    );
    return '$_temp0';
  }

  @override
  String get agendaWaitUploads =>
      'Poczekaj, aż wszystkie zdjęcia zostaną przesłane.';

  @override
  String get agendaUploadsFailed =>
      'Nie udało się przesłać niektórych zdjęć. Dotknij ich, aby spróbować ponownie, lub je usuń.';

  @override
  String get agendaEvidenceSubmitted =>
      'Dowody przesłane. Klient sprawdzi Twoją pracę.';

  @override
  String get agendaEvidenceTitle => 'Dowody wykonania';

  @override
  String get agendaEvidenceLocked =>
      'Dowody można przesłać tylko, gdy zlecenie jest w toku.';

  @override
  String get agendaRevisionRequests => 'Prośby o poprawki';

  @override
  String get agendaSubmittedReport => 'Przesłany raport';

  @override
  String get agendaSummary => 'Podsumowanie';

  @override
  String get agendaNote => 'Notatka';

  @override
  String get agendaFormTitle => 'Zakończ zadanie i prześlij dowody';

  @override
  String get agendaSummaryHint => 'Co zostało zrobione?';

  @override
  String get agendaNoteOptional => 'Notatka (opcjonalnie)';

  @override
  String get agendaNoteHint => 'Co klient powinien wiedzieć';

  @override
  String get agendaPhotos => 'Zdjęcia';

  @override
  String agendaUploadingProgress(int uploading, int total) {
    return 'Przesyłanie $uploading z $total…';
  }

  @override
  String get agendaSaveReport => 'Zapisz raport';

  @override
  String get agendaAddPhoto => 'Dodaj';

  @override
  String get agendaTakePhoto => 'Zrób zdjęcie';

  @override
  String get agendaChooseGallery => 'Wybierz z galerii';

  @override
  String get artisanTitle => 'Fachowcy';

  @override
  String get artisanFilterAll => 'Wszyscy';

  @override
  String get artisanFilterTechnicians => 'Technicy';

  @override
  String get artisanFilterCompanies => 'Firmy';

  @override
  String get artisanEmptyTitle => 'Nie znaleziono fachowców';

  @override
  String get artisanEmptyMessage =>
      'Nie ma tu jeszcze dostępnych techników ani firm.';

  @override
  String get artisanChat => 'Czat';

  @override
  String artisanJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zlecenia',
      many: '$count zleceń',
      few: '$count zlecenia',
      one: '1 zlecenie',
    );
    return '$_temp0';
  }

  @override
  String artisanCategoryCompany(String category) {
    return '$category · Firma';
  }

  @override
  String artisanPriceFrom(String price) {
    return 'Od $price';
  }

  @override
  String get artisanCompany => 'Firma';

  @override
  String get artisanTechnician => 'Technik';

  @override
  String get artisanChatRequestQuote => 'Czat i prośba o wycenę';

  @override
  String get artisanNoProjects => 'Brak projektów';

  @override
  String get artisanNoReviews => 'Brak opinii';

  @override
  String get artisanHoursAlways => 'Zawsze';

  @override
  String get artisanInQueue => 'W kolejce';

  @override
  String get artisanProjectsDone => 'Ukończone projekty';

  @override
  String get artisanOpenHours => 'Godziny pracy';

  @override
  String get artisanPriceFromLabel => 'Cena od';

  @override
  String get artisanDispatchZone => 'Obszar działania';

  @override
  String get artisanDistance => 'Odległość';

  @override
  String get artisanPhone => 'Telefon';

  @override
  String get artisanEmail => 'E-mail';

  @override
  String get artisanTabServices => 'Usługi';

  @override
  String get artisanTabOldProjects => 'Poprzednie projekty';

  @override
  String get artisanTabReviews => 'Opinie';

  @override
  String get artisanNoServices => 'Brak usług';

  @override
  String get artisanEmergency => 'Awaryjna';

  @override
  String get artisanRegular => 'Standardowa';

  @override
  String get artisanFromLower => 'od';

  @override
  String artisanCompletedOn(String date) {
    return 'Ukończono $date';
  }

  @override
  String get artisanViewDetails => 'Zobacz szczegóły';

  @override
  String get artisanProjectDetails => 'Szczegóły projektu';

  @override
  String get artisanProjectNotFound => 'Nie znaleziono projektu';

  @override
  String get artisanProjectUnavailable => 'Ten projekt nie jest już dostępny.';

  @override
  String get artisanStart => 'Początek';

  @override
  String get artisanEnd => 'Koniec';

  @override
  String get artisanCustomerReview => 'Opinia klienta';

  @override
  String get artisanStatusCompleted => 'Ukończono';

  @override
  String get artisanStatusPaidOut => 'Wypłacono';

  @override
  String get artisanProfileUnavailable => 'Ten profil jest niedostępny.';

  @override
  String get artisanClose => 'Zamknij';

  @override
  String get authChooseRoleTitle => 'Wybierz swoją rolę';

  @override
  String get authChooseRoleSubtitle => 'Jak będziesz korzystać z Belwork?';

  @override
  String get authRoleCustomer => 'Klient';

  @override
  String get authRoleCustomerSubtitle => 'Znajdź zaufanych fachowców';

  @override
  String get authRoleTechnician => 'Technik';

  @override
  String get authRoleTechnicianSubtitle => 'Zlecenia w Twojej okolicy';

  @override
  String get authForgotPasswordTitle => 'Nie pamiętasz hasła?';

  @override
  String get authForgotPasswordSubtitle =>
      'Podaj adres e-mail, a wyślemy Ci 6-cyfrowy kod.';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authSendCode => 'Wyślij kod';

  @override
  String get authLoginTitle => 'Witaj ponownie';

  @override
  String get authLoginSubtitle => 'Zaloguj się, aby kontynuować';

  @override
  String get authPassword => 'Hasło';

  @override
  String get authRememberMe => 'Zapamiętaj mnie';

  @override
  String get authSignIn => 'Zaloguj się';

  @override
  String get authNoAccount => 'Nie masz konta?';

  @override
  String get authSignUp => 'Zarejestruj się';

  @override
  String get authPrivacyPolicies => 'Prywatność i zasady';

  @override
  String get authResetPasswordTitle => 'Zresetuj hasło';

  @override
  String authResetPasswordSubtitle(String email) {
    return 'Wpisz kod wysłany na $email i wybierz nowe hasło.';
  }

  @override
  String get authVerificationCode => 'Kod weryfikacyjny';

  @override
  String get authNewPassword => 'Nowe hasło';

  @override
  String get authConfirmNewPassword => 'Potwierdź nowe hasło';

  @override
  String authResendCodeIn(int seconds) {
    return 'Wyślij kod ponownie za $seconds s';
  }

  @override
  String get authResendCode => 'Wyślij kod ponownie';

  @override
  String get authApplicationRejected => 'Wniosek odrzucony';

  @override
  String get authAccountUnderReview => 'Konto w trakcie weryfikacji';

  @override
  String get authApplicationNotApproved =>
      'Twój wniosek technika nie został zatwierdzony.';

  @override
  String authUnderReviewMessage(String name) {
    return 'Dziękujemy za rejestrację, $name! Nasz zespół sprawdza Twój numer VAT i dokument CBE. Możesz korzystać z Belwork, gdy tylko Twoje konto zostanie zatwierdzone.';
  }

  @override
  String authRejectionReason(String reason) {
    return 'Powód: $reason';
  }

  @override
  String get authCheckStatus => 'Sprawdź status';

  @override
  String get authLogOut => 'Wyloguj się';

  @override
  String get authRegisterTitle => 'Utwórz konto';

  @override
  String get authRegisterTechnicianSubtitle =>
      'Konto technika — weryfikowane przez nasz zespół przed aktywacją';

  @override
  String get authRegisterCustomerSubtitle => 'Konto klienta';

  @override
  String get authCorporateEmail => 'Firmowy e-mail';

  @override
  String get authFullName => 'Imię i nazwisko';

  @override
  String get authFullNameHint => 'Jan Kowalski';

  @override
  String get authCorporateVat => 'NIP firmy (VAT)';

  @override
  String get authCbeRequirement => 'Wymóg bezpieczeństwa CBE';

  @override
  String get authCbeUpload =>
      'Prześlij dokument CBE (PDF lub obraz, maks. 10 MB)';

  @override
  String get authCbeRequired => 'Dokument CBE jest wymagany';

  @override
  String get authPasswordHint => 'Co najmniej 8 znaków';

  @override
  String get authConfirmPassword => 'Potwierdź hasło';

  @override
  String get authConfirmPasswordHint => 'Powtórz hasło';

  @override
  String get authCreateAccountButton => 'Utwórz konto';

  @override
  String get authHaveAccount => 'Masz już konto?';

  @override
  String get authCodeResent => 'Nowy kod został wysłany na Twój e-mail.';

  @override
  String get authPasswordUpdated =>
      'Hasło zostało zmienione. Zaloguj się nowym hasłem.';

  @override
  String get authAccountApproved => 'Twoje konto zostało zatwierdzone. Witamy!';

  @override
  String get authApplicationRejectedInfo => 'Twój wniosek został odrzucony.';

  @override
  String get authStillUnderReview => 'Twoje konto jest nadal weryfikowane.';

  @override
  String get authFileReadError =>
      'Nie można odczytać tego pliku. Spróbuj innego.';

  @override
  String get authFileTooLarge => 'Plik jest za duży (maks. 10 MB).';

  @override
  String authCbeUploadFailed(String error) {
    return 'Konto utworzone, ale nie udało się przesłać dokumentu CBE: $error';
  }

  @override
  String get chatMessagesTitle => 'Wiadomości';

  @override
  String get chatListEmptyTitle => 'Brak rozmów';

  @override
  String get chatListEmptyMessage =>
      'Tutaj pojawią się Twoje rozmowy z klientami i technikami.';

  @override
  String get chatTyping => 'pisze…';

  @override
  String get chatConversationFallback => 'Rozmowa';

  @override
  String get chatNoMessagesYet => 'Brak wiadomości';

  @override
  String get chatEmptyMessage => 'Przywitaj się, aby rozpocząć rozmowę.';

  @override
  String get chatAttachment => 'Załącznik';

  @override
  String get chatPhoto => 'Zdjęcie';

  @override
  String chatPreviewQuotation(String title) {
    return 'Wycena: $title';
  }

  @override
  String get chatPhotoLibrary => 'Galeria zdjęć';

  @override
  String get chatTakePhoto => 'Zrób zdjęcie';

  @override
  String get chatAttachPhoto => 'Załącz zdjęcie';

  @override
  String get chatSendQuotation => 'Wyślij wycenę';

  @override
  String get chatMessageHint => 'Napisz wiadomość…';

  @override
  String get chatFileCannotOpen => 'Nie można otworzyć tego pliku.';

  @override
  String get chatPaymentConfirming =>
      'Płatność otrzymana. Stripe ją potwierdza; zlecenie zaktualizuje się za chwilę.';

  @override
  String get chatPaymentBooked =>
      'Płatność otrzymana. Zlecenie zostało zarezerwowane.';

  @override
  String get chatQuotationAcceptedPayLater =>
      'Wycena zaakceptowana. Płatność możesz dokończyć w swojej aktywności.';

  @override
  String get chatPaymentFailed =>
      'Płatność nie powiodła się. Spróbuj ponownie w swojej aktywności.';

  @override
  String get chatDeclineTitle => 'Odrzucić wycenę?';

  @override
  String chatDeclineMessage(String title) {
    return 'Technik zostanie poinformowany, że odrzucono „$title”.';
  }

  @override
  String get chatDecline => 'Odrzuć';

  @override
  String get chatQuotationDeclined => 'Wycena odrzucona.';

  @override
  String get chatWithdrawTitle => 'Wycofać wycenę?';

  @override
  String chatWithdrawMessage(String title) {
    return 'Klient nie będzie już mógł zaakceptować „$title”.';
  }

  @override
  String get chatWithdraw => 'Wycofaj';

  @override
  String get chatQuotationWithdrawn => 'Wycena wycofana.';

  @override
  String get chatQuotationSent => 'Wycena wysłana.';

  @override
  String get chatTitleRequired => 'Tytuł jest wymagany';

  @override
  String get chatHoursRequired => 'Liczba godzin pracy jest wymagana';

  @override
  String get chatHoursMin =>
      'Liczba godzin pracy musi wynosić co najmniej 0,25';

  @override
  String get chatRateRequired => 'Stawka godzinowa jest wymagana';

  @override
  String get chatRateMin => 'Stawka godzinowa musi wynosić co najmniej 0';

  @override
  String get chatAmountMin => 'Kwota musi wynosić co najmniej 0';

  @override
  String get chatEnterNumber => 'Wpisz liczbę';

  @override
  String chatLabourLine(String hours, String rate) {
    return 'Robocizna ($hours h × $rate)';
  }

  @override
  String get chatLabour => 'Robocizna';

  @override
  String get chatParts => 'Części';

  @override
  String get chatMaterial => 'Materiały';

  @override
  String get chatSubtotal => 'Suma częściowa';

  @override
  String chatVatRate(String rate) {
    return 'VAT $rate%';
  }

  @override
  String get chatVat => 'VAT';

  @override
  String chatPercent(int rate) {
    return '$rate%';
  }

  @override
  String get chatTotal => 'Razem';

  @override
  String get chatAcceptAndPay => 'Akceptuj i zapłać';

  @override
  String get chatStatusSent => 'Oczekuje na decyzję';

  @override
  String get chatStatusAccepted => 'Zaakceptowana';

  @override
  String get chatStatusDeclined => 'Odrzucona';

  @override
  String get chatStatusWithdrawn => 'Wycofana';

  @override
  String get chatQuoteTitleLabel => 'Tytuł';

  @override
  String get chatQuoteTitleHint => 'np. Naprawa kotła';

  @override
  String get chatQuoteDescriptionLabel => 'Opis (opcjonalnie)';

  @override
  String get chatQuoteDescriptionHint => 'Co obejmuje praca';

  @override
  String get chatQuoteHoursLabel => 'Godziny pracy';

  @override
  String get chatQuoteRateLabel => 'Stawka godzinowa (€)';

  @override
  String get chatQuotePartsLabel => 'Części (€)';

  @override
  String get chatQuoteMaterialLabel => 'Materiały (€)';

  @override
  String get chatQuoteFinalTotalNote =>
      'Ostateczna suma jest obliczana przez Belwork po wysłaniu wyceny.';

  @override
  String get chatCloseImage => 'Zamknij';

  @override
  String get commonContinue => 'Dalej';

  @override
  String get commonCancel => 'Anuluj';

  @override
  String get commonSave => 'Zapisz';

  @override
  String get commonRetry => 'Spróbuj ponownie';

  @override
  String get commonOk => 'OK';

  @override
  String get commonDismiss => 'Zamknij';

  @override
  String get languageTitle => 'Wybierz język';

  @override
  String get languageSubtitle => 'Możesz to później zmienić w swoim profilu.';

  @override
  String get languageMenu => 'Język';

  @override
  String get languageSaved => 'Zaktualizowano język';

  @override
  String get coreAppTagline => 'Łączymy umiejętności, budujemy zaufanie';

  @override
  String get coreGenericError => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get coreNoInternet =>
      'Brak połączenia z internetem. Sprawdź sieć i spróbuj ponownie.';

  @override
  String get coreSessionExpired => 'Twoja sesja wygasła. Zaloguj się ponownie.';

  @override
  String get coreRetry => 'Ponów';

  @override
  String get coreGoHome => 'Przejdź do strony głównej';

  @override
  String get coreSubmit => 'Wyślij';

  @override
  String get coreSeeAll => 'Zobacz wszystko';

  @override
  String get coreConfirm => 'Potwierdź';

  @override
  String get coreAppealFalseReview => 'Fałszywa opinia';

  @override
  String get coreAppealAbuse => 'Nadużycie';

  @override
  String get coreAppealOffTopic => 'Nie na temat';

  @override
  String get coreAppealMisleading => 'Wprowadzające w błąd';

  @override
  String get coreAppealPolicyViolation => 'Naruszenie zasad';

  @override
  String get coreAppealSpam => 'Spam';

  @override
  String get coreAppealMistake => 'Pomyłka';

  @override
  String get coreAppealOther => 'Inne';

  @override
  String get coreNoConnectionTitle => 'Brak połączenia';

  @override
  String get coreErrorNoInternetTitle => 'Brak połączenia z internetem';

  @override
  String get coreErrorTitle => 'Coś poszło nie tak';

  @override
  String get coreEmptyTitle => 'Na razie nic tu nie ma';

  @override
  String get coreFieldRequired => 'To pole jest wymagane';

  @override
  String coreValidationLabelRequired(String label) {
    return '$label: pole wymagane';
  }

  @override
  String get coreValidationEmailRequired => 'Adres e-mail jest wymagany';

  @override
  String get coreValidationEmailInvalid => 'Wpisz prawidłowy adres e-mail';

  @override
  String get coreValidationPasswordRequired => 'Hasło jest wymagane';

  @override
  String coreValidationMinChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Minimum $count znaku',
      many: 'Minimum $count znaków',
      few: 'Minimum $count znaki',
      one: 'Minimum $count znak',
    );
    return '$_temp0';
  }

  @override
  String coreValidationMaxChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Maksymalnie $count znaku',
      many: 'Maksymalnie $count znaków',
      few: 'Maksymalnie $count znaki',
      one: 'Maksymalnie $count znak',
    );
    return '$_temp0';
  }

  @override
  String get coreValidationConfirmPassword => 'Potwierdź hasło';

  @override
  String get coreValidationPasswordsMismatch => 'Hasła nie są zgodne';

  @override
  String get coreValidationFullNameRequired => 'Imię i nazwisko są wymagane';

  @override
  String get coreValidationFullNameShort => 'Wpisz imię i nazwisko';

  @override
  String get coreValidationVatRequired => 'Numer VAT firmy jest wymagany';

  @override
  String get coreValidationVatInvalid =>
      'Wpisz prawidłowy numer VAT, np. BE0123456789';

  @override
  String get coreValidationPhoneRequired => 'Numer telefonu jest wymagany';

  @override
  String get coreValidationPhoneInvalid => 'Wpisz prawidłowy numer telefonu';

  @override
  String get coreValidationValue => 'Wartość';

  @override
  String get coreValidationNumberInvalid => 'Wpisz liczbę';

  @override
  String coreValidationMin(String label, String min) {
    return '$label: co najmniej $min';
  }

  @override
  String coreValidationMax(String label, String max) {
    return '$label: co najwyżej $max';
  }

  @override
  String get coreValidationOtp => 'Wpisz 6-cyfrowy kod';

  @override
  String get corePaymentsNotConfigured =>
      'Płatności nie są jeszcze skonfigurowane. Spróbuj ponownie później.';

  @override
  String get corePaymentFailed => 'Płatność nie powiodła się.';

  @override
  String get corePaymentFailedRetry =>
      'Płatność nie powiodła się. Spróbuj ponownie.';

  @override
  String get corePaymentNotStarted =>
      'Nie udało się rozpocząć płatności. Spróbuj ponownie z poziomu zlecenia.';

  @override
  String get corePhotoCameraDenied =>
      'Zezwól na dostęp do aparatu w ustawieniach telefonu, aby dodać zdjęcia.';

  @override
  String get corePhotoGalleryDenied =>
      'Zezwól na dostęp do zdjęć w ustawieniach telefonu, aby dodać zdjęcia.';

  @override
  String get corePhotoCameraFailed => 'Nie można otworzyć aparatu.';

  @override
  String get corePhotoGalleryFailed => 'Nie można otworzyć galerii.';

  @override
  String get coreLinkPhoneFailed => 'Nie można otworzyć aplikacji telefonu.';

  @override
  String get coreLinkFailed => 'Nie można otworzyć linku.';

  @override
  String coreHourly(String amount) {
    return '$amount/godz.';
  }

  @override
  String get coreYesterday => 'Wczoraj';

  @override
  String get coreJustNow => 'Przed chwilą';

  @override
  String coreMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min temu',
    );
    return '$_temp0';
  }

  @override
  String coreHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godz. temu',
    );
    return '$_temp0';
  }

  @override
  String coreDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dnia temu',
      many: '$count dni temu',
      few: '$count dni temu',
      one: '$count dzień temu',
    );
    return '$_temp0';
  }

  @override
  String get customerProfileTitle => 'Profil klienta';

  @override
  String get customerProfileFallbackName => 'Klient';

  @override
  String get customerProfileReviewsHeading => 'Opinie o tym kliencie';

  @override
  String get customerProfileEmptyTitle => 'Brak opinii';

  @override
  String get customerProfileEmptyMessage =>
      'Inni wykonawcy nie ocenili jeszcze tego klienta.';

  @override
  String get customerProfileChatQuote => 'Czat i wyślij wycenę';

  @override
  String get customerProfileNoRatings => 'Brak ocen';

  @override
  String get errorNoInternetTitle => 'Brak połączenia z internetem';

  @override
  String get errorNoInternetMessage =>
      'Brak połączenia z internetem. Sprawdź sieć i spróbuj ponownie.';

  @override
  String get errorRetry => 'Spróbuj ponownie';

  @override
  String get errorGoHome => 'Przejdź do strony głównej';

  @override
  String get errorNoDataTitle => 'Ups!';

  @override
  String get errorNoDataMessage => 'Nie ma tu jeszcze żadnych danych.';

  @override
  String get errorNotFoundTitle => 'Nie możemy znaleźć tej strony';

  @override
  String get errorNotFoundMessage =>
      'Szukana strona została przeniesiona lub już nie istnieje.';

  @override
  String get homeAllServices => 'Wszystkie usługi';

  @override
  String get homeSearchServices => 'Szukaj usług';

  @override
  String get homeNoServices => 'Brak usług';

  @override
  String get homeNoMatchingServices => 'Brak pasujących usług';

  @override
  String get homeTryAnotherSearch => 'Spróbuj innego wyszukiwania.';

  @override
  String get homeEmptyMessage => 'Tutaj pojawią się kategorie i fachowcy.';

  @override
  String get homeGoodMorning => 'Dzień dobry';

  @override
  String get homeGoodAfternoon => 'Dzień dobry';

  @override
  String get homeGoodEvening => 'Dobry wieczór';

  @override
  String get homeWelcome => 'Witaj';

  @override
  String homeHiName(String name) {
    return 'Cześć, $name';
  }

  @override
  String get homeNotifications => 'Powiadomienia';

  @override
  String get homeServiceCategories => 'Kategorie usług';

  @override
  String get homeSeeAll => 'Zobacz wszystko';

  @override
  String get homeRecommendedArtisans => 'Polecani fachowcy';

  @override
  String get homeViewAll => 'Pokaż wszystkie';

  @override
  String get homeInquireQuote => 'Zapytaj o wycenę';

  @override
  String get homeService247 => 'SERWIS 24/7';

  @override
  String get homeUrgentHelp => 'Potrzebujesz pilnej pomocy?';

  @override
  String get homeSosMessage =>
      'Wyślij zgłoszenie SOS, a fachowcy w pobliżu odpowiedzą.';

  @override
  String get homeRequestDispatch => 'Zamów interwencję';

  @override
  String homeRatesFrom(String rate) {
    return 'Od $rate';
  }

  @override
  String get mainNavHome => 'Start';

  @override
  String get mainNavManage => 'Zarządzaj';

  @override
  String get mainNavPlanner => 'Planer';

  @override
  String get mainNavAgenda => 'Terminarz';

  @override
  String get mainNavActivity => 'Aktywność';

  @override
  String get mainNavChat => 'Czat';

  @override
  String get mainNavProfile => 'Profil';

  @override
  String get manageTitle => 'Zarządzaj';

  @override
  String get manageHoursTitle => 'Godziny pracy';

  @override
  String get manageHoursSubtitle => 'Kiedy klienci mogą Cię zarezerwować';

  @override
  String get manageOpens => 'Otwarcie';

  @override
  String get manageCloses => 'Zamknięcie';

  @override
  String get manageSaveHours => 'Zapisz godziny';

  @override
  String get manageZoneTitle => 'Obszar działania';

  @override
  String get manageZoneSubtitle => 'Jak daleko dojeżdżasz do zleceń';

  @override
  String manageDistanceKm(int km) {
    return '$km km';
  }

  @override
  String get manageSaveZone => 'Zapisz obszar';

  @override
  String get manageRouteTitle => 'Zlecenia na trasie';

  @override
  String get manageRouteSubtitle => 'Otrzymuj oferty zleceń na swojej trasie';

  @override
  String get manageRouteEnable => 'Włącz zlecenia na trasie';

  @override
  String get manageCategoriesTitle => 'Kategorie';

  @override
  String get manageCategoriesSubtitle => 'Branże, w których pracujesz';

  @override
  String get manageNoCategories => 'Brak dostępnych kategorii.';

  @override
  String get manageSaveCategories => 'Zapisz kategorie';

  @override
  String get manageServicesTitle => 'Usługi';

  @override
  String get manageServicesSubtitle => 'Usługi z cenami, które oferujesz';

  @override
  String get manageNoServices => 'Brak usług. Dodaj pierwszą usługę.';

  @override
  String get manageAddService => 'Dodaj usługę';

  @override
  String get manageEditService => 'Edytuj usługę';

  @override
  String get manageLevelRegular => 'Standardowa';

  @override
  String get manageLevelEmergency => 'Pilna';

  @override
  String get manageEdit => 'Edytuj';

  @override
  String get manageDelete => 'Usuń';

  @override
  String get manageDeleteServiceTitle => 'Usuń usługę';

  @override
  String manageDeleteServiceMessage(String name) {
    return 'Usunąć „$name” z Twoich usług?';
  }

  @override
  String get manageVerificationTitle => 'Weryfikacja';

  @override
  String get manageVerificationSubtitle => 'VAT i rejestracja w CBE';

  @override
  String get manageVatLabel => 'Numer VAT firmy';

  @override
  String get manageSaveVat => 'Zapisz VAT';

  @override
  String get manageCbeDocument => 'Dokument CBE';

  @override
  String get manageNoDocument => 'Nie przesłano dokumentu';

  @override
  String get manageUploadNew => 'Prześlij nowy';

  @override
  String get manageStatusVerified => 'Zweryfikowano';

  @override
  String get manageStatusBlocked => 'Zablokowano';

  @override
  String get manageStatusRejected => 'Odrzucono';

  @override
  String get manageStatusPending => 'Oczekuje';

  @override
  String get manageHoursInvalid =>
      'Godzina zamknięcia musi być późniejsza niż otwarcia.';

  @override
  String get manageHoursSaved => 'Godziny pracy zapisane';

  @override
  String get manageZoneSaved => 'Obszar działania zapisany';

  @override
  String get manageRouteSaved => 'Ustawienie zapisane';

  @override
  String get manageSelectCategory => 'Wybierz co najmniej jedną kategorię.';

  @override
  String get manageCategoriesSaved => 'Kategorie zapisane';

  @override
  String get manageServiceAdded => 'Usługa dodana';

  @override
  String get manageServiceUpdated => 'Usługa zaktualizowana';

  @override
  String get manageServiceRemoved => 'Usługa usunięta';

  @override
  String get manageVatRequired => 'Numer VAT firmy jest wymagany.';

  @override
  String get manageVatSaved => 'Numer VAT zapisany';

  @override
  String get manageFilePickerError => 'Nie można otworzyć wyboru plików.';

  @override
  String get manageCbeUploaded => 'Dokument CBE przesłany';

  @override
  String get manageFileReadError => 'Nie można odczytać wybranego pliku.';

  @override
  String get manageServiceName => 'Nazwa usługi';

  @override
  String get manageServiceNameHint => 'np. Serwis kotła';

  @override
  String get managePriceLabel => 'Cena (€)';

  @override
  String get managePrice => 'Cena';

  @override
  String get manageLevel => 'Poziom';

  @override
  String get manageSaveChanges => 'Zapisz zmiany';

  @override
  String get modelsRoleCustomer => 'Klient';

  @override
  String get modelsRoleTechnician => 'Technik';

  @override
  String get modelsRoleEmployee => 'Pracownik';

  @override
  String get modelsRoleCompanyAdmin => 'Administrator firmy';

  @override
  String get modelsRoleAdmin => 'Administrator';

  @override
  String get modelsJobAwaitingPayment => 'Oczekuje na płatność';

  @override
  String get modelsJobEscrowFunded => 'Depozyt wpłacony';

  @override
  String get modelsJobAssigned => 'Przypisane';

  @override
  String get modelsJobInProgress => 'W toku';

  @override
  String get modelsJobEvidenceSubmitted => 'Dowody przesłane';

  @override
  String get modelsJobCompleted => 'Zakończone';

  @override
  String get modelsJobPaidOut => 'Wypłacone';

  @override
  String get modelsJobDisputed => 'Sporne';

  @override
  String get modelsJobRefunded => 'Zwrócone';

  @override
  String get modelsJobCancelled => 'Anulowane';

  @override
  String get modelsQuotationAwaitingDecision => 'Oczekuje na decyzję';

  @override
  String get modelsQuotationAccepted => 'Zaakceptowana';

  @override
  String get modelsQuotationDeclined => 'Odrzucona';

  @override
  String get modelsQuotationWithdrawn => 'Wycofana';

  @override
  String get modelsAppealUnderReview => 'W trakcie weryfikacji';

  @override
  String get modelsAppealReviewRemoved => 'Opinia usunięta';

  @override
  String get modelsAppealDismissed => 'Odrzucone';

  @override
  String get modelsAssetDispatch => 'Zgłoszenie';

  @override
  String get modelsAssetAnnualRecurring => 'Coroczne';

  @override
  String get modelsPeriodMonth => 'miesiąc';

  @override
  String modelsPeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miesiąca',
      many: '$count miesięcy',
      few: '$count miesiące',
      one: '$count miesiąc',
    );
    return '$_temp0';
  }

  @override
  String get modelsArtisanCompany => 'Firma';

  @override
  String get notificationsTitle => 'Powiadomienia';

  @override
  String get notificationsMarkAllRead => 'Oznacz wszystkie jako przeczytane';

  @override
  String get notificationsEmptyTitle => 'Brak powiadomień';

  @override
  String get notificationsEmptyMessage =>
      'Tutaj pojawią się informacje o Twoich zleceniach i wiadomościach.';

  @override
  String get notificationsDelete => 'Usuń';

  @override
  String get opportunitiesHello => 'Cześć';

  @override
  String opportunitiesHelloName(String name) {
    return 'Cześć, $name';
  }

  @override
  String get opportunitiesSubtitle => 'Okazje na mojej trasie';

  @override
  String get opportunitiesNotifications => 'Powiadomienia';

  @override
  String get opportunitiesFilterAll => 'Wszystkie';

  @override
  String get opportunitiesAnnualRecurring => 'Coroczne';

  @override
  String get opportunitiesDispatch => 'Zgłoszenie';

  @override
  String get opportunitiesEmptyTitle => 'Brak okazji w tej chwili';

  @override
  String get opportunitiesEmptyMessage =>
      'Nowe zgłoszenia w pobliżu Twojej trasy pojawią się tutaj.';

  @override
  String get opportunitiesUrgencyLow => 'Niska';

  @override
  String get opportunitiesUrgencyMedium => 'Średnia';

  @override
  String get opportunitiesUrgencyHigh => 'Wysoka';

  @override
  String get plannerTitle => 'Planer';

  @override
  String get plannerAddAsset => 'Dodaj urządzenie';

  @override
  String get plannerEditAsset => 'Edytuj urządzenie';

  @override
  String get plannerEmptyTitle => 'Brak urządzeń';

  @override
  String get plannerEmptyMessage =>
      'Dodaj kocioł, dach lub inne urządzenie, aby planować przeglądy i otrzymywać wyceny.';

  @override
  String get plannerUncategorised => 'Bez kategorii';

  @override
  String get plannerUrgency => 'Pilność';

  @override
  String get plannerUrgencyHigh => 'Wysoka';

  @override
  String get plannerUrgencyMedium => 'Średnia';

  @override
  String get plannerUrgencyLow => 'Niska';

  @override
  String get plannerUrgencyHighTag => 'Wysoka pilność';

  @override
  String get plannerUrgencyMediumTag => 'Średnia pilność';

  @override
  String get plannerUrgencyLowTag => 'Niska pilność';

  @override
  String get plannerKindAnnualRecurring => 'Coroczne';

  @override
  String get plannerKindAnnual => 'Coroczne';

  @override
  String get plannerKindDispatch => 'Interwencja';

  @override
  String plannerOffersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wyceny',
      many: '$count wycen',
      few: '$count wyceny',
      one: '1 wycena',
    );
    return '$_temp0';
  }

  @override
  String get plannerAssetName => 'Nazwa urządzenia';

  @override
  String get plannerAssetNameRequired => 'Nazwa urządzenia jest wymagana';

  @override
  String get plannerAssetNameHint => 'np. Kocioł gazowy, Dach, Pompa ciepła';

  @override
  String get plannerType => 'Typ';

  @override
  String get plannerAnnualHelp =>
      'Coroczny przegląd: przypomnimy Tobie i wykonawcom przed terminem.';

  @override
  String get plannerDispatchHelp =>
      'Jednorazowe zlecenie: wykonawcy w pobliżu zostaną powiadomieni od razu.';

  @override
  String get plannerMonth => 'Miesiąc';

  @override
  String get plannerDay => 'Dzień';

  @override
  String get plannerChooseMonth => 'Wybierz miesiąc';

  @override
  String get plannerChooseDay => 'Wybierz dzień';

  @override
  String get plannerCategory => 'Kategoria';

  @override
  String get plannerChooseCategory => 'Wybierz kategorię';

  @override
  String get plannerCategoriesError => 'Nie udało się wczytać kategorii.';

  @override
  String get plannerRetry => 'Ponów';

  @override
  String get plannerDescription => 'Opis';

  @override
  String get plannerDescriptionHint =>
      'Marka, model, wiek, co trzeba zrobić...';

  @override
  String get plannerAddress => 'Adres';

  @override
  String get plannerAddressHint => 'Ulica, numer, kod pocztowy, miasto';

  @override
  String get plannerPhotos => 'Zdjęcia';

  @override
  String get plannerAddPhoto => 'Dodaj';

  @override
  String get plannerSaveChanges => 'Zapisz zmiany';

  @override
  String plannerMaxPhotos(int max) {
    return 'Możesz dodać maksymalnie $max zdjęć.';
  }

  @override
  String get plannerAssetUpdated => 'Urządzenie zaktualizowane.';

  @override
  String get plannerAssetAdded =>
      'Urządzenie dodane. Wykonawcy w pobliżu mogą teraz wysyłać wyceny.';

  @override
  String get plannerPaymentConfirming =>
      'Płatność otrzymana. Stripe ją potwierdza; zlecenie zaktualizuje się za chwilę.';

  @override
  String get plannerPaidMessage =>
      'Wycena zaakceptowana i opłacona. Pieniądze są trzymane w depozycie do czasu zatwierdzenia pracy.';

  @override
  String get plannerPaidTitle => 'Opłacono';

  @override
  String get plannerPaymentCancelled =>
      'Wycena zaakceptowana. Płatność anulowano; możesz zapłacić później w zakładce Aktywność.';

  @override
  String get plannerPaymentFailedMessage =>
      'Płatność nie powiodła się. Możesz spróbować ponownie w zakładce Aktywność.';

  @override
  String get plannerPaymentFailedTitle => 'Płatność nieudana';

  @override
  String get plannerNoConversation =>
      'Z tą wyceną nie jest powiązana żadna rozmowa.';

  @override
  String get plannerDeleteTitle => 'Usunąć urządzenie?';

  @override
  String plannerDeleteMessage(String name) {
    return '„$name” i otwarte zlecenia zostaną usunięte.';
  }

  @override
  String get plannerDelete => 'Usuń';

  @override
  String get plannerAssetDeleted => 'Urządzenie usunięte.';

  @override
  String get plannerEdit => 'Edytuj';

  @override
  String get plannerTargetDate => 'Planowana data';

  @override
  String get plannerEveryYearOn => 'Co roku';

  @override
  String get plannerStatus => 'Status';

  @override
  String get plannerStatusOpen => 'Otwarte';

  @override
  String get plannerStatusInProgress => 'W trakcie';

  @override
  String get plannerStatusClosed => 'Zamknięte';

  @override
  String get plannerOffers => 'Wyceny';

  @override
  String get plannerNoOffers =>
      'Brak wycen. Wykonawcy w pobliżu wkrótce prześlą wycenę.';

  @override
  String plannerLabour(String hours, String rate) {
    return 'Robocizna ($hours h × $rate)';
  }

  @override
  String get plannerParts => 'Części';

  @override
  String get plannerMaterials => 'Materiały';

  @override
  String get plannerSubtotal => 'Suma częściowa';

  @override
  String plannerVat(String rate) {
    return 'VAT $rate%';
  }

  @override
  String get plannerChat => 'Czat';

  @override
  String get plannerAcceptPay => 'Akceptuj i zapłać';

  @override
  String get plannerQuoteAwaiting => 'Oczekuje na decyzję';

  @override
  String get plannerQuoteAccepted => 'Zaakceptowana';

  @override
  String get plannerQuoteDeclined => 'Odrzucona';

  @override
  String get plannerQuoteWithdrawn => 'Wycofana';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileMenuEditProfile => 'Edytuj profil';

  @override
  String get profileMenuPassword => 'Hasło';

  @override
  String get profileMenuMyRating => 'Moja ocena';

  @override
  String get profileMenuSubscription => 'Subskrypcja';

  @override
  String get profileMenuPayoutHistory => 'Historia wypłat';

  @override
  String get profileMenuRegionalSubsidy => 'Dotacje regionalne';

  @override
  String get profileMenuPrivacy => 'Prywatność i zasady';

  @override
  String get profileMenuSupport => 'Kontakt z pomocą';

  @override
  String get profileSupportEmailSubject => 'Pomoc Belwork';

  @override
  String get profileMenuDeleteAccount => 'Usuń konto';

  @override
  String get profileLogOut => 'Wyloguj się';

  @override
  String get profileLogOutConfirm => 'Czy na pewno chcesz się wylogować?';

  @override
  String get profileDeleteDialogTitle => 'Usunąć konto?';

  @override
  String get profileDeleteDialogMessage =>
      'Tej operacji nie można cofnąć. Twoje konto i dane osobowe zostaną trwale usunięte.';

  @override
  String get profileDeleteConfirmButton => 'Usuń';

  @override
  String get profileDeleteSuccess => 'Twoje konto zostało usunięte';

  @override
  String get profileDeleteBeforeContinue => 'Zanim przejdziesz dalej';

  @override
  String get profileDeleteWarningProfile =>
      'Twój profil, zdjęcia i dane osobowe zostaną trwale usunięte.';

  @override
  String get profileDeleteWarningHistory =>
      'Historia zleceń, wyceny i wiadomości nie będą już dostępne.';

  @override
  String get profileDeleteWarningSubscription =>
      'Każda aktywna subskrypcja zostanie anulowana.';

  @override
  String get profileDeleteWarningPending =>
      'Oczekujące wypłaty lub otwarte zlecenia mogą uniemożliwić usunięcie do czasu ich rozliczenia.';

  @override
  String get profileDeleteWarningUndone => 'Tej czynności nie można cofnąć.';

  @override
  String profileDeleteTypeToConfirm(String word) {
    return 'Wpisz $word, aby potwierdzić';
  }

  @override
  String get profileDeleteMyAccount => 'Usuń moje konto';

  @override
  String get profilePayoutSetupFailed =>
      'Nie udało się rozpocząć konfiguracji wypłat. Spróbuj ponownie.';

  @override
  String get profileWithdrawTitle => 'Wypłać zarobki';

  @override
  String profileWithdrawMessage(String amount) {
    return 'Przelać $amount na Twoje konto do wypłat?';
  }

  @override
  String get profileWithdrawConfirm => 'Wypłać';

  @override
  String get profileWithdrawSuccess => 'Zlecono wypłatę';

  @override
  String profileWithdrawAmount(String amount) {
    return 'Wypłać $amount';
  }

  @override
  String get profilePayouts => 'Wypłaty';

  @override
  String get profilePayoutsEmptyTitle => 'Brak wypłat';

  @override
  String get profilePayoutsEmptyMessage => 'Tutaj pojawią się Twoje wypłaty.';

  @override
  String get profileNetEarning => 'Zarobek netto';

  @override
  String get profilePending => 'Oczekujące';

  @override
  String profilePaidJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opłaconego zlecenia',
      many: '$count opłaconych zleceń',
      few: '$count opłacone zlecenia',
      one: '$count opłacone zlecenie',
    );
    return '$_temp0';
  }

  @override
  String profilePendingJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oczekującego zlecenia',
      many: '$count oczekujących zleceń',
      few: '$count oczekujące zlecenia',
      one: '$count oczekujące zlecenie',
    );
    return '$_temp0';
  }

  @override
  String get profilePayoutFinishSetup =>
      'Dokończ konfigurację konta do wypłat, aby otrzymywać zarobki.';

  @override
  String get profilePayoutStartSetup =>
      'Skonfiguruj konto do wypłat, aby otrzymywać zarobki.';

  @override
  String get profileSetUpPayouts => 'Skonfiguruj wypłaty';

  @override
  String get profileMethodStandard => 'Standardowa';

  @override
  String get profileMethodInstant => 'Natychmiastowa';

  @override
  String get profileStatusActive => 'Aktywna';

  @override
  String get profileStatusTrialing => 'Okres próbny';

  @override
  String get profileStatusPastDue => 'Zaległa';

  @override
  String get profileStatusCanceled => 'Anulowana';

  @override
  String get profileStatusIncomplete => 'Niekompletna';

  @override
  String get profileStatusUnpaid => 'Nieopłacona';

  @override
  String get profileStatusPaid => 'Wypłacona';

  @override
  String get profileStatusInTransit => 'W drodze';

  @override
  String get profileStatusFailed => 'Nieudana';

  @override
  String get profileStatusProcessing => 'Przetwarzanie';

  @override
  String get profileStatusCompleted => 'Zakończona';

  @override
  String get profileStatusSucceeded => 'Udana';

  @override
  String profileMaxChars(int max) {
    return 'Użyj maksymalnie $max znaków';
  }

  @override
  String get profilePhotoUpdated => 'Zdjęcie profilowe zaktualizowane';

  @override
  String get profilePhotoUploadFailed =>
      'Nie udało się przesłać zdjęcia. Spróbuj ponownie.';

  @override
  String get profileUpdated => 'Profil zaktualizowany';

  @override
  String get profileTakePhoto => 'Zrób zdjęcie';

  @override
  String get profileChooseFromGallery => 'Wybierz z galerii';

  @override
  String get profileFullName => 'Imię i nazwisko';

  @override
  String get profileFullNameHint => 'Twoje imię i nazwisko';

  @override
  String get profilePhone => 'Telefon';

  @override
  String get profileAddress => 'Adres';

  @override
  String get profileAddressHint => 'Ulica, numer, miasto';

  @override
  String get profileBio => 'O mnie';

  @override
  String get profileBioHint => 'Napisz kilka słów o sobie';

  @override
  String get profileSaveChanges => 'Zapisz zmiany';

  @override
  String get profileChooseReason => 'Wybierz powód';

  @override
  String get profileAppealSubmitted => 'Twoje odwołanie zostało wysłane';

  @override
  String get profileAppealReview => 'Odwołaj się od opinii';

  @override
  String get profileAppealSheetSubtitle =>
      'Napisz, dlaczego nasz zespół powinien sprawdzić tę opinię.';

  @override
  String get profileReason => 'Powód';

  @override
  String get profileDescriptionOptional => 'Opis (opcjonalnie)';

  @override
  String get profileDescriptionHint => 'Dodaj szczegóły dla moderatora';

  @override
  String get profileSubmitAppeal => 'Wyślij odwołanie';

  @override
  String get profileAppeals => 'Odwołania';

  @override
  String get profileAppealAction => 'Odwołaj się';

  @override
  String profileAppealStatusChip(String status) {
    return 'Odwołanie: $status';
  }

  @override
  String profileReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opinii',
      many: '$count opinii',
      few: '$count opinie',
      one: '$count opinia',
    );
    return '$_temp0';
  }

  @override
  String get profileReviewsEmptyTitle => 'Brak opinii';

  @override
  String get profileReviewsEmptyMessage =>
      'Tutaj pojawią się opinie z zakończonych zleceń.';

  @override
  String get profileAppealStatusOpen => 'W trakcie rozpatrywania';

  @override
  String get profileAppealStatusRemoved => 'Opinia usunięta';

  @override
  String get profileAppealStatusDismissed => 'Odrzucone';

  @override
  String get profileReasonFalseReview => 'Fałszywa opinia';

  @override
  String get profileReasonAbuse => 'Nadużycie';

  @override
  String get profileReasonOffTopic => 'Nie na temat';

  @override
  String get profileReasonMisleading => 'Wprowadzająca w błąd';

  @override
  String get profileReasonPolicyViolation => 'Naruszenie zasad';

  @override
  String get profileReasonSpam => 'Spam';

  @override
  String get profileReasonMistake => 'Pomyłka';

  @override
  String get profileReasonOther => 'Inne';

  @override
  String get profileAppealStatusTitle => 'Status odwołań';

  @override
  String get profileAppealsEmptyTitle => 'Brak odwołań';

  @override
  String get profileAppealsEmptyMessage =>
      'Tutaj pojawią się Twoje odwołania od opinii.';

  @override
  String get profileReviewLabel => 'Opinia';

  @override
  String profileReviewWithCode(String code) {
    return 'Opinia $code';
  }

  @override
  String get profileCurrentPasswordRequired => 'Obecne hasło jest wymagane';

  @override
  String get profilePasswordSameAsCurrent => 'Wybierz hasło inne niż obecne';

  @override
  String get profilePasswordChanged => 'Twoje hasło zostało zmienione';

  @override
  String get profileTempPasswordNotice =>
      'Zalogowano się hasłem tymczasowym. Aby kontynuować, wybierz nowe hasło. Jako obecne hasło wpisz hasło tymczasowe.';

  @override
  String get profileCurrentPassword => 'Obecne hasło';

  @override
  String get profileCurrentPasswordHint => 'Wpisz obecne hasło';

  @override
  String get profileNewPassword => 'Nowe hasło';

  @override
  String get profileNewPasswordHint => 'Co najmniej 8 znaków';

  @override
  String get profileConfirmNewPassword => 'Potwierdź nowe hasło';

  @override
  String get profileConfirmNewPasswordHint => 'Powtórz nowe hasło';

  @override
  String get profileUpdatePassword => 'Zaktualizuj hasło';

  @override
  String get profileNoPolicy => 'Nie opublikowano jeszcze zasad';

  @override
  String get profilePrivacyPolicy => 'Polityka prywatności';

  @override
  String profileLastUpdated(String date) {
    return 'Ostatnia aktualizacja: $date';
  }

  @override
  String get profileRegionAll => 'Wszystkie';

  @override
  String get profileRegionBrussels => 'Bruksela';

  @override
  String get profileRegionFlanders => 'Flandria';

  @override
  String get profileRegionWallonia => 'Walonia';

  @override
  String get profileSubsidiesEmptyTitle => 'Nie znaleziono dotacji';

  @override
  String get profileSubsidiesEmptyMessage => 'Wybierz inny region.';

  @override
  String profileUpTo(String amount) {
    return 'Do $amount';
  }

  @override
  String get profileLearnMore => 'Dowiedz się więcej';

  @override
  String profileSubscribedTo(String name) {
    return 'Subskrybujesz teraz plan $name';
  }

  @override
  String get profilePaymentCancelled => 'Płatność anulowana';

  @override
  String get profilePaymentFailed =>
      'Płatność nie powiodła się. Spróbuj ponownie.';

  @override
  String get profileCancelSubscription => 'Anuluj subskrypcję';

  @override
  String get profileCancelSubscriptionMessage =>
      'Plan pozostanie aktywny do końca bieżącego okresu, a potem nie zostanie odnowiony.';

  @override
  String get profileKeepPlan => 'Zachowaj plan';

  @override
  String get profileSubscriptionEnding =>
      'Subskrypcja zakończy się z końcem okresu';

  @override
  String get profileSubscriptionsUnavailable =>
      'Subskrypcje są obecnie niedostępne. Wszystkie funkcje są bezpłatne.';

  @override
  String get profilePlans => 'Plany';

  @override
  String get profileNoPlans => 'Brak dostępnych planów.';

  @override
  String get profileCurrentPlan => 'Obecny plan';

  @override
  String get profilePlanPremium => 'Premium';

  @override
  String get profilePlanFree => 'Bezpłatny';

  @override
  String profileEndsOn(String date) {
    return 'Kończy się $date (bez odnowienia)';
  }

  @override
  String profileRenewsOn(String date) {
    return 'Odnowienie $date';
  }

  @override
  String profileUpToAssets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Do $count urządzenia',
      many: 'Do $count urządzeń',
      few: 'Do $count urządzeń',
      one: 'Do $count urządzenia',
    );
    return '$_temp0';
  }

  @override
  String profileMessagesPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wiadomości dziennie',
      many: '$count wiadomości dziennie',
      few: '$count wiadomości dziennie',
      one: '$count wiadomość dziennie',
    );
    return '$_temp0';
  }

  @override
  String get profileStatusCurrent => 'Obecny';

  @override
  String get profileSubscribe => 'Subskrybuj';

  @override
  String get profilePeriodMonth => 'miesiąc';

  @override
  String profilePeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miesiąca',
      many: '$count miesięcy',
      few: '$count miesiące',
      one: '$count miesiąc',
    );
    return '$_temp0';
  }

  @override
  String get splashTagline => 'Łączymy umiejętności, budujemy zaufanie';
}
