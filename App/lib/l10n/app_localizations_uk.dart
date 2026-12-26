// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get activityTitle => 'Активність';

  @override
  String get activityFilterAll => 'Усі';

  @override
  String get activityFilterAwaitingPayment => 'Очікує оплати';

  @override
  String get activityFilterInProgress => 'У процесі';

  @override
  String get activityFilterCompleted => 'Завершені';

  @override
  String get activityEmptyTitle => 'Замовлень поки немає';

  @override
  String get activityEmptyMessage =>
      'Прийміть кошторис від виконавця, і ваші замовлення з\'являться тут.';

  @override
  String get activityProvider => 'Виконавець';

  @override
  String get activityPayNow => 'Оплатити зараз';

  @override
  String get activityPaymentProcessingMessage =>
      'Оплату отримано. Stripe її підтверджує; замовлення оновиться за мить.';

  @override
  String get activityPaymentProcessingTitle => 'Обробка';

  @override
  String get activityPaymentPaidMessage =>
      'Оплату отримано. Гроші надійно зберігаються на ескроу.';

  @override
  String get activityPaymentPaidTitle => 'Оплачено';

  @override
  String get activityPaymentCancelled =>
      'Оплату скасовано. Ви можете оплатити пізніше в розділі «Активність».';

  @override
  String get activityPaymentFailedMessage =>
      'Оплата не вдалася. Спробуйте ще раз.';

  @override
  String get activityPaymentFailedTitle => 'Оплата не вдалася';

  @override
  String get activityJobNotFound => 'Це замовлення не знайдено.';

  @override
  String get activityValidateDialogTitle => 'Підтвердити та виплатити кошти?';

  @override
  String get activityValidateDialogMessage =>
      'Кошти з ескроу буде виплачено виконавцю. Цю дію не можна скасувати.';

  @override
  String get activityReleasePayment => 'Виплатити кошти';

  @override
  String get activityWorkValidated =>
      'Роботу підтверджено. Кошти виплачено виконавцю.';

  @override
  String get activityRevisionDialogTitle => 'Запросити доопрацювання';

  @override
  String get activityRevisionDialogHint => 'Поясніть, що ще потрібно зробити';

  @override
  String get activitySend => 'Надіслати';

  @override
  String get activityRevisionRequested =>
      'Доопрацювання запитано. Виконавця сповіщено.';

  @override
  String get activityDisputeDialogTitle => 'Відкрити спір';

  @override
  String get activityDisputeDialogHint =>
      'Опишіть проблему (щонайменше 3 символи)';

  @override
  String get activityOpenDispute => 'Відкрити спір';

  @override
  String get activityDisputeTooShort =>
      'Опишіть проблему щонайменше 3 символами.';

  @override
  String get activityDisputeOpened =>
      'Спір відкрито. Наша команда розгляне його та зв\'яжеться з вами.';

  @override
  String get activityCancelDialogTitle => 'Скасувати це замовлення?';

  @override
  String get activityCancelDialogMessage =>
      'Замовлення буде скасовано, а виконавця сповіщено. Цю дію не можна скасувати.';

  @override
  String get activityCancelJob => 'Скасувати замовлення';

  @override
  String get activityKeep => 'Залишити';

  @override
  String get activityJobCancelled => 'Замовлення скасовано.';

  @override
  String get activityInvoiceOpenFailed => 'Не вдалося відкрити рахунок.';

  @override
  String get activityReviewThanks => 'Дякуємо за відгук!';

  @override
  String get activityTaskEvidenceTitle => 'Підтвердження роботи';

  @override
  String get activityEvidence => 'Підтвердження';

  @override
  String get activityNoEvidence => 'Підтвердження ще не надіслано.';

  @override
  String get activityWorkSummary => 'Підсумок роботи';

  @override
  String get activityNoSummary => 'Підсумок не надано.';

  @override
  String get activityNote => 'Примітка';

  @override
  String activitySubmittedAt(String date) {
    return 'Надіслано $date';
  }

  @override
  String get activityRevisionHistory => 'Історія доопрацювань';

  @override
  String get activityValidateButton => 'Підтвердити та виплатити кошти';

  @override
  String get activityRequestRevision => 'Запросити доопрацювання';

  @override
  String get activityWorkDetailsTitle => 'Деталі замовлення';

  @override
  String get activityAmount => 'Сума';

  @override
  String get activitySubtotal => 'Проміжна сума';

  @override
  String get activityVat => 'ПДВ';

  @override
  String get activityTotal => 'Разом';

  @override
  String get activityEscrowTracker => 'Стан ескроу';

  @override
  String activityPayAmount(String amount) {
    return 'Оплатити $amount';
  }

  @override
  String get activityReviewEvidence => 'Переглянути підтвердження';

  @override
  String get activityLeaveReview => 'Залишити відгук';

  @override
  String get activityDownloadInvoice => 'Завантажити рахунок';

  @override
  String get activityOpenChat => 'Відкрити чат';

  @override
  String get activityCategory => 'Категорія';

  @override
  String get activityAddress => 'Адреса';

  @override
  String get activityScheduled => 'Заплановано';

  @override
  String get activityCreated => 'Створено';

  @override
  String get activityCompletedOn => 'Завершено';

  @override
  String activityStepOf(int step, int total, String label) {
    return 'Крок $step з $total · $label';
  }

  @override
  String get activityStatusAwaitingPayment => 'Очікує оплати';

  @override
  String get activityStatusEscrowFunded => 'Ескроу поповнено';

  @override
  String get activityStatusAssigned => 'Призначено';

  @override
  String get activityStatusInProgress => 'У процесі';

  @override
  String get activityStatusEvidenceSubmitted => 'Підтвердження надіслано';

  @override
  String get activityStatusCompleted => 'Завершено';

  @override
  String get activityStatusPaidOut => 'Виплачено';

  @override
  String get activityStatusDisputed => 'Спірне';

  @override
  String get activityStatusRefunded => 'Повернено кошти';

  @override
  String get activityStatusCancelled => 'Скасовано';

  @override
  String get activityRateTitle => 'Оцініть роботу';

  @override
  String get activityChooseRating => 'Оберіть оцінку';

  @override
  String get activityReviewHint =>
      'Розкажіть іншим про свій досвід (необов’язково)';

  @override
  String get activitySubmit => 'Надіслати';

  @override
  String get agendaTitlePlanner => 'Планувальник';

  @override
  String get agendaTitleAssigned => 'Призначені виїзди';

  @override
  String get agendaSegmentUpcoming => 'Майбутні';

  @override
  String get agendaSegmentInProgress => 'У роботі';

  @override
  String get agendaSegmentReview => 'На перевірці';

  @override
  String get agendaSegmentDone => 'Завершені';

  @override
  String get agendaEmptyUpcoming => 'Немає майбутніх замовлень';

  @override
  String get agendaEmptyInProgress => 'Немає замовлень у роботі';

  @override
  String get agendaEmptyReview => 'Немає замовлень на перевірці';

  @override
  String get agendaEmptyDone => 'Немає завершених замовлень';

  @override
  String get agendaEmptyMessage =>
      'Замовлення з’являться тут, коли дійдуть до цього етапу.';

  @override
  String get agendaStartJob => 'Почати замовлення';

  @override
  String agendaStartJobMessage(String title) {
    return 'Почати «$title» зараз? Клієнт отримає сповіщення, що роботу розпочато.';
  }

  @override
  String get agendaStart => 'Почати';

  @override
  String get agendaJobStarted => 'Замовлення розпочато';

  @override
  String get agendaMap => 'Карта';

  @override
  String get agendaChat => 'Чат';

  @override
  String get agendaSubmitEvidence => 'Надіслати підтвердження';

  @override
  String get agendaJobNotFound => 'Це замовлення не знайдено.';

  @override
  String agendaMaxPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Можна додати до $count фото.',
      many: 'Можна додати до $count фото.',
      few: 'Можна додати до $count фото.',
      one: 'Можна додати до $count фото.',
    );
    return '$_temp0';
  }

  @override
  String get agendaWaitUploads => 'Зачекайте, доки всі фото завантажаться.';

  @override
  String get agendaUploadsFailed =>
      'Деякі фото не вдалося завантажити. Торкніться їх, щоб повторити, або видаліть.';

  @override
  String get agendaEvidenceSubmitted =>
      'Підтвердження надіслано. Клієнт перевірить вашу роботу.';

  @override
  String get agendaEvidenceTitle => 'Підтвердження роботи';

  @override
  String get agendaEvidenceLocked =>
      'Підтвердження можна надіслати лише під час виконання замовлення.';

  @override
  String get agendaRevisionRequests => 'Запити на доопрацювання';

  @override
  String get agendaSubmittedReport => 'Надісланий звіт';

  @override
  String get agendaSummary => 'Підсумок';

  @override
  String get agendaNote => 'Примітка';

  @override
  String get agendaFormTitle => 'Завершити роботу й надіслати підтвердження';

  @override
  String get agendaSummaryHint => 'Що було зроблено?';

  @override
  String get agendaNoteOptional => 'Примітка (необов’язково)';

  @override
  String get agendaNoteHint => 'Що має знати клієнт';

  @override
  String get agendaPhotos => 'Фото';

  @override
  String agendaUploadingProgress(int uploading, int total) {
    return 'Завантаження $uploading з $total…';
  }

  @override
  String get agendaSaveReport => 'Зберегти звіт';

  @override
  String get agendaAddPhoto => 'Додати';

  @override
  String get agendaTakePhoto => 'Зробити фото';

  @override
  String get agendaChooseGallery => 'Вибрати з галереї';

  @override
  String get artisanTitle => 'Майстри';

  @override
  String get artisanFilterAll => 'Усі';

  @override
  String get artisanFilterTechnicians => 'Техніки';

  @override
  String get artisanFilterCompanies => 'Компанії';

  @override
  String get artisanEmptyTitle => 'Майстрів не знайдено';

  @override
  String get artisanEmptyMessage =>
      'Тут ще немає доступних техніків чи компаній.';

  @override
  String get artisanChat => 'Чат';

  @override
  String artisanJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count замовлення',
      many: '$count замовлень',
      few: '$count замовлення',
      one: '$count замовлення',
    );
    return '$_temp0';
  }

  @override
  String artisanCategoryCompany(String category) {
    return '$category · Компанія';
  }

  @override
  String artisanPriceFrom(String price) {
    return 'Від $price';
  }

  @override
  String get artisanCompany => 'Компанія';

  @override
  String get artisanTechnician => 'Технік';

  @override
  String get artisanChatRequestQuote => 'Написати й запросити кошторис';

  @override
  String get artisanNoProjects => 'Проєктів ще немає';

  @override
  String get artisanNoReviews => 'Відгуків ще немає';

  @override
  String get artisanHoursAlways => 'Завжди';

  @override
  String get artisanInQueue => 'У черзі';

  @override
  String get artisanProjectsDone => 'Виконані проєкти';

  @override
  String get artisanOpenHours => 'Години роботи';

  @override
  String get artisanPriceFromLabel => 'Ціна від';

  @override
  String get artisanDispatchZone => 'Зона виїзду';

  @override
  String get artisanDistance => 'Відстань';

  @override
  String get artisanPhone => 'Телефон';

  @override
  String get artisanEmail => 'Ел. пошта';

  @override
  String get artisanTabServices => 'Послуги';

  @override
  String get artisanTabOldProjects => 'Попередні проєкти';

  @override
  String get artisanTabReviews => 'Відгуки';

  @override
  String get artisanNoServices => 'Послуги не вказано';

  @override
  String get artisanEmergency => 'Термінова';

  @override
  String get artisanRegular => 'Звичайна';

  @override
  String get artisanFromLower => 'від';

  @override
  String artisanCompletedOn(String date) {
    return 'Завершено $date';
  }

  @override
  String get artisanViewDetails => 'Детальніше';

  @override
  String get artisanProjectDetails => 'Деталі проєкту';

  @override
  String get artisanProjectNotFound => 'Проєкт не знайдено';

  @override
  String get artisanProjectUnavailable => 'Цей проєкт більше недоступний.';

  @override
  String get artisanStart => 'Початок';

  @override
  String get artisanEnd => 'Кінець';

  @override
  String get artisanCustomerReview => 'Відгук клієнта';

  @override
  String get artisanStatusCompleted => 'Завершено';

  @override
  String get artisanStatusPaidOut => 'Виплачено';

  @override
  String get artisanProfileUnavailable => 'Цей профіль недоступний.';

  @override
  String get artisanClose => 'Закрити';

  @override
  String get authChooseRoleTitle => 'Оберіть свою роль';

  @override
  String get authChooseRoleSubtitle => 'Як ви будете користуватися Belwork?';

  @override
  String get authRoleCustomer => 'Клієнт';

  @override
  String get authRoleCustomerSubtitle => 'Знайдіть надійних майстрів';

  @override
  String get authRoleTechnician => 'Технік';

  @override
  String get authRoleTechnicianSubtitle => 'Замовлення поруч із вами';

  @override
  String get authForgotPasswordTitle => 'Забули пароль?';

  @override
  String get authForgotPasswordSubtitle =>
      'Введіть свою електронну пошту, і ми надішлемо вам 6-значний код.';

  @override
  String get authEmail => 'Електронна пошта';

  @override
  String get authSendCode => 'Надіслати код';

  @override
  String get authLoginTitle => 'З поверненням';

  @override
  String get authLoginSubtitle => 'Увійдіть, щоб продовжити';

  @override
  String get authPassword => 'Пароль';

  @override
  String get authRememberMe => 'Запам\'ятати мене';

  @override
  String get authSignIn => 'Увійти';

  @override
  String get authNoAccount => 'Немає облікового запису?';

  @override
  String get authSignUp => 'Зареєструватися';

  @override
  String get authPrivacyPolicies => 'Конфіденційність і правила';

  @override
  String get authResetPasswordTitle => 'Скинути пароль';

  @override
  String authResetPasswordSubtitle(String email) {
    return 'Введіть код, надісланий на $email, і оберіть новий пароль.';
  }

  @override
  String get authVerificationCode => 'Код підтвердження';

  @override
  String get authNewPassword => 'Новий пароль';

  @override
  String get authConfirmNewPassword => 'Підтвердіть новий пароль';

  @override
  String authResendCodeIn(int seconds) {
    return 'Надіслати код повторно через $seconds с';
  }

  @override
  String get authResendCode => 'Надіслати код повторно';

  @override
  String get authApplicationRejected => 'Заявку відхилено';

  @override
  String get authAccountUnderReview => 'Обліковий запис на перевірці';

  @override
  String get authApplicationNotApproved => 'Вашу заявку техніка не схвалено.';

  @override
  String authUnderReviewMessage(String name) {
    return 'Дякуємо за реєстрацію, $name! Наша команда перевіряє ваш номер ПДВ і документ CBE. Ви зможете користуватися Belwork, щойно ваш обліковий запис буде схвалено.';
  }

  @override
  String authRejectionReason(String reason) {
    return 'Причина: $reason';
  }

  @override
  String get authCheckStatus => 'Перевірити статус';

  @override
  String get authLogOut => 'Вийти';

  @override
  String get authRegisterTitle => 'Створити обліковий запис';

  @override
  String get authRegisterTechnicianSubtitle =>
      'Обліковий запис техніка — перевіряється нашою командою перед активацією';

  @override
  String get authRegisterCustomerSubtitle => 'Обліковий запис клієнта';

  @override
  String get authCorporateEmail => 'Робоча електронна пошта';

  @override
  String get authFullName => 'Повне ім\'я';

  @override
  String get authFullNameHint => 'Тарас Шевченко';

  @override
  String get authCorporateVat => 'Номер ПДВ компанії';

  @override
  String get authCbeRequirement => 'Вимога безпеки CBE';

  @override
  String get authCbeUpload =>
      'Завантажте документ CBE (PDF або зображення, макс. 10 МБ)';

  @override
  String get authCbeRequired => 'Документ CBE обов\'язковий';

  @override
  String get authPasswordHint => 'Щонайменше 8 символів';

  @override
  String get authConfirmPassword => 'Підтвердіть пароль';

  @override
  String get authConfirmPasswordHint => 'Повторіть пароль';

  @override
  String get authCreateAccountButton => 'Створити обліковий запис';

  @override
  String get authHaveAccount => 'Вже маєте обліковий запис?';

  @override
  String get authCodeResent => 'Новий код надіслано на вашу електронну пошту.';

  @override
  String get authPasswordUpdated =>
      'Пароль оновлено. Увійдіть із новим паролем.';

  @override
  String get authAccountApproved =>
      'Ваш обліковий запис схвалено. Ласкаво просимо!';

  @override
  String get authApplicationRejectedInfo => 'Вашу заявку відхилено.';

  @override
  String get authStillUnderReview => 'Ваш обліковий запис ще перевіряється.';

  @override
  String get authFileReadError =>
      'Не вдалося прочитати цей файл. Спробуйте інший.';

  @override
  String get authFileTooLarge => 'Файл завеликий (макс. 10 МБ).';

  @override
  String authCbeUploadFailed(String error) {
    return 'Обліковий запис створено, але документ CBE не вдалося завантажити: $error';
  }

  @override
  String get chatMessagesTitle => 'Повідомлення';

  @override
  String get chatListEmptyTitle => 'Ще немає розмов';

  @override
  String get chatListEmptyMessage =>
      'Тут з\'являться ваші розмови з клієнтами та техніками.';

  @override
  String get chatTyping => 'друкує…';

  @override
  String get chatConversationFallback => 'Розмова';

  @override
  String get chatNoMessagesYet => 'Ще немає повідомлень';

  @override
  String get chatEmptyMessage => 'Привітайтеся, щоб почати розмову.';

  @override
  String get chatAttachment => 'Вкладення';

  @override
  String get chatPhoto => 'Фото';

  @override
  String chatPreviewQuotation(String title) {
    return 'Кошторис: $title';
  }

  @override
  String get chatPhotoLibrary => 'Галерея';

  @override
  String get chatTakePhoto => 'Зробити фото';

  @override
  String get chatAttachPhoto => 'Прикріпити фото';

  @override
  String get chatSendQuotation => 'Надіслати кошторис';

  @override
  String get chatMessageHint => 'Напишіть повідомлення…';

  @override
  String get chatFileCannotOpen => 'Не вдається відкрити цей файл.';

  @override
  String get chatPaymentConfirming =>
      'Оплату отримано. Stripe її підтверджує; ваше замовлення невдовзі оновиться.';

  @override
  String get chatPaymentBooked =>
      'Оплату отримано. Ваше замовлення заброньовано.';

  @override
  String get chatQuotationAcceptedPayLater =>
      'Кошторис прийнято. Ви можете завершити оплату у своїй активності.';

  @override
  String get chatPaymentFailed =>
      'Помилка оплати. Спробуйте ще раз у своїй активності.';

  @override
  String get chatDeclineTitle => 'Відхилити кошторис?';

  @override
  String chatDeclineMessage(String title) {
    return 'Технік дізнається, що ви відхилили «$title».';
  }

  @override
  String get chatDecline => 'Відхилити';

  @override
  String get chatQuotationDeclined => 'Кошторис відхилено.';

  @override
  String get chatWithdrawTitle => 'Відкликати кошторис?';

  @override
  String chatWithdrawMessage(String title) {
    return 'Клієнт більше не зможе прийняти «$title».';
  }

  @override
  String get chatWithdraw => 'Відкликати';

  @override
  String get chatQuotationWithdrawn => 'Кошторис відкликано.';

  @override
  String get chatQuotationSent => 'Кошторис надіслано.';

  @override
  String get chatTitleRequired => 'Назва обов\'язкова';

  @override
  String get chatHoursRequired => 'Кількість годин роботи обов\'язкова';

  @override
  String get chatHoursMin => 'Кількість годин роботи має бути не менше 0,25';

  @override
  String get chatRateRequired => 'Погодинна ставка обов\'язкова';

  @override
  String get chatRateMin => 'Погодинна ставка має бути не менше 0';

  @override
  String get chatAmountMin => 'Сума має бути не менше 0';

  @override
  String get chatEnterNumber => 'Введіть число';

  @override
  String chatLabourLine(String hours, String rate) {
    return 'Робота ($hours год × $rate)';
  }

  @override
  String get chatLabour => 'Робота';

  @override
  String get chatParts => 'Запчастини';

  @override
  String get chatMaterial => 'Матеріали';

  @override
  String get chatSubtotal => 'Проміжний підсумок';

  @override
  String chatVatRate(String rate) {
    return 'ПДВ $rate%';
  }

  @override
  String get chatVat => 'ПДВ';

  @override
  String chatPercent(int rate) {
    return '$rate%';
  }

  @override
  String get chatTotal => 'Разом';

  @override
  String get chatAcceptAndPay => 'Прийняти й оплатити';

  @override
  String get chatStatusSent => 'Очікує рішення';

  @override
  String get chatStatusAccepted => 'Прийнято';

  @override
  String get chatStatusDeclined => 'Відхилено';

  @override
  String get chatStatusWithdrawn => 'Відкликано';

  @override
  String get chatQuoteTitleLabel => 'Назва';

  @override
  String get chatQuoteTitleHint => 'напр. Ремонт котла';

  @override
  String get chatQuoteDescriptionLabel => 'Опис (необов\'язково)';

  @override
  String get chatQuoteDescriptionHint => 'Що входить у роботу';

  @override
  String get chatQuoteHoursLabel => 'Години роботи';

  @override
  String get chatQuoteRateLabel => 'Погодинна ставка (€)';

  @override
  String get chatQuotePartsLabel => 'Запчастини (€)';

  @override
  String get chatQuoteMaterialLabel => 'Матеріали (€)';

  @override
  String get chatQuoteFinalTotalNote =>
      'Остаточну суму розраховує Belwork під час надсилання кошторису.';

  @override
  String get chatCloseImage => 'Закрити';

  @override
  String get commonContinue => 'Продовжити';

  @override
  String get commonCancel => 'Скасувати';

  @override
  String get commonSave => 'Зберегти';

  @override
  String get commonRetry => 'Спробувати ще раз';

  @override
  String get commonOk => 'OK';

  @override
  String get commonDismiss => 'Закрити';

  @override
  String get languageTitle => 'Оберіть мову';

  @override
  String get languageSubtitle => 'Ви зможете змінити її пізніше у профілі.';

  @override
  String get languageMenu => 'Мова';

  @override
  String get languageSaved => 'Мову оновлено';

  @override
  String get coreAppTagline => 'Поєднуємо вміння, будуємо довіру';

  @override
  String get coreGenericError => 'Щось пішло не так. Спробуйте ще раз.';

  @override
  String get coreNoInternet =>
      'Немає підключення до інтернету. Перевірте мережу та спробуйте ще раз.';

  @override
  String get coreSessionExpired => 'Ваш сеанс завершився. Увійдіть ще раз.';

  @override
  String get coreRetry => 'Повторити';

  @override
  String get coreGoHome => 'На головну';

  @override
  String get coreSubmit => 'Надіслати';

  @override
  String get coreSeeAll => 'Переглянути всі';

  @override
  String get coreConfirm => 'Підтвердити';

  @override
  String get coreAppealFalseReview => 'Неправдивий відгук';

  @override
  String get coreAppealAbuse => 'Зловживання';

  @override
  String get coreAppealOffTopic => 'Не за темою';

  @override
  String get coreAppealMisleading => 'Оманливий';

  @override
  String get coreAppealPolicyViolation => 'Порушення правил';

  @override
  String get coreAppealSpam => 'Спам';

  @override
  String get coreAppealMistake => 'Помилка';

  @override
  String get coreAppealOther => 'Інше';

  @override
  String get coreNoConnectionTitle => 'Немає з\'єднання';

  @override
  String get coreErrorNoInternetTitle => 'Немає підключення до інтернету';

  @override
  String get coreErrorTitle => 'Щось пішло не так';

  @override
  String get coreEmptyTitle => 'Тут поки нічого немає';

  @override
  String get coreFieldRequired => 'Це поле обов\'язкове';

  @override
  String coreValidationLabelRequired(String label) {
    return '$label: обов\'язкове поле';
  }

  @override
  String get coreValidationEmailRequired => 'Електронна пошта обов\'язкова';

  @override
  String get coreValidationEmailInvalid =>
      'Введіть дійсну адресу електронної пошти';

  @override
  String get coreValidationPasswordRequired => 'Пароль обов\'язковий';

  @override
  String coreValidationMinChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Щонайменше $count символу',
      many: 'Щонайменше $count символів',
      few: 'Щонайменше $count символи',
      one: 'Щонайменше $count символ',
    );
    return '$_temp0';
  }

  @override
  String coreValidationMaxChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Щонайбільше $count символу',
      many: 'Щонайбільше $count символів',
      few: 'Щонайбільше $count символи',
      one: 'Щонайбільше $count символ',
    );
    return '$_temp0';
  }

  @override
  String get coreValidationConfirmPassword => 'Підтвердьте пароль';

  @override
  String get coreValidationPasswordsMismatch => 'Паролі не збігаються';

  @override
  String get coreValidationFullNameRequired => 'Повне ім\'я обов\'язкове';

  @override
  String get coreValidationFullNameShort => 'Введіть повне ім\'я';

  @override
  String get coreValidationVatRequired => 'Номер ПДВ компанії обов\'язковий';

  @override
  String get coreValidationVatInvalid =>
      'Введіть дійсний номер ПДВ, напр. BE0123456789';

  @override
  String get coreValidationPhoneRequired => 'Номер телефону обов\'язковий';

  @override
  String get coreValidationPhoneInvalid => 'Введіть дійсний номер телефону';

  @override
  String get coreValidationValue => 'Значення';

  @override
  String get coreValidationNumberInvalid => 'Введіть число';

  @override
  String coreValidationMin(String label, String min) {
    return '$label: щонайменше $min';
  }

  @override
  String coreValidationMax(String label, String max) {
    return '$label: щонайбільше $max';
  }

  @override
  String get coreValidationOtp => 'Введіть 6-значний код';

  @override
  String get corePaymentsNotConfigured =>
      'Платежі ще не налаштовано. Спробуйте пізніше.';

  @override
  String get corePaymentFailed => 'Платіж не вдався.';

  @override
  String get corePaymentFailedRetry => 'Платіж не вдався. Спробуйте ще раз.';

  @override
  String get corePaymentNotStarted =>
      'Не вдалося розпочати оплату. Спробуйте ще раз зі сторінки замовлення.';

  @override
  String get corePhotoCameraDenied =>
      'Дозвольте доступ до камери в налаштуваннях телефону, щоб додати фото.';

  @override
  String get corePhotoGalleryDenied =>
      'Дозвольте доступ до фото в налаштуваннях телефону, щоб додати фото.';

  @override
  String get corePhotoCameraFailed => 'Не вдалося відкрити камеру.';

  @override
  String get corePhotoGalleryFailed => 'Не вдалося відкрити галерею.';

  @override
  String get coreLinkPhoneFailed => 'Не вдалося відкрити застосунок «Телефон».';

  @override
  String get coreLinkFailed => 'Не вдалося відкрити посилання.';

  @override
  String coreHourly(String amount) {
    return '$amount/год';
  }

  @override
  String get coreYesterday => 'Учора';

  @override
  String get coreJustNow => 'Щойно';

  @override
  String coreMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хв тому',
    );
    return '$_temp0';
  }

  @override
  String coreHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count год тому',
    );
    return '$_temp0';
  }

  @override
  String coreDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня тому',
      many: '$count днів тому',
      few: '$count дні тому',
      one: '$count день тому',
    );
    return '$_temp0';
  }

  @override
  String get customerProfileTitle => 'Профіль клієнта';

  @override
  String get customerProfileFallbackName => 'Клієнт';

  @override
  String get customerProfileReviewsHeading => 'Відгуки про цього клієнта';

  @override
  String get customerProfileEmptyTitle => 'Відгуків поки немає';

  @override
  String get customerProfileEmptyMessage =>
      'Інші виконавці ще не оцінили цього клієнта.';

  @override
  String get customerProfileChatQuote => 'Чат і надіслати кошторис';

  @override
  String get customerProfileNoRatings => 'Немає оцінок';

  @override
  String get errorNoInternetTitle => 'Немає з\'єднання з інтернетом';

  @override
  String get errorNoInternetMessage =>
      'Немає з\'єднання з інтернетом. Перевірте мережу та спробуйте ще раз.';

  @override
  String get errorRetry => 'Повторити';

  @override
  String get errorGoHome => 'На головну';

  @override
  String get errorNoDataTitle => 'Ой!';

  @override
  String get errorNoDataMessage => 'Тут поки що немає даних.';

  @override
  String get errorNotFoundTitle => 'Не вдається знайти цю сторінку';

  @override
  String get errorNotFoundMessage =>
      'Сторінку, яку ви шукаєте, переміщено або вона більше не існує.';

  @override
  String get homeAllServices => 'Усі послуги';

  @override
  String get homeSearchServices => 'Пошук послуг';

  @override
  String get homeNoServices => 'Поки що немає послуг';

  @override
  String get homeNoMatchingServices => 'Немає відповідних послуг';

  @override
  String get homeTryAnotherSearch => 'Спробуйте інший запит.';

  @override
  String get homeEmptyMessage => 'Тут з’являться категорії та майстри.';

  @override
  String get homeGoodMorning => 'Доброго ранку';

  @override
  String get homeGoodAfternoon => 'Доброго дня';

  @override
  String get homeGoodEvening => 'Доброго вечора';

  @override
  String get homeWelcome => 'Ласкаво просимо';

  @override
  String homeHiName(String name) {
    return 'Вітаємо, $name';
  }

  @override
  String get homeNotifications => 'Сповіщення';

  @override
  String get homeServiceCategories => 'Категорії послуг';

  @override
  String get homeSeeAll => 'Усі';

  @override
  String get homeRecommendedArtisans => 'Рекомендовані майстри';

  @override
  String get homeViewAll => 'Переглянути всі';

  @override
  String get homeInquireQuote => 'Запитати кошторис';

  @override
  String get homeService247 => 'СЕРВІС 24/7';

  @override
  String get homeUrgentHelp => 'Потрібна термінова допомога?';

  @override
  String get homeSosMessage =>
      'Надішліть виклик SOS, і майстри поблизу відгукнуться.';

  @override
  String get homeRequestDispatch => 'Викликати майстра';

  @override
  String homeRatesFrom(String rate) {
    return 'Від $rate';
  }

  @override
  String get mainNavHome => 'Головна';

  @override
  String get mainNavManage => 'Керування';

  @override
  String get mainNavPlanner => 'Планувальник';

  @override
  String get mainNavAgenda => 'Розклад';

  @override
  String get mainNavActivity => 'Активність';

  @override
  String get mainNavChat => 'Чат';

  @override
  String get mainNavProfile => 'Профіль';

  @override
  String get manageTitle => 'Керування';

  @override
  String get manageHoursTitle => 'Робочі години';

  @override
  String get manageHoursSubtitle => 'Коли клієнти можуть вас замовити';

  @override
  String get manageOpens => 'Початок';

  @override
  String get manageCloses => 'Кінець';

  @override
  String get manageSaveHours => 'Зберегти години';

  @override
  String get manageZoneTitle => 'Зона виїздів';

  @override
  String get manageZoneSubtitle => 'Як далеко ви виїжджаєте на замовлення';

  @override
  String manageDistanceKm(int km) {
    return '$km км';
  }

  @override
  String get manageSaveZone => 'Зберегти зону';

  @override
  String get manageRouteTitle => 'Замовлення по маршруту';

  @override
  String get manageRouteSubtitle =>
      'Отримуйте пропозиції замовлень на вашому маршруті';

  @override
  String get manageRouteEnable => 'Увімкнути замовлення по маршруту';

  @override
  String get manageCategoriesTitle => 'Категорії';

  @override
  String get manageCategoriesSubtitle => 'Ваші напрями роботи';

  @override
  String get manageNoCategories => 'Немає доступних категорій.';

  @override
  String get manageSaveCategories => 'Зберегти категорії';

  @override
  String get manageServicesTitle => 'Послуги';

  @override
  String get manageServicesSubtitle => 'Послуги з цінами, які ви пропонуєте';

  @override
  String get manageNoServices => 'Ще немає послуг. Додайте першу послугу.';

  @override
  String get manageAddService => 'Додати послугу';

  @override
  String get manageEditService => 'Редагувати послугу';

  @override
  String get manageLevelRegular => 'Звичайна';

  @override
  String get manageLevelEmergency => 'Термінова';

  @override
  String get manageEdit => 'Редагувати';

  @override
  String get manageDelete => 'Видалити';

  @override
  String get manageDeleteServiceTitle => 'Видалити послугу';

  @override
  String manageDeleteServiceMessage(String name) {
    return 'Видалити «$name» з ваших послуг?';
  }

  @override
  String get manageVerificationTitle => 'Верифікація';

  @override
  String get manageVerificationSubtitle => 'ПДВ і реєстрація в CBE';

  @override
  String get manageVatLabel => 'Номер ПДВ компанії';

  @override
  String get manageSaveVat => 'Зберегти ПДВ';

  @override
  String get manageCbeDocument => 'Документ CBE';

  @override
  String get manageNoDocument => 'Документ не завантажено';

  @override
  String get manageUploadNew => 'Завантажити новий';

  @override
  String get manageStatusVerified => 'Підтверджено';

  @override
  String get manageStatusBlocked => 'Заблоковано';

  @override
  String get manageStatusRejected => 'Відхилено';

  @override
  String get manageStatusPending => 'Очікує';

  @override
  String get manageHoursInvalid =>
      'Час завершення має бути пізніше за час початку.';

  @override
  String get manageHoursSaved => 'Робочі години збережено';

  @override
  String get manageZoneSaved => 'Зону виїздів збережено';

  @override
  String get manageRouteSaved => 'Налаштування збережено';

  @override
  String get manageSelectCategory => 'Виберіть принаймні одну категорію.';

  @override
  String get manageCategoriesSaved => 'Категорії збережено';

  @override
  String get manageServiceAdded => 'Послугу додано';

  @override
  String get manageServiceUpdated => 'Послугу оновлено';

  @override
  String get manageServiceRemoved => 'Послугу видалено';

  @override
  String get manageVatRequired => 'Номер ПДВ компанії обов’язковий.';

  @override
  String get manageVatSaved => 'Номер ПДВ збережено';

  @override
  String get manageFilePickerError => 'Не вдалося відкрити вибір файлів.';

  @override
  String get manageCbeUploaded => 'Документ CBE завантажено';

  @override
  String get manageFileReadError => 'Не вдалося прочитати вибраний файл.';

  @override
  String get manageServiceName => 'Назва послуги';

  @override
  String get manageServiceNameHint => 'напр. Обслуговування котла';

  @override
  String get managePriceLabel => 'Ціна (€)';

  @override
  String get managePrice => 'Ціна';

  @override
  String get manageLevel => 'Рівень';

  @override
  String get manageSaveChanges => 'Зберегти зміни';

  @override
  String get modelsRoleCustomer => 'Клієнт';

  @override
  String get modelsRoleTechnician => 'Технік';

  @override
  String get modelsRoleEmployee => 'Працівник';

  @override
  String get modelsRoleCompanyAdmin => 'Адміністратор компанії';

  @override
  String get modelsRoleAdmin => 'Адміністратор';

  @override
  String get modelsJobAwaitingPayment => 'Очікує оплати';

  @override
  String get modelsJobEscrowFunded => 'Ескроу поповнено';

  @override
  String get modelsJobAssigned => 'Призначено';

  @override
  String get modelsJobInProgress => 'Виконується';

  @override
  String get modelsJobEvidenceSubmitted => 'Докази надіслано';

  @override
  String get modelsJobCompleted => 'Завершено';

  @override
  String get modelsJobPaidOut => 'Виплачено';

  @override
  String get modelsJobDisputed => 'Спірне';

  @override
  String get modelsJobRefunded => 'Кошти повернено';

  @override
  String get modelsJobCancelled => 'Скасовано';

  @override
  String get modelsQuotationAwaitingDecision => 'Очікує рішення';

  @override
  String get modelsQuotationAccepted => 'Прийнято';

  @override
  String get modelsQuotationDeclined => 'Відхилено';

  @override
  String get modelsQuotationWithdrawn => 'Відкликано';

  @override
  String get modelsAppealUnderReview => 'На розгляді';

  @override
  String get modelsAppealReviewRemoved => 'Відгук видалено';

  @override
  String get modelsAppealDismissed => 'Відхилено';

  @override
  String get modelsAssetDispatch => 'Виклик';

  @override
  String get modelsAssetAnnualRecurring => 'Щорічне';

  @override
  String get modelsPeriodMonth => 'місяць';

  @override
  String modelsPeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count місяця',
      many: '$count місяців',
      few: '$count місяці',
      one: '$count місяць',
    );
    return '$_temp0';
  }

  @override
  String get modelsArtisanCompany => 'Компанія';

  @override
  String get notificationsTitle => 'Сповіщення';

  @override
  String get notificationsMarkAllRead => 'Позначити все як прочитане';

  @override
  String get notificationsEmptyTitle => 'Немає сповіщень';

  @override
  String get notificationsEmptyMessage =>
      'Тут з\'являтимуться оновлення щодо ваших замовлень і повідомлень.';

  @override
  String get notificationsDelete => 'Видалити';

  @override
  String get opportunitiesHello => 'Вітаємо';

  @override
  String opportunitiesHelloName(String name) {
    return 'Вітаємо, $name';
  }

  @override
  String get opportunitiesSubtitle => 'Можливості на моєму маршруті';

  @override
  String get opportunitiesNotifications => 'Сповіщення';

  @override
  String get opportunitiesFilterAll => 'Усі';

  @override
  String get opportunitiesAnnualRecurring => 'Щорічне';

  @override
  String get opportunitiesDispatch => 'Виклик';

  @override
  String get opportunitiesEmptyTitle => 'Наразі можливостей немає';

  @override
  String get opportunitiesEmptyMessage =>
      'Нові запити поблизу вашого маршруту з\'являться тут.';

  @override
  String get opportunitiesUrgencyLow => 'Низька';

  @override
  String get opportunitiesUrgencyMedium => 'Середня';

  @override
  String get opportunitiesUrgencyHigh => 'Висока';

  @override
  String get plannerTitle => 'Планувальник';

  @override
  String get plannerAddAsset => 'Додати обладнання';

  @override
  String get plannerEditAsset => 'Редагувати обладнання';

  @override
  String get plannerEmptyTitle => 'Обладнання ще немає';

  @override
  String get plannerEmptyMessage =>
      'Додайте котел, дах чи інше обладнання, щоб планувати огляди та отримувати кошториси.';

  @override
  String get plannerUncategorised => 'Без категорії';

  @override
  String get plannerUrgency => 'Терміновість';

  @override
  String get plannerUrgencyHigh => 'Висока';

  @override
  String get plannerUrgencyMedium => 'Середня';

  @override
  String get plannerUrgencyLow => 'Низька';

  @override
  String get plannerUrgencyHighTag => 'Висока терміновість';

  @override
  String get plannerUrgencyMediumTag => 'Середня терміновість';

  @override
  String get plannerUrgencyLowTag => 'Низька терміновість';

  @override
  String get plannerKindAnnualRecurring => 'Щорічно';

  @override
  String get plannerKindAnnual => 'Щорічно';

  @override
  String get plannerKindDispatch => 'Виклик';

  @override
  String plannerOffersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кошторису',
      many: '$count кошторисів',
      few: '$count кошториси',
      one: '$count кошторис',
    );
    return '$_temp0';
  }

  @override
  String get plannerAssetName => 'Назва обладнання';

  @override
  String get plannerAssetNameRequired => 'Назва обладнання обов\'язкова';

  @override
  String get plannerAssetNameHint => 'напр. Газовий котел, Дах, Тепловий насос';

  @override
  String get plannerType => 'Тип';

  @override
  String get plannerAnnualHelp =>
      'Щорічний огляд: ми нагадаємо вам і виконавцям перед датою.';

  @override
  String get plannerDispatchHelp =>
      'Разовий запит: виконавців поблизу буде сповіщено зараз.';

  @override
  String get plannerMonth => 'Місяць';

  @override
  String get plannerDay => 'День';

  @override
  String get plannerChooseMonth => 'Виберіть місяць';

  @override
  String get plannerChooseDay => 'Виберіть день';

  @override
  String get plannerCategory => 'Категорія';

  @override
  String get plannerChooseCategory => 'Виберіть категорію';

  @override
  String get plannerCategoriesError => 'Не вдалося завантажити категорії.';

  @override
  String get plannerRetry => 'Повторити';

  @override
  String get plannerDescription => 'Опис';

  @override
  String get plannerDescriptionHint =>
      'Марка, модель, вік, що потрібно зробити...';

  @override
  String get plannerAddress => 'Адреса';

  @override
  String get plannerAddressHint => 'Вулиця, номер, індекс, місто';

  @override
  String get plannerPhotos => 'Фото';

  @override
  String get plannerAddPhoto => 'Додати';

  @override
  String get plannerSaveChanges => 'Зберегти зміни';

  @override
  String plannerMaxPhotos(int max) {
    return 'Можна додати до $max фото.';
  }

  @override
  String get plannerAssetUpdated => 'Обладнання оновлено.';

  @override
  String get plannerAssetAdded =>
      'Обладнання додано. Виконавці поблизу тепер можуть надсилати кошториси.';

  @override
  String get plannerPaymentConfirming =>
      'Оплату отримано. Stripe її підтверджує; замовлення оновиться за мить.';

  @override
  String get plannerPaidMessage =>
      'Кошторис прийнято й оплачено. Кошти зберігаються на ескроу, доки ви не підтвердите роботу.';

  @override
  String get plannerPaidTitle => 'Оплачено';

  @override
  String get plannerPaymentCancelled =>
      'Кошторис прийнято. Оплату скасовано; ви можете оплатити пізніше в розділі «Активність».';

  @override
  String get plannerPaymentFailedMessage =>
      'Оплата не вдалася. Повторіть спробу в розділі «Активність».';

  @override
  String get plannerPaymentFailedTitle => 'Оплата не вдалася';

  @override
  String get plannerNoConversation =>
      'До цього кошторису не прив\'язано розмову.';

  @override
  String get plannerDeleteTitle => 'Видалити обладнання?';

  @override
  String plannerDeleteMessage(String name) {
    return '«$name» і відкриті запити буде видалено.';
  }

  @override
  String get plannerDelete => 'Видалити';

  @override
  String get plannerAssetDeleted => 'Обладнання видалено.';

  @override
  String get plannerEdit => 'Редагувати';

  @override
  String get plannerTargetDate => 'Цільова дата';

  @override
  String get plannerEveryYearOn => 'Щороку';

  @override
  String get plannerStatus => 'Статус';

  @override
  String get plannerStatusOpen => 'Відкрито';

  @override
  String get plannerStatusInProgress => 'Виконується';

  @override
  String get plannerStatusClosed => 'Закрито';

  @override
  String get plannerOffers => 'Кошториси';

  @override
  String get plannerNoOffers =>
      'Кошторисів ще немає. Виконавці поблизу незабаром надішлють кошторис.';

  @override
  String plannerLabour(String hours, String rate) {
    return 'Робота ($hours год × $rate)';
  }

  @override
  String get plannerParts => 'Запчастини';

  @override
  String get plannerMaterials => 'Матеріали';

  @override
  String get plannerSubtotal => 'Проміжна сума';

  @override
  String plannerVat(String rate) {
    return 'ПДВ $rate%';
  }

  @override
  String get plannerChat => 'Чат';

  @override
  String get plannerAcceptPay => 'Прийняти й оплатити';

  @override
  String get plannerQuoteAwaiting => 'Очікує рішення';

  @override
  String get plannerQuoteAccepted => 'Прийнято';

  @override
  String get plannerQuoteDeclined => 'Відхилено';

  @override
  String get plannerQuoteWithdrawn => 'Відкликано';

  @override
  String get profileTitle => 'Профіль';

  @override
  String get profileMenuEditProfile => 'Редагувати профіль';

  @override
  String get profileMenuPassword => 'Пароль';

  @override
  String get profileMenuMyRating => 'Мій рейтинг';

  @override
  String get profileMenuSubscription => 'Підписка';

  @override
  String get profileMenuPayoutHistory => 'Історія виплат';

  @override
  String get profileMenuRegionalSubsidy => 'Регіональні субсидії';

  @override
  String get profileMenuPrivacy => 'Конфіденційність і правила';

  @override
  String get profileMenuSupport => 'Звернутися в підтримку';

  @override
  String get profileSupportEmailSubject => 'Підтримка Belwork';

  @override
  String get profileMenuDeleteAccount => 'Видалити акаунт';

  @override
  String get profileLogOut => 'Вийти';

  @override
  String get profileLogOutConfirm => 'Ви дійсно хочете вийти?';

  @override
  String get profileDeleteDialogTitle => 'Видалити акаунт?';

  @override
  String get profileDeleteDialogMessage =>
      'Цю дію не можна скасувати. Ваш акаунт і персональні дані буде видалено назавжди.';

  @override
  String get profileDeleteConfirmButton => 'Видалити';

  @override
  String get profileDeleteSuccess => 'Ваш акаунт видалено';

  @override
  String get profileDeleteBeforeContinue => 'Перш ніж продовжити';

  @override
  String get profileDeleteWarningProfile =>
      'Ваш профіль, фото та особисті дані буде видалено назавжди.';

  @override
  String get profileDeleteWarningHistory =>
      'Історія замовлень, кошториси та повідомлення більше не будуть доступні.';

  @override
  String get profileDeleteWarningSubscription =>
      'Усі активні підписки буде скасовано.';

  @override
  String get profileDeleteWarningPending =>
      'Очікувані виплати або відкриті замовлення можуть завадити видаленню, доки їх не буде врегульовано.';

  @override
  String get profileDeleteWarningUndone => 'Цю дію не можна скасувати.';

  @override
  String profileDeleteTypeToConfirm(String word) {
    return 'Введіть $word для підтвердження';
  }

  @override
  String get profileDeleteMyAccount => 'Видалити мій акаунт';

  @override
  String get profilePayoutSetupFailed =>
      'Не вдалося розпочати налаштування виплат. Спробуйте ще раз.';

  @override
  String get profileWithdrawTitle => 'Вивести заробіток';

  @override
  String profileWithdrawMessage(String amount) {
    return 'Переказати $amount на ваш рахунок для виплат?';
  }

  @override
  String get profileWithdrawConfirm => 'Вивести';

  @override
  String get profileWithdrawSuccess => 'Запит на виведення надіслано';

  @override
  String profileWithdrawAmount(String amount) {
    return 'Вивести $amount';
  }

  @override
  String get profilePayouts => 'Виплати';

  @override
  String get profilePayoutsEmptyTitle => 'Виплат ще немає';

  @override
  String get profilePayoutsEmptyMessage => 'Тут з\'являться ваші виплати.';

  @override
  String get profileNetEarning => 'Чистий заробіток';

  @override
  String get profilePending => 'Очікується';

  @override
  String profilePaidJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count оплаченого замовлення',
      many: '$count оплачених замовлень',
      few: '$count оплачені замовлення',
      one: '$count оплачене замовлення',
    );
    return '$_temp0';
  }

  @override
  String profilePendingJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count очікуваного замовлення',
      many: '$count очікуваних замовлень',
      few: '$count очікувані замовлення',
      one: '$count очікуване замовлення',
    );
    return '$_temp0';
  }

  @override
  String get profilePayoutFinishSetup =>
      'Завершіть налаштування рахунку для виплат, щоб отримувати заробіток.';

  @override
  String get profilePayoutStartSetup =>
      'Налаштуйте рахунок для виплат, щоб отримувати заробіток.';

  @override
  String get profileSetUpPayouts => 'Налаштувати виплати';

  @override
  String get profileMethodStandard => 'Стандартна';

  @override
  String get profileMethodInstant => 'Миттєва';

  @override
  String get profileStatusActive => 'Активна';

  @override
  String get profileStatusTrialing => 'Пробний період';

  @override
  String get profileStatusPastDue => 'Прострочено';

  @override
  String get profileStatusCanceled => 'Скасовано';

  @override
  String get profileStatusIncomplete => 'Незавершено';

  @override
  String get profileStatusUnpaid => 'Не оплачено';

  @override
  String get profileStatusPaid => 'Виплачено';

  @override
  String get profileStatusInTransit => 'У дорозі';

  @override
  String get profileStatusFailed => 'Не вдалося';

  @override
  String get profileStatusProcessing => 'Обробляється';

  @override
  String get profileStatusCompleted => 'Завершено';

  @override
  String get profileStatusSucceeded => 'Успішно';

  @override
  String profileMaxChars(int max) {
    return 'Використовуйте не більше $max символів';
  }

  @override
  String get profilePhotoUpdated => 'Фото профілю оновлено';

  @override
  String get profilePhotoUploadFailed =>
      'Не вдалося завантажити фото. Спробуйте ще раз.';

  @override
  String get profileUpdated => 'Профіль оновлено';

  @override
  String get profileTakePhoto => 'Зробити фото';

  @override
  String get profileChooseFromGallery => 'Вибрати з галереї';

  @override
  String get profileFullName => 'Повне ім\'я';

  @override
  String get profileFullNameHint => 'Ваше повне ім\'я';

  @override
  String get profilePhone => 'Телефон';

  @override
  String get profileAddress => 'Адреса';

  @override
  String get profileAddressHint => 'Вулиця, номер, місто';

  @override
  String get profileBio => 'Про себе';

  @override
  String get profileBioHint => 'Розкажіть трохи про себе';

  @override
  String get profileSaveChanges => 'Зберегти зміни';

  @override
  String get profileChooseReason => 'Виберіть причину';

  @override
  String get profileAppealSubmitted => 'Вашу апеляцію надіслано';

  @override
  String get profileAppealReview => 'Оскаржити відгук';

  @override
  String get profileAppealSheetSubtitle =>
      'Розкажіть, чому наша команда має перевірити цей відгук.';

  @override
  String get profileReason => 'Причина';

  @override
  String get profileDescriptionOptional => 'Опис (необов\'язково)';

  @override
  String get profileDescriptionHint => 'Додайте деталі для модератора';

  @override
  String get profileSubmitAppeal => 'Надіслати апеляцію';

  @override
  String get profileAppeals => 'Апеляції';

  @override
  String get profileAppealAction => 'Оскаржити';

  @override
  String profileAppealStatusChip(String status) {
    return 'Апеляція: $status';
  }

  @override
  String profileReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count відгуку',
      many: '$count відгуків',
      few: '$count відгуки',
      one: '$count відгук',
    );
    return '$_temp0';
  }

  @override
  String get profileReviewsEmptyTitle => 'Відгуків ще немає';

  @override
  String get profileReviewsEmptyMessage =>
      'Тут з\'являться відгуки про завершені замовлення.';

  @override
  String get profileAppealStatusOpen => 'На розгляді';

  @override
  String get profileAppealStatusRemoved => 'Відгук видалено';

  @override
  String get profileAppealStatusDismissed => 'Відхилено';

  @override
  String get profileReasonFalseReview => 'Неправдивий відгук';

  @override
  String get profileReasonAbuse => 'Образа';

  @override
  String get profileReasonOffTopic => 'Не по темі';

  @override
  String get profileReasonMisleading => 'Оманливий';

  @override
  String get profileReasonPolicyViolation => 'Порушення правил';

  @override
  String get profileReasonSpam => 'Спам';

  @override
  String get profileReasonMistake => 'Помилка';

  @override
  String get profileReasonOther => 'Інше';

  @override
  String get profileAppealStatusTitle => 'Статус апеляцій';

  @override
  String get profileAppealsEmptyTitle => 'Апеляцій немає';

  @override
  String get profileAppealsEmptyMessage =>
      'Тут з\'являться ваші апеляції щодо відгуків.';

  @override
  String get profileReviewLabel => 'Відгук';

  @override
  String profileReviewWithCode(String code) {
    return 'Відгук $code';
  }

  @override
  String get profileCurrentPasswordRequired =>
      'Потрібно ввести поточний пароль';

  @override
  String get profilePasswordSameAsCurrent =>
      'Виберіть пароль, відмінний від поточного';

  @override
  String get profilePasswordChanged => 'Ваш пароль змінено';

  @override
  String get profileTempPasswordNotice =>
      'Ви увійшли з тимчасовим паролем. Щоб продовжити, виберіть новий пароль. Введіть тимчасовий пароль як поточний.';

  @override
  String get profileCurrentPassword => 'Поточний пароль';

  @override
  String get profileCurrentPasswordHint => 'Введіть поточний пароль';

  @override
  String get profileNewPassword => 'Новий пароль';

  @override
  String get profileNewPasswordHint => 'Щонайменше 8 символів';

  @override
  String get profileConfirmNewPassword => 'Підтвердьте новий пароль';

  @override
  String get profileConfirmNewPasswordHint => 'Повторіть новий пароль';

  @override
  String get profileUpdatePassword => 'Оновити пароль';

  @override
  String get profileNoPolicy => 'Правила ще не опубліковано';

  @override
  String get profilePrivacyPolicy => 'Політика конфіденційності';

  @override
  String profileLastUpdated(String date) {
    return 'Останнє оновлення: $date';
  }

  @override
  String get profileRegionAll => 'Усі';

  @override
  String get profileRegionBrussels => 'Брюссель';

  @override
  String get profileRegionFlanders => 'Фландрія';

  @override
  String get profileRegionWallonia => 'Валлонія';

  @override
  String get profileSubsidiesEmptyTitle => 'Субсидій не знайдено';

  @override
  String get profileSubsidiesEmptyMessage => 'Спробуйте інший регіон.';

  @override
  String profileUpTo(String amount) {
    return 'До $amount';
  }

  @override
  String get profileLearnMore => 'Докладніше';

  @override
  String profileSubscribedTo(String name) {
    return 'Тепер у вас підписка $name';
  }

  @override
  String get profilePaymentCancelled => 'Оплату скасовано';

  @override
  String get profilePaymentFailed => 'Оплата не вдалася. Спробуйте ще раз.';

  @override
  String get profileCancelSubscription => 'Скасувати підписку';

  @override
  String get profileCancelSubscriptionMessage =>
      'Ваш план діятиме до кінця поточного періоду, після чого не буде поновлений.';

  @override
  String get profileKeepPlan => 'Залишити план';

  @override
  String get profileSubscriptionEnding =>
      'Ваша підписка завершиться в кінці періоду';

  @override
  String get profileSubscriptionsUnavailable =>
      'Підписки зараз недоступні. Усі функції безкоштовні.';

  @override
  String get profilePlans => 'Плани';

  @override
  String get profileNoPlans => 'Немає доступних планів.';

  @override
  String get profileCurrentPlan => 'Поточний план';

  @override
  String get profilePlanPremium => 'Преміум';

  @override
  String get profilePlanFree => 'Безкоштовно';

  @override
  String profileEndsOn(String date) {
    return 'Завершується $date (без поновлення)';
  }

  @override
  String profileRenewsOn(String date) {
    return 'Поновлення $date';
  }

  @override
  String profileUpToAssets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'До $count одиниці обладнання',
      many: 'До $count одиниць обладнання',
      few: 'До $count одиниць обладнання',
      one: 'До $count одиниці обладнання',
    );
    return '$_temp0';
  }

  @override
  String profileMessagesPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count повідомлення на день',
      many: '$count повідомлень на день',
      few: '$count повідомлення на день',
      one: '$count повідомлення на день',
    );
    return '$_temp0';
  }

  @override
  String get profileStatusCurrent => 'Поточний';

  @override
  String get profileSubscribe => 'Підписатися';

  @override
  String get profilePeriodMonth => 'місяць';

  @override
  String profilePeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count місяця',
      many: '$count місяців',
      few: '$count місяці',
      one: '$count місяць',
    );
    return '$_temp0';
  }

  @override
  String get splashTagline => 'Поєднуємо навички, будуємо довіру';
}
