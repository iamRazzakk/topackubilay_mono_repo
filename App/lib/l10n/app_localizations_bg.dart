// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get activityTitle => 'Активност';

  @override
  String get activityFilterAll => 'Всички';

  @override
  String get activityFilterAwaitingPayment => 'Очаква плащане';

  @override
  String get activityFilterInProgress => 'В процес';

  @override
  String get activityFilterCompleted => 'Завършени';

  @override
  String get activityEmptyTitle => 'Все още няма поръчки';

  @override
  String get activityEmptyMessage =>
      'Приемете оферта от изпълнител и поръчките ви ще се появят тук.';

  @override
  String get activityProvider => 'Изпълнител';

  @override
  String get activityPayNow => 'Плати сега';

  @override
  String get activityPaymentProcessingMessage =>
      'Плащането е получено. Stripe го потвърждава; поръчката ще се обнови след малко.';

  @override
  String get activityPaymentProcessingTitle => 'Обработва се';

  @override
  String get activityPaymentPaidMessage =>
      'Плащането е получено. Парите се пазят сигурно в ескроу.';

  @override
  String get activityPaymentPaidTitle => 'Платено';

  @override
  String get activityPaymentCancelled =>
      'Плащането е отменено. Можете да платите по-късно от „Активност“.';

  @override
  String get activityPaymentFailedMessage =>
      'Плащането не бе успешно. Опитайте отново.';

  @override
  String get activityPaymentFailedTitle => 'Неуспешно плащане';

  @override
  String get activityJobNotFound => 'Тази поръчка не бе намерена.';

  @override
  String get activityValidateDialogTitle =>
      'Потвърждавате ли и освобождавате плащането?';

  @override
  String get activityValidateDialogMessage =>
      'Парите в ескроу ще бъдат освободени за изпълнителя. Това не може да бъде отменено.';

  @override
  String get activityReleasePayment => 'Освободи плащането';

  @override
  String get activityWorkValidated =>
      'Работата е потвърдена. Плащането е освободено за изпълнителя.';

  @override
  String get activityRevisionDialogTitle => 'Поискайте корекция';

  @override
  String get activityRevisionDialogHint =>
      'Обяснете какво още трябва да се направи';

  @override
  String get activitySend => 'Изпрати';

  @override
  String get activityRevisionRequested =>
      'Корекцията е поискана. Изпълнителят е уведомен.';

  @override
  String get activityDisputeDialogTitle => 'Открийте спор';

  @override
  String get activityDisputeDialogHint => 'Опишете проблема (поне 3 знака)';

  @override
  String get activityOpenDispute => 'Открий спор';

  @override
  String get activityDisputeTooShort =>
      'Моля, опишете проблема с поне 3 знака.';

  @override
  String get activityDisputeOpened =>
      'Спорът е открит. Нашият екип ще го прегледа и ще се свърже с вас.';

  @override
  String get activityCancelDialogTitle => 'Да се отмени ли поръчката?';

  @override
  String get activityCancelDialogMessage =>
      'Поръчката ще бъде отменена и изпълнителят уведомен. Това не може да бъде отменено.';

  @override
  String get activityCancelJob => 'Отмени поръчката';

  @override
  String get activityKeep => 'Запази';

  @override
  String get activityJobCancelled => 'Поръчката е отменена.';

  @override
  String get activityInvoiceOpenFailed => 'Фактурата не може да бъде отворена.';

  @override
  String get activityReviewThanks => 'Благодарим за отзива!';

  @override
  String get activityTaskEvidenceTitle => 'Доказателства за работата';

  @override
  String get activityEvidence => 'Доказателства';

  @override
  String get activityNoEvidence => 'Все още няма изпратени доказателства.';

  @override
  String get activityWorkSummary => 'Обобщение на работата';

  @override
  String get activityNoSummary => 'Няма предоставено обобщение.';

  @override
  String get activityNote => 'Бележка';

  @override
  String activitySubmittedAt(String date) {
    return 'Изпратено на $date';
  }

  @override
  String get activityRevisionHistory => 'История на корекциите';

  @override
  String get activityValidateButton => 'Потвърди и освободи плащането';

  @override
  String get activityRequestRevision => 'Поискай корекция';

  @override
  String get activityWorkDetailsTitle => 'Подробности за поръчката';

  @override
  String get activityAmount => 'Сума';

  @override
  String get activitySubtotal => 'Междинна сума';

  @override
  String get activityVat => 'ДДС';

  @override
  String get activityTotal => 'Общо';

  @override
  String get activityEscrowTracker => 'Проследяване на ескроу';

  @override
  String activityPayAmount(String amount) {
    return 'Плати $amount';
  }

  @override
  String get activityReviewEvidence => 'Прегледай доказателствата';

  @override
  String get activityLeaveReview => 'Оставете отзив';

  @override
  String get activityDownloadInvoice => 'Изтегли фактурата';

  @override
  String get activityOpenChat => 'Отвори чата';

  @override
  String get activityCategory => 'Категория';

  @override
  String get activityAddress => 'Адрес';

  @override
  String get activityScheduled => 'Насрочено';

  @override
  String get activityCreated => 'Създадена';

  @override
  String get activityCompletedOn => 'Завършена';

  @override
  String activityStepOf(int step, int total, String label) {
    return 'Стъпка $step от $total · $label';
  }

  @override
  String get activityStatusAwaitingPayment => 'Очаква плащане';

  @override
  String get activityStatusEscrowFunded => 'Ескроу захранен';

  @override
  String get activityStatusAssigned => 'Възложена';

  @override
  String get activityStatusInProgress => 'В процес';

  @override
  String get activityStatusEvidenceSubmitted => 'Доказателствата са изпратени';

  @override
  String get activityStatusCompleted => 'Завършена';

  @override
  String get activityStatusPaidOut => 'Изплатена';

  @override
  String get activityStatusDisputed => 'Оспорена';

  @override
  String get activityStatusRefunded => 'Възстановена';

  @override
  String get activityStatusCancelled => 'Отменена';

  @override
  String get activityRateTitle => 'Оценете работата';

  @override
  String get activityChooseRating => 'Изберете оценка';

  @override
  String get activityReviewHint =>
      'Разкажете на другите за опита си (по избор)';

  @override
  String get activitySubmit => 'Изпрати';

  @override
  String get agendaTitlePlanner => 'Планер';

  @override
  String get agendaTitleAssigned => 'Възложени поръчки';

  @override
  String get agendaSegmentUpcoming => 'Предстоящи';

  @override
  String get agendaSegmentInProgress => 'В процес';

  @override
  String get agendaSegmentReview => 'За преглед';

  @override
  String get agendaSegmentDone => 'Завършени';

  @override
  String get agendaEmptyUpcoming => 'Няма предстоящи поръчки';

  @override
  String get agendaEmptyInProgress => 'Няма поръчки в процес';

  @override
  String get agendaEmptyReview => 'Няма поръчки за преглед';

  @override
  String get agendaEmptyDone => 'Няма завършени поръчки';

  @override
  String get agendaEmptyMessage =>
      'Поръчките ще се появят тук, когато достигнат този етап.';

  @override
  String get agendaStartJob => 'Започни поръчката';

  @override
  String agendaStartJobMessage(String title) {
    return 'Да започне ли „$title“ сега? Клиентът ще бъде уведомен, че работата е започнала.';
  }

  @override
  String get agendaStart => 'Започни';

  @override
  String get agendaJobStarted => 'Поръчката започна';

  @override
  String get agendaMap => 'Карта';

  @override
  String get agendaChat => 'Чат';

  @override
  String get agendaSubmitEvidence => 'Изпрати доказателства';

  @override
  String get agendaJobNotFound => 'Тази поръчка не е намерена.';

  @override
  String agendaMaxPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Можете да добавите до $count снимки.',
      one: 'Можете да добавите до $count снимка.',
    );
    return '$_temp0';
  }

  @override
  String get agendaWaitUploads =>
      'Изчакайте, докато всички снимки бъдат качени.';

  @override
  String get agendaUploadsFailed =>
      'Някои снимки не бяха качени. Докоснете ги, за да опитате отново, или ги премахнете.';

  @override
  String get agendaEvidenceSubmitted =>
      'Доказателствата са изпратени. Клиентът ще прегледа работата ви.';

  @override
  String get agendaEvidenceTitle => 'Доказателства за работа';

  @override
  String get agendaEvidenceLocked =>
      'Доказателства могат да се изпращат само докато поръчката е в процес.';

  @override
  String get agendaRevisionRequests => 'Заявки за корекции';

  @override
  String get agendaSubmittedReport => 'Изпратен отчет';

  @override
  String get agendaSummary => 'Обобщение';

  @override
  String get agendaNote => 'Бележка';

  @override
  String get agendaFormTitle => 'Завърши задачата и изпрати доказателства';

  @override
  String get agendaSummaryHint => 'Какво беше направено?';

  @override
  String get agendaNoteOptional => 'Бележка (по избор)';

  @override
  String get agendaNoteHint => 'Какво трябва да знае клиентът';

  @override
  String get agendaPhotos => 'Снимки';

  @override
  String agendaUploadingProgress(int uploading, int total) {
    return 'Качване на $uploading от $total…';
  }

  @override
  String get agendaSaveReport => 'Запази отчета';

  @override
  String get agendaAddPhoto => 'Добави';

  @override
  String get agendaTakePhoto => 'Направи снимка';

  @override
  String get agendaChooseGallery => 'Избери от галерията';

  @override
  String get artisanTitle => 'Майстори';

  @override
  String get artisanFilterAll => 'Всички';

  @override
  String get artisanFilterTechnicians => 'Техници';

  @override
  String get artisanFilterCompanies => 'Фирми';

  @override
  String get artisanEmptyTitle => 'Няма намерени майстори';

  @override
  String get artisanEmptyMessage =>
      'Тук все още няма налични техници или фирми.';

  @override
  String get artisanChat => 'Чат';

  @override
  String artisanJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count поръчки',
      one: '1 поръчка',
    );
    return '$_temp0';
  }

  @override
  String artisanCategoryCompany(String category) {
    return '$category · Фирма';
  }

  @override
  String artisanPriceFrom(String price) {
    return 'От $price';
  }

  @override
  String get artisanCompany => 'Фирма';

  @override
  String get artisanTechnician => 'Техник';

  @override
  String get artisanChatRequestQuote => 'Чат и заявка за оферта';

  @override
  String get artisanNoProjects => 'Все още няма проекти';

  @override
  String get artisanNoReviews => 'Все още няма отзиви';

  @override
  String get artisanHoursAlways => 'Винаги';

  @override
  String get artisanInQueue => 'На опашка';

  @override
  String get artisanProjectsDone => 'Завършени проекти';

  @override
  String get artisanOpenHours => 'Работно време';

  @override
  String get artisanPriceFromLabel => 'Цена от';

  @override
  String get artisanDispatchZone => 'Зона на обслужване';

  @override
  String get artisanDistance => 'Разстояние';

  @override
  String get artisanPhone => 'Телефон';

  @override
  String get artisanEmail => 'Имейл';

  @override
  String get artisanTabServices => 'Услуги';

  @override
  String get artisanTabOldProjects => 'Предишни проекти';

  @override
  String get artisanTabReviews => 'Отзиви';

  @override
  String get artisanNoServices => 'Няма посочени услуги';

  @override
  String get artisanEmergency => 'Спешна';

  @override
  String get artisanRegular => 'Стандартна';

  @override
  String get artisanFromLower => 'от';

  @override
  String artisanCompletedOn(String date) {
    return 'Завършен на $date';
  }

  @override
  String get artisanViewDetails => 'Виж детайли';

  @override
  String get artisanProjectDetails => 'Детайли за проекта';

  @override
  String get artisanProjectNotFound => 'Проектът не е намерен';

  @override
  String get artisanProjectUnavailable => 'Този проект вече не е наличен.';

  @override
  String get artisanStart => 'Начало';

  @override
  String get artisanEnd => 'Край';

  @override
  String get artisanCustomerReview => 'Отзив на клиента';

  @override
  String get artisanStatusCompleted => 'Завършен';

  @override
  String get artisanStatusPaidOut => 'Изплатен';

  @override
  String get artisanProfileUnavailable => 'Този профил не е наличен.';

  @override
  String get artisanClose => 'Затвори';

  @override
  String get authChooseRoleTitle => 'Изберете своята роля';

  @override
  String get authChooseRoleSubtitle => 'Как ще използвате Belwork?';

  @override
  String get authRoleCustomer => 'Клиент';

  @override
  String get authRoleCustomerSubtitle => 'Намерете надеждни майстори';

  @override
  String get authRoleTechnician => 'Техник';

  @override
  String get authRoleTechnicianSubtitle => 'Поръчки близо до вас';

  @override
  String get authForgotPasswordTitle => 'Забравена парола?';

  @override
  String get authForgotPasswordSubtitle =>
      'Въведете имейла си и ще ви изпратим 6-цифрен код.';

  @override
  String get authEmail => 'Имейл';

  @override
  String get authSendCode => 'Изпрати код';

  @override
  String get authLoginTitle => 'Добре дошли отново';

  @override
  String get authLoginSubtitle => 'Влезте, за да продължите';

  @override
  String get authPassword => 'Парола';

  @override
  String get authRememberMe => 'Запомни ме';

  @override
  String get authSignIn => 'Вход';

  @override
  String get authNoAccount => 'Нямате акаунт?';

  @override
  String get authSignUp => 'Регистрация';

  @override
  String get authPrivacyPolicies => 'Поверителност и правила';

  @override
  String get authResetPasswordTitle => 'Нулиране на паролата';

  @override
  String authResetPasswordSubtitle(String email) {
    return 'Въведете кода, изпратен на $email, и изберете нова парола.';
  }

  @override
  String get authVerificationCode => 'Код за потвърждение';

  @override
  String get authNewPassword => 'Нова парола';

  @override
  String get authConfirmNewPassword => 'Потвърдете новата парола';

  @override
  String authResendCodeIn(int seconds) {
    return 'Повторно изпращане след $seconds сек.';
  }

  @override
  String get authResendCode => 'Изпрати кода отново';

  @override
  String get authApplicationRejected => 'Кандидатурата е отхвърлена';

  @override
  String get authAccountUnderReview => 'Акаунтът се преглежда';

  @override
  String get authApplicationNotApproved =>
      'Кандидатурата ви за техник не беше одобрена.';

  @override
  String authUnderReviewMessage(String name) {
    return 'Благодарим за регистрацията, $name! Нашият екип проверява вашия ДДС номер и документа от CBE. Можете да използвате Belwork веднага щом акаунтът ви бъде одобрен.';
  }

  @override
  String authRejectionReason(String reason) {
    return 'Причина: $reason';
  }

  @override
  String get authCheckStatus => 'Провери статуса';

  @override
  String get authLogOut => 'Изход';

  @override
  String get authRegisterTitle => 'Създаване на акаунт';

  @override
  String get authRegisterTechnicianSubtitle =>
      'Акаунт на техник — преглежда се от нашия екип преди активиране';

  @override
  String get authRegisterCustomerSubtitle => 'Клиентски акаунт';

  @override
  String get authCorporateEmail => 'Служебен имейл';

  @override
  String get authFullName => 'Пълно име';

  @override
  String get authFullNameHint => 'Иван Петров';

  @override
  String get authCorporateVat => 'ДДС номер на фирмата';

  @override
  String get authCbeRequirement => 'Изискване за сигурност от CBE';

  @override
  String get authCbeUpload =>
      'Качете документ от CBE (PDF или изображение, макс. 10 MB)';

  @override
  String get authCbeRequired => 'Документът от CBE е задължителен';

  @override
  String get authPasswordHint => 'Поне 8 символа';

  @override
  String get authConfirmPassword => 'Потвърдете паролата';

  @override
  String get authConfirmPasswordHint => 'Повторете паролата';

  @override
  String get authCreateAccountButton => 'Създай акаунт';

  @override
  String get authHaveAccount => 'Вече имате акаунт?';

  @override
  String get authCodeResent => 'Нов код беше изпратен на вашия имейл.';

  @override
  String get authPasswordUpdated =>
      'Паролата е обновена. Влезте с новата си парола.';

  @override
  String get authAccountApproved => 'Акаунтът ви е одобрен. Добре дошли!';

  @override
  String get authApplicationRejectedInfo => 'Кандидатурата ви беше отхвърлена.';

  @override
  String get authStillUnderReview => 'Акаунтът ви все още се преглежда.';

  @override
  String get authFileReadError =>
      'Файлът не може да бъде прочетен. Опитайте с друг.';

  @override
  String get authFileTooLarge => 'Файлът е твърде голям (макс. 10 MB).';

  @override
  String authCbeUploadFailed(String error) {
    return 'Акаунтът е създаден, но документът от CBE не можа да бъде качен: $error';
  }

  @override
  String get chatMessagesTitle => 'Съобщения';

  @override
  String get chatListEmptyTitle => 'Все още няма разговори';

  @override
  String get chatListEmptyMessage =>
      'Тук ще се появят разговорите ви с клиенти и техници.';

  @override
  String get chatTyping => 'пише…';

  @override
  String get chatConversationFallback => 'Разговор';

  @override
  String get chatNoMessagesYet => 'Все още няма съобщения';

  @override
  String get chatEmptyMessage => 'Поздравете, за да започнете разговора.';

  @override
  String get chatAttachment => 'Прикачен файл';

  @override
  String get chatPhoto => 'Снимка';

  @override
  String chatPreviewQuotation(String title) {
    return 'Оферта: $title';
  }

  @override
  String get chatPhotoLibrary => 'Галерия';

  @override
  String get chatTakePhoto => 'Направете снимка';

  @override
  String get chatAttachPhoto => 'Прикачи снимка';

  @override
  String get chatSendQuotation => 'Изпрати оферта';

  @override
  String get chatMessageHint => 'Напишете съобщение…';

  @override
  String get chatFileCannotOpen => 'Този файл не може да бъде отворен.';

  @override
  String get chatPaymentConfirming =>
      'Плащането е получено. Stripe го потвърждава; поръчката ви ще се обнови след малко.';

  @override
  String get chatPaymentBooked =>
      'Плащането е получено. Поръчката ви е запазена.';

  @override
  String get chatQuotationAcceptedPayLater =>
      'Офертата е приета. Можете да завършите плащането от активността си.';

  @override
  String get chatPaymentFailed =>
      'Плащането не бе успешно. Опитайте отново от активността си.';

  @override
  String get chatDeclineTitle => 'Да се откаже ли офертата?';

  @override
  String chatDeclineMessage(String title) {
    return 'Техникът ще бъде уведомен, че сте отказали „$title“.';
  }

  @override
  String get chatDecline => 'Откажи';

  @override
  String get chatQuotationDeclined => 'Офертата е отказана.';

  @override
  String get chatWithdrawTitle => 'Да се оттегли ли офертата?';

  @override
  String chatWithdrawMessage(String title) {
    return 'Клиентът вече няма да може да приеме „$title“.';
  }

  @override
  String get chatWithdraw => 'Оттегли';

  @override
  String get chatQuotationWithdrawn => 'Офертата е оттеглена.';

  @override
  String get chatQuotationSent => 'Офертата е изпратена.';

  @override
  String get chatTitleRequired => 'Заглавието е задължително';

  @override
  String get chatHoursRequired => 'Часовете труд са задължителни';

  @override
  String get chatHoursMin => 'Часовете труд трябва да са поне 0,25';

  @override
  String get chatRateRequired => 'Почасовата ставка е задължителна';

  @override
  String get chatRateMin => 'Почасовата ставка трябва да е поне 0';

  @override
  String get chatAmountMin => 'Сумата трябва да е поне 0';

  @override
  String get chatEnterNumber => 'Въведете число';

  @override
  String chatLabourLine(String hours, String rate) {
    return 'Труд ($hours ч × $rate)';
  }

  @override
  String get chatLabour => 'Труд';

  @override
  String get chatParts => 'Части';

  @override
  String get chatMaterial => 'Материали';

  @override
  String get chatSubtotal => 'Междинна сума';

  @override
  String chatVatRate(String rate) {
    return 'ДДС $rate%';
  }

  @override
  String get chatVat => 'ДДС';

  @override
  String chatPercent(int rate) {
    return '$rate%';
  }

  @override
  String get chatTotal => 'Общо';

  @override
  String get chatAcceptAndPay => 'Приеми и плати';

  @override
  String get chatStatusSent => 'Очаква решение';

  @override
  String get chatStatusAccepted => 'Приета';

  @override
  String get chatStatusDeclined => 'Отказана';

  @override
  String get chatStatusWithdrawn => 'Оттеглена';

  @override
  String get chatQuoteTitleLabel => 'Заглавие';

  @override
  String get chatQuoteTitleHint => 'напр. Ремонт на бойлер';

  @override
  String get chatQuoteDescriptionLabel => 'Описание (по избор)';

  @override
  String get chatQuoteDescriptionHint => 'Какво включва работата';

  @override
  String get chatQuoteHoursLabel => 'Часове труд';

  @override
  String get chatQuoteRateLabel => 'Почасова ставка (€)';

  @override
  String get chatQuotePartsLabel => 'Части (€)';

  @override
  String get chatQuoteMaterialLabel => 'Материали (€)';

  @override
  String get chatQuoteFinalTotalNote =>
      'Крайната сума се изчислява от Belwork при изпращане на офертата.';

  @override
  String get chatCloseImage => 'Затвори';

  @override
  String get commonContinue => 'Продължи';

  @override
  String get commonCancel => 'Отказ';

  @override
  String get commonSave => 'Запази';

  @override
  String get commonRetry => 'Опитай отново';

  @override
  String get commonOk => 'OK';

  @override
  String get commonDismiss => 'Затвори';

  @override
  String get languageTitle => 'Изберете език';

  @override
  String get languageSubtitle =>
      'Можете да го промените по-късно в профила си.';

  @override
  String get languageMenu => 'Език';

  @override
  String get languageSaved => 'Езикът е обновен';

  @override
  String get coreAppTagline => 'Свързваме умения, изграждаме доверие';

  @override
  String get coreGenericError => 'Нещо се обърка. Моля, опитайте отново.';

  @override
  String get coreNoInternet =>
      'Няма интернет връзка. Проверете мрежата си и опитайте отново.';

  @override
  String get coreSessionExpired => 'Сесията ви изтече. Моля, влезте отново.';

  @override
  String get coreRetry => 'Опитай отново';

  @override
  String get coreGoHome => 'Към началото';

  @override
  String get coreSubmit => 'Изпрати';

  @override
  String get coreSeeAll => 'Виж всички';

  @override
  String get coreConfirm => 'Потвърди';

  @override
  String get coreAppealFalseReview => 'Фалшив отзив';

  @override
  String get coreAppealAbuse => 'Злоупотреба';

  @override
  String get coreAppealOffTopic => 'Извън темата';

  @override
  String get coreAppealMisleading => 'Подвеждащ';

  @override
  String get coreAppealPolicyViolation => 'Нарушение на правилата';

  @override
  String get coreAppealSpam => 'Спам';

  @override
  String get coreAppealMistake => 'Грешка';

  @override
  String get coreAppealOther => 'Друго';

  @override
  String get coreNoConnectionTitle => 'Няма връзка';

  @override
  String get coreErrorNoInternetTitle => 'Няма интернет връзка';

  @override
  String get coreErrorTitle => 'Нещо се обърка';

  @override
  String get coreEmptyTitle => 'Все още няма нищо';

  @override
  String get coreFieldRequired => 'Това поле е задължително';

  @override
  String coreValidationLabelRequired(String label) {
    return '$label: задължително поле';
  }

  @override
  String get coreValidationEmailRequired => 'Имейлът е задължителен';

  @override
  String get coreValidationEmailInvalid => 'Въведете валиден имейл адрес';

  @override
  String get coreValidationPasswordRequired => 'Паролата е задължителна';

  @override
  String coreValidationMinChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Поне $count символа',
      one: 'Поне $count символ',
    );
    return '$_temp0';
  }

  @override
  String coreValidationMaxChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Най-много $count символа',
      one: 'Най-много $count символ',
    );
    return '$_temp0';
  }

  @override
  String get coreValidationConfirmPassword => 'Потвърдете паролата си';

  @override
  String get coreValidationPasswordsMismatch => 'Паролите не съвпадат';

  @override
  String get coreValidationFullNameRequired => 'Пълното име е задължително';

  @override
  String get coreValidationFullNameShort => 'Въведете пълното си име';

  @override
  String get coreValidationVatRequired =>
      'ДДС номерът на фирмата е задължителен';

  @override
  String get coreValidationVatInvalid =>
      'Въведете валиден ДДС номер, напр. BE0123456789';

  @override
  String get coreValidationPhoneRequired => 'Телефонният номер е задължителен';

  @override
  String get coreValidationPhoneInvalid => 'Въведете валиден телефонен номер';

  @override
  String get coreValidationValue => 'Стойност';

  @override
  String get coreValidationNumberInvalid => 'Въведете число';

  @override
  String coreValidationMin(String label, String min) {
    return '$label: поне $min';
  }

  @override
  String coreValidationMax(String label, String max) {
    return '$label: най-много $max';
  }

  @override
  String get coreValidationOtp => 'Въведете 6-цифрения код';

  @override
  String get corePaymentsNotConfigured =>
      'Плащанията все още не са настроени. Моля, опитайте по-късно.';

  @override
  String get corePaymentFailed => 'Плащането не бе успешно.';

  @override
  String get corePaymentFailedRetry =>
      'Плащането не бе успешно. Моля, опитайте отново.';

  @override
  String get corePaymentNotStarted =>
      'Плащането не можа да започне. Опитайте отново от поръчката.';

  @override
  String get corePhotoCameraDenied =>
      'Разрешете достъп до камерата в настройките на телефона, за да добавите снимки.';

  @override
  String get corePhotoGalleryDenied =>
      'Разрешете достъп до снимките в настройките на телефона, за да добавите снимки.';

  @override
  String get corePhotoCameraFailed => 'Камерата не можа да се отвори.';

  @override
  String get corePhotoGalleryFailed => 'Галерията не можа да се отвори.';

  @override
  String get coreLinkPhoneFailed =>
      'Приложението за телефон не можа да се отвори.';

  @override
  String get coreLinkFailed => 'Връзката не можа да се отвори.';

  @override
  String coreHourly(String amount) {
    return '$amount/ч';
  }

  @override
  String get coreYesterday => 'Вчера';

  @override
  String get coreJustNow => 'Току-що';

  @override
  String coreMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count мин',
    );
    return '$_temp0';
  }

  @override
  String coreHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count ч',
    );
    return '$_temp0';
  }

  @override
  String coreDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count дни',
      one: 'преди $count ден',
    );
    return '$_temp0';
  }

  @override
  String get customerProfileTitle => 'Профил на клиента';

  @override
  String get customerProfileFallbackName => 'Клиент';

  @override
  String get customerProfileReviewsHeading => 'Отзиви за този клиент';

  @override
  String get customerProfileEmptyTitle => 'Все още няма отзиви';

  @override
  String get customerProfileEmptyMessage =>
      'Други изпълнители още не са оценили този клиент.';

  @override
  String get customerProfileChatQuote => 'Чат и изпращане на оферта';

  @override
  String get customerProfileNoRatings => 'Няма оценки';

  @override
  String get errorNoInternetTitle => 'Няма връзка с интернет';

  @override
  String get errorNoInternetMessage =>
      'Няма връзка с интернет. Проверете мрежата си и опитайте отново.';

  @override
  String get errorRetry => 'Опитай отново';

  @override
  String get errorGoHome => 'Към началото';

  @override
  String get errorNoDataTitle => 'Опа!';

  @override
  String get errorNoDataMessage => 'Тук все още няма данни.';

  @override
  String get errorNotFoundTitle => 'Не можем да намерим тази страница';

  @override
  String get errorNotFoundMessage =>
      'Страницата, която търсите, е преместена или вече не съществува.';

  @override
  String get homeAllServices => 'Всички услуги';

  @override
  String get homeSearchServices => 'Търсене на услуги';

  @override
  String get homeNoServices => 'Все още няма услуги';

  @override
  String get homeNoMatchingServices => 'Няма съвпадащи услуги';

  @override
  String get homeTryAnotherSearch => 'Опитайте с друга дума за търсене.';

  @override
  String get homeEmptyMessage => 'Тук ще се появят категории и майстори.';

  @override
  String get homeGoodMorning => 'Добро утро';

  @override
  String get homeGoodAfternoon => 'Добър ден';

  @override
  String get homeGoodEvening => 'Добър вечер';

  @override
  String get homeWelcome => 'Добре дошли';

  @override
  String homeHiName(String name) {
    return 'Здравейте, $name';
  }

  @override
  String get homeNotifications => 'Известия';

  @override
  String get homeServiceCategories => 'Категории услуги';

  @override
  String get homeSeeAll => 'Виж всички';

  @override
  String get homeRecommendedArtisans => 'Препоръчани майстори';

  @override
  String get homeViewAll => 'Виж всички';

  @override
  String get homeInquireQuote => 'Поискай оферта';

  @override
  String get homeService247 => 'УСЛУГА 24/7';

  @override
  String get homeUrgentHelp => 'Нуждаете се от спешна помощ?';

  @override
  String get homeSosMessage =>
      'Изпратете SOS заявка и майстори наблизо ще отговорят.';

  @override
  String get homeRequestDispatch => 'Заяви посещение';

  @override
  String homeRatesFrom(String rate) {
    return 'От $rate';
  }

  @override
  String get mainNavHome => 'Начало';

  @override
  String get mainNavManage => 'Управление';

  @override
  String get mainNavPlanner => 'Планер';

  @override
  String get mainNavAgenda => 'График';

  @override
  String get mainNavActivity => 'Активност';

  @override
  String get mainNavChat => 'Чат';

  @override
  String get mainNavProfile => 'Профил';

  @override
  String get manageTitle => 'Управление';

  @override
  String get manageHoursTitle => 'Работно време';

  @override
  String get manageHoursSubtitle => 'Кога клиентите могат да ви резервират';

  @override
  String get manageOpens => 'Начало';

  @override
  String get manageCloses => 'Край';

  @override
  String get manageSaveHours => 'Запази часовете';

  @override
  String get manageZoneTitle => 'Зона на обслужване';

  @override
  String get manageZoneSubtitle => 'Колко далеч пътувате за поръчки';

  @override
  String manageDistanceKm(int km) {
    return '$km км';
  }

  @override
  String get manageSaveZone => 'Запази зоната';

  @override
  String get manageRouteTitle => 'Поръчки по маршрута';

  @override
  String get manageRouteSubtitle =>
      'Получавайте предложения за поръчки по маршрута си';

  @override
  String get manageRouteEnable => 'Включи поръчките по маршрута';

  @override
  String get manageCategoriesTitle => 'Категории';

  @override
  String get manageCategoriesSubtitle => 'Сфери, в които работите';

  @override
  String get manageNoCategories => 'Няма налични категории.';

  @override
  String get manageSaveCategories => 'Запази категориите';

  @override
  String get manageServicesTitle => 'Услуги';

  @override
  String get manageServicesSubtitle => 'Услуги с цени, които предлагате';

  @override
  String get manageNoServices =>
      'Все още няма услуги. Добавете първата си услуга.';

  @override
  String get manageAddService => 'Добави услуга';

  @override
  String get manageEditService => 'Редактирай услугата';

  @override
  String get manageLevelRegular => 'Стандартна';

  @override
  String get manageLevelEmergency => 'Спешна';

  @override
  String get manageEdit => 'Редактирай';

  @override
  String get manageDelete => 'Изтрий';

  @override
  String get manageDeleteServiceTitle => 'Изтриване на услуга';

  @override
  String manageDeleteServiceMessage(String name) {
    return 'Да се премахне ли „$name“ от услугите ви?';
  }

  @override
  String get manageVerificationTitle => 'Верификация';

  @override
  String get manageVerificationSubtitle => 'ДДС и регистрация в CBE';

  @override
  String get manageVatLabel => 'ДДС номер на фирмата';

  @override
  String get manageSaveVat => 'Запази ДДС';

  @override
  String get manageCbeDocument => 'Документ CBE';

  @override
  String get manageNoDocument => 'Няма качен документ';

  @override
  String get manageUploadNew => 'Качи нов';

  @override
  String get manageStatusVerified => 'Потвърден';

  @override
  String get manageStatusBlocked => 'Блокиран';

  @override
  String get manageStatusRejected => 'Отхвърлен';

  @override
  String get manageStatusPending => 'Изчаква';

  @override
  String get manageHoursInvalid => 'Краят трябва да е след началото.';

  @override
  String get manageHoursSaved => 'Работното време е запазено';

  @override
  String get manageZoneSaved => 'Зоната е запазена';

  @override
  String get manageRouteSaved => 'Настройката е запазена';

  @override
  String get manageSelectCategory => 'Изберете поне една категория.';

  @override
  String get manageCategoriesSaved => 'Категориите са запазени';

  @override
  String get manageServiceAdded => 'Услугата е добавена';

  @override
  String get manageServiceUpdated => 'Услугата е обновена';

  @override
  String get manageServiceRemoved => 'Услугата е премахната';

  @override
  String get manageVatRequired => 'ДДС номерът на фирмата е задължителен.';

  @override
  String get manageVatSaved => 'ДДС номерът е запазен';

  @override
  String get manageFilePickerError => 'Изборът на файл не може да се отвори.';

  @override
  String get manageCbeUploaded => 'Документът CBE е качен';

  @override
  String get manageFileReadError => 'Избраният файл не може да се прочете.';

  @override
  String get manageServiceName => 'Име на услугата';

  @override
  String get manageServiceNameHint => 'напр. Поддръжка на котел';

  @override
  String get managePriceLabel => 'Цена (€)';

  @override
  String get managePrice => 'Цена';

  @override
  String get manageLevel => 'Ниво';

  @override
  String get manageSaveChanges => 'Запази промените';

  @override
  String get modelsRoleCustomer => 'Клиент';

  @override
  String get modelsRoleTechnician => 'Техник';

  @override
  String get modelsRoleEmployee => 'Служител';

  @override
  String get modelsRoleCompanyAdmin => 'Администратор на фирма';

  @override
  String get modelsRoleAdmin => 'Администратор';

  @override
  String get modelsJobAwaitingPayment => 'Очаква плащане';

  @override
  String get modelsJobEscrowFunded => 'Ескроу финансиран';

  @override
  String get modelsJobAssigned => 'Възложена';

  @override
  String get modelsJobInProgress => 'В процес';

  @override
  String get modelsJobEvidenceSubmitted => 'Доказателствата са изпратени';

  @override
  String get modelsJobCompleted => 'Завършена';

  @override
  String get modelsJobPaidOut => 'Изплатена';

  @override
  String get modelsJobDisputed => 'Оспорена';

  @override
  String get modelsJobRefunded => 'Възстановена';

  @override
  String get modelsJobCancelled => 'Отменена';

  @override
  String get modelsQuotationAwaitingDecision => 'Очаква решение';

  @override
  String get modelsQuotationAccepted => 'Приета';

  @override
  String get modelsQuotationDeclined => 'Отказана';

  @override
  String get modelsQuotationWithdrawn => 'Оттеглена';

  @override
  String get modelsAppealUnderReview => 'В процес на преглед';

  @override
  String get modelsAppealReviewRemoved => 'Отзивът е премахнат';

  @override
  String get modelsAppealDismissed => 'Отхвърлено';

  @override
  String get modelsAssetDispatch => 'Посещение';

  @override
  String get modelsAssetAnnualRecurring => 'Ежегодно';

  @override
  String get modelsPeriodMonth => 'месец';

  @override
  String modelsPeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count месеца',
      one: '$count месец',
    );
    return '$_temp0';
  }

  @override
  String get modelsArtisanCompany => 'Фирма';

  @override
  String get notificationsTitle => 'Известия';

  @override
  String get notificationsMarkAllRead => 'Маркирай всички като прочетени';

  @override
  String get notificationsEmptyTitle => 'Няма известия';

  @override
  String get notificationsEmptyMessage =>
      'Тук ще се появяват новини за вашите поръчки и съобщения.';

  @override
  String get notificationsDelete => 'Изтрий';

  @override
  String get opportunitiesHello => 'Здравейте';

  @override
  String opportunitiesHelloName(String name) {
    return 'Здравейте, $name';
  }

  @override
  String get opportunitiesSubtitle => 'Възможности по маршрута ми';

  @override
  String get opportunitiesNotifications => 'Известия';

  @override
  String get opportunitiesFilterAll => 'Всички';

  @override
  String get opportunitiesAnnualRecurring => 'Ежегодно';

  @override
  String get opportunitiesDispatch => 'Повикване';

  @override
  String get opportunitiesEmptyTitle => 'В момента няма възможности';

  @override
  String get opportunitiesEmptyMessage =>
      'Новите заявки близо до маршрута ви ще се появят тук.';

  @override
  String get opportunitiesUrgencyLow => 'Ниска';

  @override
  String get opportunitiesUrgencyMedium => 'Средна';

  @override
  String get opportunitiesUrgencyHigh => 'Висока';

  @override
  String get plannerTitle => 'Планер';

  @override
  String get plannerAddAsset => 'Добавяне на съоръжение';

  @override
  String get plannerEditAsset => 'Редактиране на съоръжение';

  @override
  String get plannerEmptyTitle => 'Все още няма съоръжения';

  @override
  String get plannerEmptyMessage =>
      'Добавете котел, покрив или друго съоръжение, за да планирате прегледи и да получавате оферти.';

  @override
  String get plannerUncategorised => 'Без категория';

  @override
  String get plannerUrgency => 'Спешност';

  @override
  String get plannerUrgencyHigh => 'Висока';

  @override
  String get plannerUrgencyMedium => 'Средна';

  @override
  String get plannerUrgencyLow => 'Ниска';

  @override
  String get plannerUrgencyHighTag => 'Висока спешност';

  @override
  String get plannerUrgencyMediumTag => 'Средна спешност';

  @override
  String get plannerUrgencyLowTag => 'Ниска спешност';

  @override
  String get plannerKindAnnualRecurring => 'Ежегодно';

  @override
  String get plannerKindAnnual => 'Ежегодно';

  @override
  String get plannerKindDispatch => 'Повикване';

  @override
  String plannerOffersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count оферти',
      one: '1 оферта',
    );
    return '$_temp0';
  }

  @override
  String get plannerAssetName => 'Име на съоръжението';

  @override
  String get plannerAssetNameRequired => 'Името на съоръжението е задължително';

  @override
  String get plannerAssetNameHint => 'напр. Газов котел, Покрив, Термопомпа';

  @override
  String get plannerType => 'Тип';

  @override
  String get plannerAnnualHelp =>
      'Годишен преглед: напомняме на вас и на изпълнителите преди датата.';

  @override
  String get plannerDispatchHelp =>
      'Еднократна заявка: изпълнителите наблизо се уведомяват сега.';

  @override
  String get plannerMonth => 'Месец';

  @override
  String get plannerDay => 'Ден';

  @override
  String get plannerChooseMonth => 'Изберете месец';

  @override
  String get plannerChooseDay => 'Изберете ден';

  @override
  String get plannerCategory => 'Категория';

  @override
  String get plannerChooseCategory => 'Изберете категория';

  @override
  String get plannerCategoriesError => 'Категориите не можаха да се заредят.';

  @override
  String get plannerRetry => 'Опитай отново';

  @override
  String get plannerDescription => 'Описание';

  @override
  String get plannerDescriptionHint =>
      'Марка, модел, възраст, какво трябва да се направи...';

  @override
  String get plannerAddress => 'Адрес';

  @override
  String get plannerAddressHint => 'Улица, номер, пощенски код, град';

  @override
  String get plannerPhotos => 'Снимки';

  @override
  String get plannerAddPhoto => 'Добави';

  @override
  String get plannerSaveChanges => 'Запази промените';

  @override
  String plannerMaxPhotos(int max) {
    return 'Можете да добавите до $max снимки.';
  }

  @override
  String get plannerAssetUpdated => 'Съоръжението е обновено.';

  @override
  String get plannerAssetAdded =>
      'Съоръжението е добавено. Изпълнителите наблизо вече могат да изпращат оферти.';

  @override
  String get plannerPaymentConfirming =>
      'Плащането е получено. Stripe го потвърждава; поръчката ще се обнови след малко.';

  @override
  String get plannerPaidMessage =>
      'Офертата е приета и платена. Парите се държат в ескроу, докато не одобрите работата.';

  @override
  String get plannerPaidTitle => 'Платено';

  @override
  String get plannerPaymentCancelled =>
      'Офертата е приета. Плащането е отменено; можете да платите по-късно от „Активност“.';

  @override
  String get plannerPaymentFailedMessage =>
      'Плащането не бе успешно. Можете да опитате отново от „Активност“.';

  @override
  String get plannerPaymentFailedTitle => 'Неуспешно плащане';

  @override
  String get plannerNoConversation => 'Към тази оферта няма свързан разговор.';

  @override
  String get plannerDeleteTitle => 'Изтриване на съоръжението?';

  @override
  String plannerDeleteMessage(String name) {
    return '„$name“ и отворените заявки ще бъдат премахнати.';
  }

  @override
  String get plannerDelete => 'Изтрий';

  @override
  String get plannerAssetDeleted => 'Съоръжението е изтрито.';

  @override
  String get plannerEdit => 'Редактирай';

  @override
  String get plannerTargetDate => 'Целева дата';

  @override
  String get plannerEveryYearOn => 'Всяка година на';

  @override
  String get plannerStatus => 'Статус';

  @override
  String get plannerStatusOpen => 'Отворено';

  @override
  String get plannerStatusInProgress => 'В процес';

  @override
  String get plannerStatusClosed => 'Затворено';

  @override
  String get plannerOffers => 'Оферти';

  @override
  String get plannerNoOffers =>
      'Все още няма оферти. Изпълнителите наблизо скоро ще изпратят оферта.';

  @override
  String plannerLabour(String hours, String rate) {
    return 'Труд ($hours ч × $rate)';
  }

  @override
  String get plannerParts => 'Части';

  @override
  String get plannerMaterials => 'Материали';

  @override
  String get plannerSubtotal => 'Междинна сума';

  @override
  String plannerVat(String rate) {
    return 'ДДС $rate%';
  }

  @override
  String get plannerChat => 'Чат';

  @override
  String get plannerAcceptPay => 'Приеми и плати';

  @override
  String get plannerQuoteAwaiting => 'Очаква решение';

  @override
  String get plannerQuoteAccepted => 'Приета';

  @override
  String get plannerQuoteDeclined => 'Отказана';

  @override
  String get plannerQuoteWithdrawn => 'Оттеглена';

  @override
  String get profileTitle => 'Профил';

  @override
  String get profileMenuEditProfile => 'Редактиране на профила';

  @override
  String get profileMenuPassword => 'Парола';

  @override
  String get profileMenuMyRating => 'Моят рейтинг';

  @override
  String get profileMenuSubscription => 'Абонамент';

  @override
  String get profileMenuPayoutHistory => 'История на плащанията';

  @override
  String get profileMenuRegionalSubsidy => 'Регионални субсидии';

  @override
  String get profileMenuPrivacy => 'Поверителност и правила';

  @override
  String get profileMenuSupport => 'Свържете се с поддръжката';

  @override
  String get profileSupportEmailSubject => 'Поддръжка на Belwork';

  @override
  String get profileMenuDeleteAccount => 'Изтриване на акаунта';

  @override
  String get profileLogOut => 'Изход';

  @override
  String get profileLogOutConfirm => 'Сигурни ли сте, че искате да излезете?';

  @override
  String get profileDeleteDialogTitle => 'Изтриване на акаунта?';

  @override
  String get profileDeleteDialogMessage =>
      'Това не може да бъде отменено. Акаунтът и личните ви данни ще бъдат изтрити окончателно.';

  @override
  String get profileDeleteConfirmButton => 'Изтрий';

  @override
  String get profileDeleteSuccess => 'Акаунтът ви беше изтрит';

  @override
  String get profileDeleteBeforeContinue => 'Преди да продължите';

  @override
  String get profileDeleteWarningProfile =>
      'Профилът, снимките и личните ви данни ще бъдат изтрити окончателно.';

  @override
  String get profileDeleteWarningHistory =>
      'Историята на поръчките, офертите и съобщенията вече няма да са достъпни.';

  @override
  String get profileDeleteWarningSubscription =>
      'Всеки активен абонамент ще бъде прекратен.';

  @override
  String get profileDeleteWarningPending =>
      'Чакащи плащания или отворени поръчки могат да попречат на изтриването, докато не бъдат уредени.';

  @override
  String get profileDeleteWarningUndone =>
      'Това действие не може да бъде отменено.';

  @override
  String profileDeleteTypeToConfirm(String word) {
    return 'Въведете $word за потвърждение';
  }

  @override
  String get profileDeleteMyAccount => 'Изтрий акаунта ми';

  @override
  String get profilePayoutSetupFailed =>
      'Настройката на плащанията не можа да започне. Опитайте отново.';

  @override
  String get profileWithdrawTitle => 'Изтегляне на приходите';

  @override
  String profileWithdrawMessage(String amount) {
    return 'Да се преведат $amount по сметката ви за плащания?';
  }

  @override
  String get profileWithdrawConfirm => 'Изтегли';

  @override
  String get profileWithdrawSuccess => 'Изтеглянето е заявено';

  @override
  String profileWithdrawAmount(String amount) {
    return 'Изтегли $amount';
  }

  @override
  String get profilePayouts => 'Плащания';

  @override
  String get profilePayoutsEmptyTitle => 'Все още няма плащания';

  @override
  String get profilePayoutsEmptyMessage => 'Плащанията ви ще се показват тук.';

  @override
  String get profileNetEarning => 'Нетен приход';

  @override
  String get profilePending => 'Чакащи';

  @override
  String profilePaidJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count платени поръчки',
      one: '$count платена поръчка',
    );
    return '$_temp0';
  }

  @override
  String profilePendingJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count чакащи поръчки',
      one: '$count чакаща поръчка',
    );
    return '$_temp0';
  }

  @override
  String get profilePayoutFinishSetup =>
      'Завършете настройката на сметката си за плащания, за да получавате приходите си.';

  @override
  String get profilePayoutStartSetup =>
      'Настройте сметка за плащания, за да получавате приходите си.';

  @override
  String get profileSetUpPayouts => 'Настройване на плащания';

  @override
  String get profileMethodStandard => 'Стандартно';

  @override
  String get profileMethodInstant => 'Незабавно';

  @override
  String get profileStatusActive => 'Активен';

  @override
  String get profileStatusTrialing => 'Пробен период';

  @override
  String get profileStatusPastDue => 'Просрочен';

  @override
  String get profileStatusCanceled => 'Отменен';

  @override
  String get profileStatusIncomplete => 'Незавършен';

  @override
  String get profileStatusUnpaid => 'Неплатен';

  @override
  String get profileStatusPaid => 'Платено';

  @override
  String get profileStatusInTransit => 'В процес на превод';

  @override
  String get profileStatusFailed => 'Неуспешно';

  @override
  String get profileStatusProcessing => 'Обработва се';

  @override
  String get profileStatusCompleted => 'Завършено';

  @override
  String get profileStatusSucceeded => 'Успешно';

  @override
  String profileMaxChars(int max) {
    return 'Използвайте най-много $max знака';
  }

  @override
  String get profilePhotoUpdated => 'Профилната снимка е обновена';

  @override
  String get profilePhotoUploadFailed =>
      'Снимката не можа да бъде качена. Опитайте отново.';

  @override
  String get profileUpdated => 'Профилът е обновен';

  @override
  String get profileTakePhoto => 'Направете снимка';

  @override
  String get profileChooseFromGallery => 'Избор от галерията';

  @override
  String get profileFullName => 'Име и фамилия';

  @override
  String get profileFullNameHint => 'Вашето име и фамилия';

  @override
  String get profilePhone => 'Телефон';

  @override
  String get profileAddress => 'Адрес';

  @override
  String get profileAddressHint => 'Улица, номер, град';

  @override
  String get profileBio => 'Биография';

  @override
  String get profileBioHint => 'Разкажете малко за себе си';

  @override
  String get profileSaveChanges => 'Запазване на промените';

  @override
  String get profileChooseReason => 'Изберете причина';

  @override
  String get profileAppealSubmitted => 'Обжалването ви е изпратено';

  @override
  String get profileAppealReview => 'Обжалване на отзива';

  @override
  String get profileAppealSheetSubtitle =>
      'Кажете ни защо екипът ни трябва да провери този отзив.';

  @override
  String get profileReason => 'Причина';

  @override
  String get profileDescriptionOptional => 'Описание (по избор)';

  @override
  String get profileDescriptionHint => 'Добавете подробности за модератора';

  @override
  String get profileSubmitAppeal => 'Изпращане на обжалването';

  @override
  String get profileAppeals => 'Обжалвания';

  @override
  String get profileAppealAction => 'Обжалвай';

  @override
  String profileAppealStatusChip(String status) {
    return 'Обжалване: $status';
  }

  @override
  String profileReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count отзива',
      one: '$count отзив',
    );
    return '$_temp0';
  }

  @override
  String get profileReviewsEmptyTitle => 'Все още няма отзиви';

  @override
  String get profileReviewsEmptyMessage =>
      'Тук се показват отзивите от завършени поръчки.';

  @override
  String get profileAppealStatusOpen => 'В процес на преглед';

  @override
  String get profileAppealStatusRemoved => 'Отзивът е премахнат';

  @override
  String get profileAppealStatusDismissed => 'Отхвърлено';

  @override
  String get profileReasonFalseReview => 'Фалшив отзив';

  @override
  String get profileReasonAbuse => 'Злоупотреба';

  @override
  String get profileReasonOffTopic => 'Извън темата';

  @override
  String get profileReasonMisleading => 'Подвеждащ';

  @override
  String get profileReasonPolicyViolation => 'Нарушение на правилата';

  @override
  String get profileReasonSpam => 'Спам';

  @override
  String get profileReasonMistake => 'Грешка';

  @override
  String get profileReasonOther => 'Друго';

  @override
  String get profileAppealStatusTitle => 'Статус на обжалванията';

  @override
  String get profileAppealsEmptyTitle => 'Няма обжалвания';

  @override
  String get profileAppealsEmptyMessage =>
      'Тук се показват обжалванията ви на отзиви.';

  @override
  String get profileReviewLabel => 'Отзив';

  @override
  String profileReviewWithCode(String code) {
    return 'Отзив $code';
  }

  @override
  String get profileCurrentPasswordRequired => 'Текущата парола е задължителна';

  @override
  String get profilePasswordSameAsCurrent =>
      'Изберете парола, различна от текущата';

  @override
  String get profilePasswordChanged => 'Паролата ви беше променена';

  @override
  String get profileTempPasswordNotice =>
      'Влязохте с временна парола. Изберете нова парола, за да продължите. Въведете временната парола като текуща.';

  @override
  String get profileCurrentPassword => 'Текуща парола';

  @override
  String get profileCurrentPasswordHint => 'Въведете текущата си парола';

  @override
  String get profileNewPassword => 'Нова парола';

  @override
  String get profileNewPasswordHint => 'Поне 8 знака';

  @override
  String get profileConfirmNewPassword => 'Потвърдете новата парола';

  @override
  String get profileConfirmNewPasswordHint => 'Повторете новата парола';

  @override
  String get profileUpdatePassword => 'Обновяване на паролата';

  @override
  String get profileNoPolicy => 'Все още няма публикувани правила';

  @override
  String get profilePrivacyPolicy => 'Политика за поверителност';

  @override
  String profileLastUpdated(String date) {
    return 'Последна актуализация: $date';
  }

  @override
  String get profileRegionAll => 'Всички';

  @override
  String get profileRegionBrussels => 'Брюксел';

  @override
  String get profileRegionFlanders => 'Фландрия';

  @override
  String get profileRegionWallonia => 'Валония';

  @override
  String get profileSubsidiesEmptyTitle => 'Няма намерени субсидии';

  @override
  String get profileSubsidiesEmptyMessage => 'Опитайте друг регион.';

  @override
  String profileUpTo(String amount) {
    return 'До $amount';
  }

  @override
  String get profileLearnMore => 'Научете повече';

  @override
  String profileSubscribedTo(String name) {
    return 'Вече сте абонирани за $name';
  }

  @override
  String get profilePaymentCancelled => 'Плащането е отменено';

  @override
  String get profilePaymentFailed =>
      'Плащането не бе успешно. Опитайте отново.';

  @override
  String get profileCancelSubscription => 'Прекратяване на абонамента';

  @override
  String get profileCancelSubscriptionMessage =>
      'Планът ви остава активен до края на текущия период, след което няма да бъде подновен.';

  @override
  String get profileKeepPlan => 'Запазване на плана';

  @override
  String get profileSubscriptionEnding =>
      'Абонаментът ви ще приключи в края на периода';

  @override
  String get profileSubscriptionsUnavailable =>
      'В момента абонаментите не са налични. Всички функции са безплатни.';

  @override
  String get profilePlans => 'Планове';

  @override
  String get profileNoPlans => 'Няма налични планове.';

  @override
  String get profileCurrentPlan => 'Текущ план';

  @override
  String get profilePlanPremium => 'Премиум';

  @override
  String get profilePlanFree => 'Безплатно';

  @override
  String profileEndsOn(String date) {
    return 'Изтича на $date (няма да бъде подновен)';
  }

  @override
  String profileRenewsOn(String date) {
    return 'Подновява се на $date';
  }

  @override
  String profileUpToAssets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'До $count съоръжения',
      one: 'До $count съоръжение',
    );
    return '$_temp0';
  }

  @override
  String profileMessagesPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count съобщения на ден',
      one: '$count съобщение на ден',
    );
    return '$_temp0';
  }

  @override
  String get profileStatusCurrent => 'Текущ';

  @override
  String get profileSubscribe => 'Абонирай се';

  @override
  String get profilePeriodMonth => 'месец';

  @override
  String profilePeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count месеца',
      one: '$count месец',
    );
    return '$_temp0';
  }

  @override
  String get splashTagline => 'Свързваме умения, изграждаме доверие';
}
