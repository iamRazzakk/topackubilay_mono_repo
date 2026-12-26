// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get activityTitle => 'Activity';

  @override
  String get activityFilterAll => 'All';

  @override
  String get activityFilterAwaitingPayment => 'Awaiting payment';

  @override
  String get activityFilterInProgress => 'In progress';

  @override
  String get activityFilterCompleted => 'Completed';

  @override
  String get activityEmptyTitle => 'No jobs yet';

  @override
  String get activityEmptyMessage =>
      'Accept a Devis from a provider and your jobs will appear here.';

  @override
  String get activityProvider => 'Provider';

  @override
  String get activityPayNow => 'Pay now';

  @override
  String get activityPaymentProcessingMessage =>
      'Payment received. Stripe is confirming it; your job will update in a moment.';

  @override
  String get activityPaymentProcessingTitle => 'Processing';

  @override
  String get activityPaymentPaidMessage =>
      'Payment received. The money is held safely in escrow.';

  @override
  String get activityPaymentPaidTitle => 'Paid';

  @override
  String get activityPaymentCancelled =>
      'Payment cancelled. You can pay later from Activity.';

  @override
  String get activityPaymentFailedMessage =>
      'Payment failed. Please try again.';

  @override
  String get activityPaymentFailedTitle => 'Payment failed';

  @override
  String get activityJobNotFound => 'This job could not be found.';

  @override
  String get activityValidateDialogTitle => 'Validate & release payment?';

  @override
  String get activityValidateDialogMessage =>
      'The money held in escrow will be released to the provider. This cannot be undone.';

  @override
  String get activityReleasePayment => 'Release payment';

  @override
  String get activityWorkValidated =>
      'Work validated. The payment is released to the provider.';

  @override
  String get activityRevisionDialogTitle => 'Request a revision';

  @override
  String get activityRevisionDialogHint =>
      'Explain what still needs to be done';

  @override
  String get activitySend => 'Send';

  @override
  String get activityRevisionRequested =>
      'Revision requested. The provider has been notified.';

  @override
  String get activityDisputeDialogTitle => 'Open a dispute';

  @override
  String get activityDisputeDialogHint =>
      'Describe the problem (at least 3 characters)';

  @override
  String get activityOpenDispute => 'Open dispute';

  @override
  String get activityDisputeTooShort =>
      'Please describe the problem in at least 3 characters.';

  @override
  String get activityDisputeOpened =>
      'Dispute opened. Our team will review it and contact you.';

  @override
  String get activityCancelDialogTitle => 'Cancel this job?';

  @override
  String get activityCancelDialogMessage =>
      'The job will be cancelled and the provider notified. This cannot be undone.';

  @override
  String get activityCancelJob => 'Cancel job';

  @override
  String get activityKeep => 'Keep';

  @override
  String get activityJobCancelled => 'The job was cancelled.';

  @override
  String get activityInvoiceOpenFailed => 'Could not open the invoice.';

  @override
  String get activityReviewThanks => 'Thanks for your review!';

  @override
  String get activityTaskEvidenceTitle => 'Task evidence';

  @override
  String get activityEvidence => 'Evidence';

  @override
  String get activityNoEvidence => 'No evidence has been submitted yet.';

  @override
  String get activityWorkSummary => 'Work summary';

  @override
  String get activityNoSummary => 'No summary provided.';

  @override
  String get activityNote => 'Note';

  @override
  String activitySubmittedAt(String date) {
    return 'Submitted $date';
  }

  @override
  String get activityRevisionHistory => 'Revision history';

  @override
  String get activityValidateButton => 'Validate & release payment';

  @override
  String get activityRequestRevision => 'Request revision';

  @override
  String get activityWorkDetailsTitle => 'Work details';

  @override
  String get activityAmount => 'Amount';

  @override
  String get activitySubtotal => 'Subtotal';

  @override
  String get activityVat => 'VAT';

  @override
  String get activityTotal => 'Total';

  @override
  String get activityEscrowTracker => 'Escrow tracker';

  @override
  String activityPayAmount(String amount) {
    return 'Pay $amount';
  }

  @override
  String get activityReviewEvidence => 'Review evidence';

  @override
  String get activityLeaveReview => 'Leave a review';

  @override
  String get activityDownloadInvoice => 'Download invoice';

  @override
  String get activityOpenChat => 'Open chat';

  @override
  String get activityCategory => 'Category';

  @override
  String get activityAddress => 'Address';

  @override
  String get activityScheduled => 'Scheduled';

  @override
  String get activityCreated => 'Created';

  @override
  String get activityCompletedOn => 'Completed';

  @override
  String activityStepOf(int step, int total, String label) {
    return 'Step $step of $total · $label';
  }

  @override
  String get activityStatusAwaitingPayment => 'Awaiting payment';

  @override
  String get activityStatusEscrowFunded => 'Escrow funded';

  @override
  String get activityStatusAssigned => 'Assigned';

  @override
  String get activityStatusInProgress => 'In progress';

  @override
  String get activityStatusEvidenceSubmitted => 'Evidence submitted';

  @override
  String get activityStatusCompleted => 'Completed';

  @override
  String get activityStatusPaidOut => 'Paid out';

  @override
  String get activityStatusDisputed => 'Disputed';

  @override
  String get activityStatusRefunded => 'Refunded';

  @override
  String get activityStatusCancelled => 'Cancelled';

  @override
  String get activityRateTitle => 'Rate the work';

  @override
  String get activityChooseRating => 'Choose a rating';

  @override
  String get activityReviewHint =>
      'Tell others about your experience (optional)';

  @override
  String get activitySubmit => 'Submit';

  @override
  String get agendaTitlePlanner => 'Planner';

  @override
  String get agendaTitleAssigned => 'Assigned deployment';

  @override
  String get agendaSegmentUpcoming => 'Upcoming';

  @override
  String get agendaSegmentInProgress => 'In progress';

  @override
  String get agendaSegmentReview => 'Review';

  @override
  String get agendaSegmentDone => 'Done';

  @override
  String get agendaEmptyUpcoming => 'No upcoming jobs';

  @override
  String get agendaEmptyInProgress => 'No in progress jobs';

  @override
  String get agendaEmptyReview => 'No review jobs';

  @override
  String get agendaEmptyDone => 'No done jobs';

  @override
  String get agendaEmptyMessage =>
      'Jobs will appear here as they move through this stage.';

  @override
  String get agendaStartJob => 'Start job';

  @override
  String agendaStartJobMessage(String title) {
    return 'Start \"$title\" now? The customer will be notified that work has begun.';
  }

  @override
  String get agendaStart => 'Start';

  @override
  String get agendaJobStarted => 'Job started';

  @override
  String get agendaMap => 'Map';

  @override
  String get agendaChat => 'Chat';

  @override
  String get agendaSubmitEvidence => 'Submit evidence';

  @override
  String get agendaJobNotFound => 'This job could not be found.';

  @override
  String agendaMaxPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You can add up to $count photos.',
      one: 'You can add up to 1 photo.',
    );
    return '$_temp0';
  }

  @override
  String get agendaWaitUploads => 'Please wait until all photos are uploaded.';

  @override
  String get agendaUploadsFailed =>
      'Some photos failed to upload. Tap them to retry or remove them.';

  @override
  String get agendaEvidenceSubmitted =>
      'Evidence submitted. The customer will review your work.';

  @override
  String get agendaEvidenceTitle => 'Task evidence';

  @override
  String get agendaEvidenceLocked =>
      'Evidence can only be submitted while the job is in progress.';

  @override
  String get agendaRevisionRequests => 'Revision requests';

  @override
  String get agendaSubmittedReport => 'Submitted report';

  @override
  String get agendaSummary => 'Summary';

  @override
  String get agendaNote => 'Note';

  @override
  String get agendaFormTitle => 'End task & submit evidence';

  @override
  String get agendaSummaryHint => 'What happened?';

  @override
  String get agendaNoteOptional => 'Note (optional)';

  @override
  String get agendaNoteHint => 'Anything the customer should know';

  @override
  String get agendaPhotos => 'Photos';

  @override
  String agendaUploadingProgress(int uploading, int total) {
    return 'Uploading $uploading of $total…';
  }

  @override
  String get agendaSaveReport => 'Save report';

  @override
  String get agendaAddPhoto => 'Add';

  @override
  String get agendaTakePhoto => 'Take a photo';

  @override
  String get agendaChooseGallery => 'Choose from gallery';

  @override
  String get artisanTitle => 'Artisans';

  @override
  String get artisanFilterAll => 'All';

  @override
  String get artisanFilterTechnicians => 'Technicians';

  @override
  String get artisanFilterCompanies => 'Companies';

  @override
  String get artisanEmptyTitle => 'No artisans found';

  @override
  String get artisanEmptyMessage =>
      'No technicians or companies are available here yet.';

  @override
  String get artisanChat => 'Chat';

  @override
  String artisanJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jobs',
      one: '1 job',
    );
    return '$_temp0';
  }

  @override
  String artisanCategoryCompany(String category) {
    return '$category · Company';
  }

  @override
  String artisanPriceFrom(String price) {
    return 'From $price';
  }

  @override
  String get artisanCompany => 'Company';

  @override
  String get artisanTechnician => 'Technician';

  @override
  String get artisanChatRequestQuote => 'Chat & request quote';

  @override
  String get artisanNoProjects => 'No projects yet';

  @override
  String get artisanNoReviews => 'No reviews yet';

  @override
  String get artisanHoursAlways => 'Always';

  @override
  String get artisanInQueue => 'In queue';

  @override
  String get artisanProjectsDone => 'Projects done';

  @override
  String get artisanOpenHours => 'Open hours';

  @override
  String get artisanPriceFromLabel => 'Price from';

  @override
  String get artisanDispatchZone => 'Dispatch zone';

  @override
  String get artisanDistance => 'Distance';

  @override
  String get artisanPhone => 'Phone';

  @override
  String get artisanEmail => 'Email';

  @override
  String get artisanTabServices => 'Services';

  @override
  String get artisanTabOldProjects => 'Old projects';

  @override
  String get artisanTabReviews => 'Reviews';

  @override
  String get artisanNoServices => 'No services listed';

  @override
  String get artisanEmergency => 'Emergency';

  @override
  String get artisanRegular => 'Regular';

  @override
  String get artisanFromLower => 'from';

  @override
  String artisanCompletedOn(String date) {
    return 'Completed $date';
  }

  @override
  String get artisanViewDetails => 'View details';

  @override
  String get artisanProjectDetails => 'Project details';

  @override
  String get artisanProjectNotFound => 'Project not found';

  @override
  String get artisanProjectUnavailable =>
      'This project is no longer available.';

  @override
  String get artisanStart => 'Start';

  @override
  String get artisanEnd => 'End';

  @override
  String get artisanCustomerReview => 'Customer review';

  @override
  String get artisanStatusCompleted => 'Completed';

  @override
  String get artisanStatusPaidOut => 'Paid out';

  @override
  String get artisanProfileUnavailable => 'This profile is not available.';

  @override
  String get artisanClose => 'Close';

  @override
  String get authChooseRoleTitle => 'Choose your role';

  @override
  String get authChooseRoleSubtitle => 'How will you use Belwork?';

  @override
  String get authRoleCustomer => 'Customer';

  @override
  String get authRoleCustomerSubtitle => 'Find trusted artisans';

  @override
  String get authRoleTechnician => 'Technician';

  @override
  String get authRoleTechnicianSubtitle => 'Get jobs near you';

  @override
  String get authForgotPasswordTitle => 'Forgot password?';

  @override
  String get authForgotPasswordSubtitle =>
      'Enter your email and we\'ll send you a 6-digit code.';

  @override
  String get authEmail => 'Email';

  @override
  String get authSendCode => 'Send code';

  @override
  String get authLoginTitle => 'Welcome back';

  @override
  String get authLoginSubtitle => 'Sign in to continue';

  @override
  String get authPassword => 'Password';

  @override
  String get authRememberMe => 'Remember me';

  @override
  String get authSignIn => 'Sign in';

  @override
  String get authNoAccount => 'Don\'t have an account?';

  @override
  String get authSignUp => 'Sign up';

  @override
  String get authPrivacyPolicies => 'Privacy & policies';

  @override
  String get authResetPasswordTitle => 'Reset password';

  @override
  String authResetPasswordSubtitle(String email) {
    return 'Enter the code sent to $email and choose a new password.';
  }

  @override
  String get authVerificationCode => 'Verification code';

  @override
  String get authNewPassword => 'New password';

  @override
  String get authConfirmNewPassword => 'Confirm new password';

  @override
  String authResendCodeIn(int seconds) {
    return 'Resend code in ${seconds}s';
  }

  @override
  String get authResendCode => 'Resend code';

  @override
  String get authApplicationRejected => 'Application rejected';

  @override
  String get authAccountUnderReview => 'Account under review';

  @override
  String get authApplicationNotApproved =>
      'Your technician application was not approved.';

  @override
  String authUnderReviewMessage(String name) {
    return 'Thanks for signing up, $name! Our team is checking your VAT and CBE document. You can use Belwork as soon as your account is approved.';
  }

  @override
  String authRejectionReason(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get authCheckStatus => 'Check status';

  @override
  String get authLogOut => 'Log out';

  @override
  String get authRegisterTitle => 'Create an account';

  @override
  String get authRegisterTechnicianSubtitle =>
      'Technician account — reviewed by our team before activation';

  @override
  String get authRegisterCustomerSubtitle => 'Customer account';

  @override
  String get authCorporateEmail => 'Corporate email';

  @override
  String get authFullName => 'Full name';

  @override
  String get authFullNameHint => 'Jane Doe';

  @override
  String get authCorporateVat => 'Corporate VAT';

  @override
  String get authCbeRequirement => 'CBE security requirement';

  @override
  String get authCbeUpload => 'Upload CBE document (PDF or image, max 10 MB)';

  @override
  String get authCbeRequired => 'The CBE document is required';

  @override
  String get authPasswordHint => 'At least 8 characters';

  @override
  String get authConfirmPassword => 'Confirm password';

  @override
  String get authConfirmPasswordHint => 'Repeat your password';

  @override
  String get authCreateAccountButton => 'Create An Account';

  @override
  String get authHaveAccount => 'Already have an account?';

  @override
  String get authCodeResent => 'A new code was sent to your email.';

  @override
  String get authPasswordUpdated =>
      'Password updated. Sign in with your new password.';

  @override
  String get authAccountApproved => 'Your account is approved. Welcome!';

  @override
  String get authApplicationRejectedInfo => 'Your application was rejected.';

  @override
  String get authStillUnderReview => 'Your account is still under review.';

  @override
  String get authFileReadError => 'Could not read this file. Try another one.';

  @override
  String get authFileTooLarge => 'The file is too large (max 10 MB).';

  @override
  String authCbeUploadFailed(String error) {
    return 'Account created, but the CBE document could not be uploaded: $error';
  }

  @override
  String get chatMessagesTitle => 'Messages';

  @override
  String get chatListEmptyTitle => 'No conversations yet';

  @override
  String get chatListEmptyMessage =>
      'Your chats with customers and technicians will appear here.';

  @override
  String get chatTyping => 'typing…';

  @override
  String get chatConversationFallback => 'Conversation';

  @override
  String get chatNoMessagesYet => 'No messages yet';

  @override
  String get chatEmptyMessage => 'Say hello to start the conversation.';

  @override
  String get chatAttachment => 'Attachment';

  @override
  String get chatPhoto => 'Photo';

  @override
  String chatPreviewQuotation(String title) {
    return 'Quotation: $title';
  }

  @override
  String get chatPhotoLibrary => 'Photo library';

  @override
  String get chatTakePhoto => 'Take a photo';

  @override
  String get chatAttachPhoto => 'Attach photo';

  @override
  String get chatSendQuotation => 'Send quotation';

  @override
  String get chatMessageHint => 'Write a message…';

  @override
  String get chatFileCannotOpen => 'This file cannot be opened.';

  @override
  String get chatPaymentConfirming =>
      'Payment received. Stripe is confirming it; your job will update in a moment.';

  @override
  String get chatPaymentBooked => 'Payment received. Your job is booked.';

  @override
  String get chatQuotationAcceptedPayLater =>
      'Quotation accepted. You can finish the payment from your activity.';

  @override
  String get chatPaymentFailed =>
      'Payment failed. Try again from your activity.';

  @override
  String get chatDeclineTitle => 'Decline quotation?';

  @override
  String chatDeclineMessage(String title) {
    return 'The technician will be told that you declined \"$title\".';
  }

  @override
  String get chatDecline => 'Decline';

  @override
  String get chatQuotationDeclined => 'Quotation declined.';

  @override
  String get chatWithdrawTitle => 'Withdraw quotation?';

  @override
  String chatWithdrawMessage(String title) {
    return 'The customer will no longer be able to accept \"$title\".';
  }

  @override
  String get chatWithdraw => 'Withdraw';

  @override
  String get chatQuotationWithdrawn => 'Quotation withdrawn.';

  @override
  String get chatQuotationSent => 'Quotation sent.';

  @override
  String get chatTitleRequired => 'Title is required';

  @override
  String get chatHoursRequired => 'Labour hours is required';

  @override
  String get chatHoursMin => 'Labour hours must be at least 0.25';

  @override
  String get chatRateRequired => 'Hourly rate is required';

  @override
  String get chatRateMin => 'Hourly rate must be at least 0';

  @override
  String get chatAmountMin => 'Amount must be at least 0';

  @override
  String get chatEnterNumber => 'Enter a number';

  @override
  String chatLabourLine(String hours, String rate) {
    return 'Labour ($hours h × $rate)';
  }

  @override
  String get chatLabour => 'Labour';

  @override
  String get chatParts => 'Parts';

  @override
  String get chatMaterial => 'Material';

  @override
  String get chatSubtotal => 'Subtotal';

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
  String get chatTotal => 'Total';

  @override
  String get chatAcceptAndPay => 'Accept & pay';

  @override
  String get chatStatusSent => 'Awaiting decision';

  @override
  String get chatStatusAccepted => 'Accepted';

  @override
  String get chatStatusDeclined => 'Declined';

  @override
  String get chatStatusWithdrawn => 'Withdrawn';

  @override
  String get chatQuoteTitleLabel => 'Title';

  @override
  String get chatQuoteTitleHint => 'e.g. Boiler repair';

  @override
  String get chatQuoteDescriptionLabel => 'Description (optional)';

  @override
  String get chatQuoteDescriptionHint => 'What the work includes';

  @override
  String get chatQuoteHoursLabel => 'Labour hours';

  @override
  String get chatQuoteRateLabel => 'Hourly rate (€)';

  @override
  String get chatQuotePartsLabel => 'Parts (€)';

  @override
  String get chatQuoteMaterialLabel => 'Material (€)';

  @override
  String get chatQuoteFinalTotalNote =>
      'The final total is calculated by Belwork when the quotation is sent.';

  @override
  String get chatCloseImage => 'Close';

  @override
  String get commonContinue => 'Continue';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonRetry => 'Try again';

  @override
  String get commonOk => 'OK';

  @override
  String get commonDismiss => 'Dismiss';

  @override
  String get languageTitle => 'Choose your language';

  @override
  String get languageSubtitle => 'You can change it later in your profile.';

  @override
  String get languageMenu => 'Language';

  @override
  String get languageSaved => 'Language updated';

  @override
  String get coreAppTagline => 'Connecting skills, building trust';

  @override
  String get coreGenericError => 'Something went wrong. Please try again.';

  @override
  String get coreNoInternet =>
      'No internet connection. Check your network and try again.';

  @override
  String get coreSessionExpired =>
      'Your session has expired. Please sign in again.';

  @override
  String get coreRetry => 'Retry';

  @override
  String get coreGoHome => 'Go To Home';

  @override
  String get coreSubmit => 'Submit';

  @override
  String get coreSeeAll => 'See all';

  @override
  String get coreConfirm => 'Confirm';

  @override
  String get coreAppealFalseReview => 'False Review';

  @override
  String get coreAppealAbuse => 'Abuse';

  @override
  String get coreAppealOffTopic => 'Off Topic';

  @override
  String get coreAppealMisleading => 'Misleading';

  @override
  String get coreAppealPolicyViolation => 'Policy Violation';

  @override
  String get coreAppealSpam => 'Spam';

  @override
  String get coreAppealMistake => 'Mistake';

  @override
  String get coreAppealOther => 'Other';

  @override
  String get coreNoConnectionTitle => 'No connection';

  @override
  String get coreErrorNoInternetTitle => 'No internet connection';

  @override
  String get coreErrorTitle => 'Something went wrong';

  @override
  String get coreEmptyTitle => 'Nothing here yet';

  @override
  String get coreFieldRequired => 'This field is required';

  @override
  String coreValidationLabelRequired(String label) {
    return '$label is required';
  }

  @override
  String get coreValidationEmailRequired => 'Email is required';

  @override
  String get coreValidationEmailInvalid => 'Enter a valid email address';

  @override
  String get coreValidationPasswordRequired => 'Password is required';

  @override
  String coreValidationMinChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Use at least $count characters',
    );
    return '$_temp0';
  }

  @override
  String coreValidationMaxChars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Use at most $count characters',
    );
    return '$_temp0';
  }

  @override
  String get coreValidationConfirmPassword => 'Confirm your password';

  @override
  String get coreValidationPasswordsMismatch => 'Passwords do not match';

  @override
  String get coreValidationFullNameRequired => 'Full name is required';

  @override
  String get coreValidationFullNameShort => 'Enter your full name';

  @override
  String get coreValidationVatRequired => 'Corporate VAT is required';

  @override
  String get coreValidationVatInvalid =>
      'Enter a valid VAT number, e.g. BE0123456789';

  @override
  String get coreValidationPhoneRequired => 'Phone number is required';

  @override
  String get coreValidationPhoneInvalid => 'Enter a valid phone number';

  @override
  String get coreValidationValue => 'Value';

  @override
  String get coreValidationNumberInvalid => 'Enter a number';

  @override
  String coreValidationMin(String label, String min) {
    return '$label must be at least $min';
  }

  @override
  String coreValidationMax(String label, String max) {
    return '$label must be at most $max';
  }

  @override
  String get coreValidationOtp => 'Enter the 6-digit code';

  @override
  String get corePaymentsNotConfigured =>
      'Payments are not configured yet. Please try again later.';

  @override
  String get corePaymentFailed => 'Payment failed.';

  @override
  String get corePaymentFailedRetry => 'Payment failed. Please try again.';

  @override
  String get corePaymentNotStarted =>
      'Payment could not be started. Try again from the job.';

  @override
  String get corePhotoCameraDenied =>
      'Allow camera access in your phone settings to add pictures.';

  @override
  String get corePhotoGalleryDenied =>
      'Allow photo access in your phone settings to add pictures.';

  @override
  String get corePhotoCameraFailed => 'Could not open the camera.';

  @override
  String get corePhotoGalleryFailed => 'Could not open the gallery.';

  @override
  String get coreLinkPhoneFailed => 'Could not open the phone app.';

  @override
  String get coreLinkFailed => 'Could not open the link.';

  @override
  String coreHourly(String amount) {
    return '$amount/hr';
  }

  @override
  String get coreYesterday => 'Yesterday';

  @override
  String get coreJustNow => 'Just now';

  @override
  String coreMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min ago',
    );
    return '$_temp0';
  }

  @override
  String coreHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h ago',
    );
    return '$_temp0';
  }

  @override
  String coreDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get customerProfileTitle => 'Customer profile';

  @override
  String get customerProfileFallbackName => 'Customer';

  @override
  String get customerProfileReviewsHeading => 'Reviews about this customer';

  @override
  String get customerProfileEmptyTitle => 'No reviews yet';

  @override
  String get customerProfileEmptyMessage =>
      'Other providers have not reviewed this customer.';

  @override
  String get customerProfileChatQuote => 'Chat & send quote';

  @override
  String get customerProfileNoRatings => 'No ratings';

  @override
  String get errorNoInternetTitle => 'No Internet Connection';

  @override
  String get errorNoInternetMessage =>
      'No internet connection. Check your network and try again.';

  @override
  String get errorRetry => 'Retry';

  @override
  String get errorGoHome => 'Go To Home';

  @override
  String get errorNoDataTitle => 'Oops!';

  @override
  String get errorNoDataMessage => 'No data found here yet.';

  @override
  String get errorNotFoundTitle => 'We\'re Unable to Find This Page';

  @override
  String get errorNotFoundMessage =>
      'The page you are looking for was moved or no longer exists.';

  @override
  String get homeAllServices => 'All services';

  @override
  String get homeSearchServices => 'Search services';

  @override
  String get homeNoServices => 'No services yet';

  @override
  String get homeNoMatchingServices => 'No matching services';

  @override
  String get homeTryAnotherSearch => 'Try another search term.';

  @override
  String get homeEmptyMessage => 'Categories and artisans will appear here.';

  @override
  String get homeGoodMorning => 'Good morning';

  @override
  String get homeGoodAfternoon => 'Good afternoon';

  @override
  String get homeGoodEvening => 'Good evening';

  @override
  String get homeWelcome => 'Welcome';

  @override
  String homeHiName(String name) {
    return 'Hi, $name';
  }

  @override
  String get homeNotifications => 'Notifications';

  @override
  String get homeServiceCategories => 'Service categories';

  @override
  String get homeSeeAll => 'See all';

  @override
  String get homeRecommendedArtisans => 'Recommended artisans';

  @override
  String get homeViewAll => 'View all';

  @override
  String get homeInquireQuote => 'Inquire quote';

  @override
  String get homeService247 => '24/7 SERVICE';

  @override
  String get homeUrgentHelp => 'Need urgent help?';

  @override
  String get homeSosMessage =>
      'Send an SOS dispatch and nearby artisans will respond.';

  @override
  String get homeRequestDispatch => 'Request dispatch';

  @override
  String homeRatesFrom(String rate) {
    return 'Rates from $rate';
  }

  @override
  String get mainNavHome => 'Home';

  @override
  String get mainNavManage => 'Manage';

  @override
  String get mainNavPlanner => 'Planner';

  @override
  String get mainNavAgenda => 'Agenda';

  @override
  String get mainNavActivity => 'Activity';

  @override
  String get mainNavChat => 'Chat';

  @override
  String get mainNavProfile => 'Profile';

  @override
  String get manageTitle => 'Manage';

  @override
  String get manageHoursTitle => 'Working hours';

  @override
  String get manageHoursSubtitle => 'When customers can book you';

  @override
  String get manageOpens => 'Opens';

  @override
  String get manageCloses => 'Closes';

  @override
  String get manageSaveHours => 'Save hours';

  @override
  String get manageZoneTitle => 'Dispatch zone';

  @override
  String get manageZoneSubtitle => 'How far you travel for jobs';

  @override
  String manageDistanceKm(int km) {
    return '$km km';
  }

  @override
  String get manageSaveZone => 'Save zone';

  @override
  String get manageRouteTitle => 'Route opportunities';

  @override
  String get manageRouteSubtitle => 'Get offers for jobs along your route';

  @override
  String get manageRouteEnable => 'Enable route opportunities';

  @override
  String get manageCategoriesTitle => 'Categories';

  @override
  String get manageCategoriesSubtitle => 'Trades you work in';

  @override
  String get manageNoCategories => 'No categories available.';

  @override
  String get manageSaveCategories => 'Save categories';

  @override
  String get manageServicesTitle => 'Services';

  @override
  String get manageServicesSubtitle => 'Priced services you offer';

  @override
  String get manageNoServices => 'No services yet. Add your first service.';

  @override
  String get manageAddService => 'Add service';

  @override
  String get manageEditService => 'Edit service';

  @override
  String get manageLevelRegular => 'Regular';

  @override
  String get manageLevelEmergency => 'Emergency';

  @override
  String get manageEdit => 'Edit';

  @override
  String get manageDelete => 'Delete';

  @override
  String get manageDeleteServiceTitle => 'Delete service';

  @override
  String manageDeleteServiceMessage(String name) {
    return 'Remove \"$name\" from your services?';
  }

  @override
  String get manageVerificationTitle => 'Verification';

  @override
  String get manageVerificationSubtitle => 'VAT and CBE registration';

  @override
  String get manageVatLabel => 'Corporate VAT';

  @override
  String get manageSaveVat => 'Save VAT';

  @override
  String get manageCbeDocument => 'CBE document';

  @override
  String get manageNoDocument => 'No document uploaded';

  @override
  String get manageUploadNew => 'Upload new';

  @override
  String get manageStatusVerified => 'Verified';

  @override
  String get manageStatusBlocked => 'Blocked';

  @override
  String get manageStatusRejected => 'Rejected';

  @override
  String get manageStatusPending => 'Pending';

  @override
  String get manageHoursInvalid => 'Closing time must be after opening time.';

  @override
  String get manageHoursSaved => 'Working hours saved';

  @override
  String get manageZoneSaved => 'Dispatch zone saved';

  @override
  String get manageRouteSaved => 'Route opportunities saved';

  @override
  String get manageSelectCategory => 'Select at least one category.';

  @override
  String get manageCategoriesSaved => 'Categories saved';

  @override
  String get manageServiceAdded => 'Service added';

  @override
  String get manageServiceUpdated => 'Service updated';

  @override
  String get manageServiceRemoved => 'Service removed';

  @override
  String get manageVatRequired => 'Corporate VAT is required.';

  @override
  String get manageVatSaved => 'VAT number saved';

  @override
  String get manageFilePickerError => 'Could not open the file picker.';

  @override
  String get manageCbeUploaded => 'CBE document uploaded';

  @override
  String get manageFileReadError => 'Could not read the selected file.';

  @override
  String get manageServiceName => 'Service name';

  @override
  String get manageServiceNameHint => 'e.g. Boiler maintenance';

  @override
  String get managePriceLabel => 'Price (€)';

  @override
  String get managePrice => 'Price';

  @override
  String get manageLevel => 'Level';

  @override
  String get manageSaveChanges => 'Save changes';

  @override
  String get modelsRoleCustomer => 'Customer';

  @override
  String get modelsRoleTechnician => 'Technician';

  @override
  String get modelsRoleEmployee => 'Employee';

  @override
  String get modelsRoleCompanyAdmin => 'Company admin';

  @override
  String get modelsRoleAdmin => 'Admin';

  @override
  String get modelsJobAwaitingPayment => 'Awaiting payment';

  @override
  String get modelsJobEscrowFunded => 'Escrow funded';

  @override
  String get modelsJobAssigned => 'Assigned';

  @override
  String get modelsJobInProgress => 'In progress';

  @override
  String get modelsJobEvidenceSubmitted => 'Evidence submitted';

  @override
  String get modelsJobCompleted => 'Completed';

  @override
  String get modelsJobPaidOut => 'Paid out';

  @override
  String get modelsJobDisputed => 'Disputed';

  @override
  String get modelsJobRefunded => 'Refunded';

  @override
  String get modelsJobCancelled => 'Cancelled';

  @override
  String get modelsQuotationAwaitingDecision => 'Awaiting decision';

  @override
  String get modelsQuotationAccepted => 'Accepted';

  @override
  String get modelsQuotationDeclined => 'Declined';

  @override
  String get modelsQuotationWithdrawn => 'Withdrawn';

  @override
  String get modelsAppealUnderReview => 'Under review';

  @override
  String get modelsAppealReviewRemoved => 'Review removed';

  @override
  String get modelsAppealDismissed => 'Dismissed';

  @override
  String get modelsAssetDispatch => 'Dispatch';

  @override
  String get modelsAssetAnnualRecurring => 'Annual recurring';

  @override
  String get modelsPeriodMonth => 'month';

  @override
  String modelsPeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
    );
    return '$_temp0';
  }

  @override
  String get modelsArtisanCompany => 'Company';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsMarkAllRead => 'Mark all read';

  @override
  String get notificationsEmptyTitle => 'No notifications';

  @override
  String get notificationsEmptyMessage =>
      'Updates about your jobs and messages will appear here.';

  @override
  String get notificationsDelete => 'Delete';

  @override
  String get opportunitiesHello => 'Hello';

  @override
  String opportunitiesHelloName(String name) {
    return 'Hello, $name';
  }

  @override
  String get opportunitiesSubtitle => 'Opportunities along my route';

  @override
  String get opportunitiesNotifications => 'Notifications';

  @override
  String get opportunitiesFilterAll => 'All';

  @override
  String get opportunitiesAnnualRecurring => 'Annual recurring';

  @override
  String get opportunitiesDispatch => 'Dispatch';

  @override
  String get opportunitiesEmptyTitle => 'No opportunities right now';

  @override
  String get opportunitiesEmptyMessage =>
      'New requests near your route will appear here.';

  @override
  String get opportunitiesUrgencyLow => 'Low';

  @override
  String get opportunitiesUrgencyMedium => 'Medium';

  @override
  String get opportunitiesUrgencyHigh => 'High';

  @override
  String get plannerTitle => 'Planner';

  @override
  String get plannerAddAsset => 'Add asset';

  @override
  String get plannerEditAsset => 'Edit asset';

  @override
  String get plannerEmptyTitle => 'No assets yet';

  @override
  String get plannerEmptyMessage =>
      'Add your boiler, roof or any equipment to plan inspections and receive offers.';

  @override
  String get plannerUncategorised => 'Uncategorised';

  @override
  String get plannerUrgency => 'Urgency';

  @override
  String get plannerUrgencyHigh => 'High';

  @override
  String get plannerUrgencyMedium => 'Medium';

  @override
  String get plannerUrgencyLow => 'Low';

  @override
  String get plannerUrgencyHighTag => 'High urgency';

  @override
  String get plannerUrgencyMediumTag => 'Medium urgency';

  @override
  String get plannerUrgencyLowTag => 'Low urgency';

  @override
  String get plannerKindAnnualRecurring => 'Annual recurring';

  @override
  String get plannerKindAnnual => 'Annual';

  @override
  String get plannerKindDispatch => 'Dispatch';

  @override
  String plannerOffersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offers',
      one: '1 offer',
    );
    return '$_temp0';
  }

  @override
  String get plannerAssetName => 'Asset name';

  @override
  String get plannerAssetNameRequired => 'Asset name is required';

  @override
  String get plannerAssetNameHint => 'e.g. Gas boiler, Roof, Heat pump';

  @override
  String get plannerType => 'Type';

  @override
  String get plannerAnnualHelp =>
      'Yearly inspection: we remind you and providers before the date.';

  @override
  String get plannerDispatchHelp =>
      'One-off request: providers near you are notified now.';

  @override
  String get plannerMonth => 'Month';

  @override
  String get plannerDay => 'Day';

  @override
  String get plannerChooseMonth => 'Choose a month';

  @override
  String get plannerChooseDay => 'Choose a day';

  @override
  String get plannerCategory => 'Category';

  @override
  String get plannerChooseCategory => 'Choose a category';

  @override
  String get plannerCategoriesError => 'Could not load categories.';

  @override
  String get plannerRetry => 'Retry';

  @override
  String get plannerDescription => 'Description';

  @override
  String get plannerDescriptionHint =>
      'Brand, model, age, what needs to be done...';

  @override
  String get plannerAddress => 'Address';

  @override
  String get plannerAddressHint => 'Street, number, postcode, city';

  @override
  String get plannerPhotos => 'Photos';

  @override
  String get plannerAddPhoto => 'Add';

  @override
  String get plannerSaveChanges => 'Save changes';

  @override
  String plannerMaxPhotos(int max) {
    return 'You can add up to $max photos.';
  }

  @override
  String get plannerAssetUpdated => 'Asset updated.';

  @override
  String get plannerAssetAdded =>
      'Asset added. Providers near you can now send offers.';

  @override
  String get plannerPaymentConfirming =>
      'Payment received. Stripe is confirming it; your job will update in a moment.';

  @override
  String get plannerPaidMessage =>
      'Offer accepted and paid. The money is held in escrow until you validate the work.';

  @override
  String get plannerPaidTitle => 'Paid';

  @override
  String get plannerPaymentCancelled =>
      'Offer accepted. Payment was cancelled; you can pay later from Activity.';

  @override
  String get plannerPaymentFailedMessage =>
      'Payment failed. You can retry from Activity.';

  @override
  String get plannerPaymentFailedTitle => 'Payment failed';

  @override
  String get plannerNoConversation =>
      'No conversation is linked to this offer.';

  @override
  String get plannerDeleteTitle => 'Delete asset?';

  @override
  String plannerDeleteMessage(String name) {
    return '\"$name\" and its open requests will be removed.';
  }

  @override
  String get plannerDelete => 'Delete';

  @override
  String get plannerAssetDeleted => 'Asset deleted.';

  @override
  String get plannerEdit => 'Edit';

  @override
  String get plannerTargetDate => 'Target date';

  @override
  String get plannerEveryYearOn => 'Every year on';

  @override
  String get plannerStatus => 'Status';

  @override
  String get plannerStatusOpen => 'Open';

  @override
  String get plannerStatusInProgress => 'In progress';

  @override
  String get plannerStatusClosed => 'Closed';

  @override
  String get plannerOffers => 'Offers';

  @override
  String get plannerNoOffers =>
      'No offers yet. Providers near you will send a Devis soon.';

  @override
  String plannerLabour(String hours, String rate) {
    return 'Labour ($hours h × $rate)';
  }

  @override
  String get plannerParts => 'Parts';

  @override
  String get plannerMaterials => 'Materials';

  @override
  String get plannerSubtotal => 'Subtotal';

  @override
  String plannerVat(String rate) {
    return 'VAT $rate%';
  }

  @override
  String get plannerChat => 'Chat';

  @override
  String get plannerAcceptPay => 'Accept & pay';

  @override
  String get plannerQuoteAwaiting => 'Awaiting decision';

  @override
  String get plannerQuoteAccepted => 'Accepted';

  @override
  String get plannerQuoteDeclined => 'Declined';

  @override
  String get plannerQuoteWithdrawn => 'Withdrawn';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileMenuEditProfile => 'Edit profile';

  @override
  String get profileMenuPassword => 'Password';

  @override
  String get profileMenuMyRating => 'My rating';

  @override
  String get profileMenuSubscription => 'Subscription';

  @override
  String get profileMenuPayoutHistory => 'Payout history';

  @override
  String get profileMenuRegionalSubsidy => 'Regional subsidy';

  @override
  String get profileMenuPrivacy => 'Privacy & policies';

  @override
  String get profileMenuSupport => 'Contact support';

  @override
  String get profileSupportEmailSubject => 'Belwork support';

  @override
  String get profileMenuDeleteAccount => 'Delete account';

  @override
  String get profileLogOut => 'Log out';

  @override
  String get profileLogOutConfirm => 'Are you sure you want to log out?';

  @override
  String get profileDeleteDialogTitle => 'Delete account?';

  @override
  String get profileDeleteDialogMessage =>
      'This cannot be undone. Your account and personal data will be permanently removed.';

  @override
  String get profileDeleteConfirmButton => 'Delete';

  @override
  String get profileDeleteSuccess => 'Your account has been deleted';

  @override
  String get profileDeleteBeforeContinue => 'Before you continue';

  @override
  String get profileDeleteWarningProfile =>
      'Your profile, photos and personal details will be permanently removed.';

  @override
  String get profileDeleteWarningHistory =>
      'Your job history, quotations and messages will no longer be accessible.';

  @override
  String get profileDeleteWarningSubscription =>
      'Any active subscription will be cancelled.';

  @override
  String get profileDeleteWarningPending =>
      'Pending payouts or open jobs may prevent deletion until they are settled.';

  @override
  String get profileDeleteWarningUndone => 'This action cannot be undone.';

  @override
  String profileDeleteTypeToConfirm(String word) {
    return 'Type $word to confirm';
  }

  @override
  String get profileDeleteMyAccount => 'Delete my account';

  @override
  String get profilePayoutSetupFailed =>
      'Could not start payout setup. Please try again.';

  @override
  String get profileWithdrawTitle => 'Withdraw earnings';

  @override
  String profileWithdrawMessage(String amount) {
    return 'Transfer $amount to your payout account?';
  }

  @override
  String get profileWithdrawConfirm => 'Withdraw';

  @override
  String get profileWithdrawSuccess => 'Withdrawal requested';

  @override
  String profileWithdrawAmount(String amount) {
    return 'Withdraw $amount';
  }

  @override
  String get profilePayouts => 'Payouts';

  @override
  String get profilePayoutsEmptyTitle => 'No payouts yet';

  @override
  String get profilePayoutsEmptyMessage => 'Your payouts will be listed here.';

  @override
  String get profileNetEarning => 'Net earning';

  @override
  String get profilePending => 'Pending';

  @override
  String profilePaidJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paid jobs',
      one: '1 paid job',
    );
    return '$_temp0';
  }

  @override
  String profilePendingJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pending jobs',
      one: '1 pending job',
    );
    return '$_temp0';
  }

  @override
  String get profilePayoutFinishSetup =>
      'Finish setting up your payout account to receive your earnings.';

  @override
  String get profilePayoutStartSetup =>
      'Set up a payout account to receive your earnings.';

  @override
  String get profileSetUpPayouts => 'Set up payouts';

  @override
  String get profileMethodStandard => 'Standard';

  @override
  String get profileMethodInstant => 'Instant';

  @override
  String get profileStatusActive => 'Active';

  @override
  String get profileStatusTrialing => 'Trialing';

  @override
  String get profileStatusPastDue => 'Past due';

  @override
  String get profileStatusCanceled => 'Canceled';

  @override
  String get profileStatusIncomplete => 'Incomplete';

  @override
  String get profileStatusUnpaid => 'Unpaid';

  @override
  String get profileStatusPaid => 'Paid';

  @override
  String get profileStatusInTransit => 'In transit';

  @override
  String get profileStatusFailed => 'Failed';

  @override
  String get profileStatusProcessing => 'Processing';

  @override
  String get profileStatusCompleted => 'Completed';

  @override
  String get profileStatusSucceeded => 'Succeeded';

  @override
  String profileMaxChars(int max) {
    return 'Use at most $max characters';
  }

  @override
  String get profilePhotoUpdated => 'Profile photo updated';

  @override
  String get profilePhotoUploadFailed =>
      'Could not upload the photo. Please try again.';

  @override
  String get profileUpdated => 'Profile updated';

  @override
  String get profileTakePhoto => 'Take a photo';

  @override
  String get profileChooseFromGallery => 'Choose from gallery';

  @override
  String get profileFullName => 'Full name';

  @override
  String get profileFullNameHint => 'Your full name';

  @override
  String get profilePhone => 'Phone';

  @override
  String get profileAddress => 'Address';

  @override
  String get profileAddressHint => 'Street, number, city';

  @override
  String get profileBio => 'Bio';

  @override
  String get profileBioHint => 'Tell people a little about yourself';

  @override
  String get profileSaveChanges => 'Save changes';

  @override
  String get profileChooseReason => 'Choose a reason';

  @override
  String get profileAppealSubmitted => 'Your appeal has been submitted';

  @override
  String get profileAppealReview => 'Appeal review';

  @override
  String get profileAppealSheetSubtitle =>
      'Tell us why this review should be checked by our team.';

  @override
  String get profileReason => 'Reason';

  @override
  String get profileDescriptionOptional => 'Description (optional)';

  @override
  String get profileDescriptionHint => 'Add details for the moderator';

  @override
  String get profileSubmitAppeal => 'Submit appeal';

  @override
  String get profileAppeals => 'Appeals';

  @override
  String get profileAppealAction => 'Appeal';

  @override
  String profileAppealStatusChip(String status) {
    return 'Appeal: $status';
  }

  @override
  String profileReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return '$_temp0';
  }

  @override
  String get profileReviewsEmptyTitle => 'No reviews yet';

  @override
  String get profileReviewsEmptyMessage =>
      'Reviews from completed jobs appear here.';

  @override
  String get profileAppealStatusOpen => 'Under review';

  @override
  String get profileAppealStatusRemoved => 'Review removed';

  @override
  String get profileAppealStatusDismissed => 'Dismissed';

  @override
  String get profileReasonFalseReview => 'False Review';

  @override
  String get profileReasonAbuse => 'Abuse';

  @override
  String get profileReasonOffTopic => 'Off Topic';

  @override
  String get profileReasonMisleading => 'Misleading';

  @override
  String get profileReasonPolicyViolation => 'Policy Violation';

  @override
  String get profileReasonSpam => 'Spam';

  @override
  String get profileReasonMistake => 'Mistake';

  @override
  String get profileReasonOther => 'Other';

  @override
  String get profileAppealStatusTitle => 'Appeal status';

  @override
  String get profileAppealsEmptyTitle => 'No appeals';

  @override
  String get profileAppealsEmptyMessage =>
      'Appeals you send about reviews appear here.';

  @override
  String get profileReviewLabel => 'Review';

  @override
  String profileReviewWithCode(String code) {
    return 'Review $code';
  }

  @override
  String get profileCurrentPasswordRequired => 'Current password is required';

  @override
  String get profilePasswordSameAsCurrent =>
      'Choose a password different from the current one';

  @override
  String get profilePasswordChanged => 'Your password has been changed';

  @override
  String get profileTempPasswordNotice =>
      'You signed in with a temporary password. Please choose a new password to continue. Enter the temporary password as your current password.';

  @override
  String get profileCurrentPassword => 'Current password';

  @override
  String get profileCurrentPasswordHint => 'Enter your current password';

  @override
  String get profileNewPassword => 'New password';

  @override
  String get profileNewPasswordHint => 'At least 8 characters';

  @override
  String get profileConfirmNewPassword => 'Confirm new password';

  @override
  String get profileConfirmNewPasswordHint => 'Repeat the new password';

  @override
  String get profileUpdatePassword => 'Update password';

  @override
  String get profileNoPolicy => 'No policy published yet';

  @override
  String get profilePrivacyPolicy => 'Privacy policy';

  @override
  String profileLastUpdated(String date) {
    return 'Last updated $date';
  }

  @override
  String get profileRegionAll => 'All';

  @override
  String get profileRegionBrussels => 'Brussels';

  @override
  String get profileRegionFlanders => 'Flanders';

  @override
  String get profileRegionWallonia => 'Wallonia';

  @override
  String get profileSubsidiesEmptyTitle => 'No subsidies found';

  @override
  String get profileSubsidiesEmptyMessage => 'Try another region.';

  @override
  String profileUpTo(String amount) {
    return 'Up to $amount';
  }

  @override
  String get profileLearnMore => 'Learn more';

  @override
  String profileSubscribedTo(String name) {
    return 'You are now subscribed to $name';
  }

  @override
  String get profilePaymentCancelled => 'Payment cancelled';

  @override
  String get profilePaymentFailed => 'Payment failed. Please try again.';

  @override
  String get profileCancelSubscription => 'Cancel subscription';

  @override
  String get profileCancelSubscriptionMessage =>
      'Your plan stays active until the end of the current period, then it will not renew.';

  @override
  String get profileKeepPlan => 'Keep plan';

  @override
  String get profileSubscriptionEnding =>
      'Your subscription will end at the end of the period';

  @override
  String get profileSubscriptionsUnavailable =>
      'Subscriptions are not available right now. All features are free to use.';

  @override
  String get profilePlans => 'Plans';

  @override
  String get profileNoPlans => 'No plans available.';

  @override
  String get profileCurrentPlan => 'Current plan';

  @override
  String get profilePlanPremium => 'Premium';

  @override
  String get profilePlanFree => 'Free';

  @override
  String profileEndsOn(String date) {
    return 'Ends on $date (will not renew)';
  }

  @override
  String profileRenewsOn(String date) {
    return 'Renews on $date';
  }

  @override
  String profileUpToAssets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Up to $count assets',
    );
    return '$_temp0';
  }

  @override
  String profileMessagesPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages per day',
    );
    return '$_temp0';
  }

  @override
  String get profileStatusCurrent => 'Current';

  @override
  String get profileSubscribe => 'Subscribe';

  @override
  String get profilePeriodMonth => 'month';

  @override
  String profilePeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
    );
    return '$_temp0';
  }

  @override
  String get splashTagline => 'Connecting skills, building trust';
}
