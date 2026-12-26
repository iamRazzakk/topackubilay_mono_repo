import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bg'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('tr'),
    Locale('uk'),
  ];

  /// No description provided for @activityTitle.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activityTitle;

  /// No description provided for @activityFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get activityFilterAll;

  /// No description provided for @activityFilterAwaitingPayment.
  ///
  /// In en, this message translates to:
  /// **'Awaiting payment'**
  String get activityFilterAwaitingPayment;

  /// No description provided for @activityFilterInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get activityFilterInProgress;

  /// No description provided for @activityFilterCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get activityFilterCompleted;

  /// No description provided for @activityEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No jobs yet'**
  String get activityEmptyTitle;

  /// No description provided for @activityEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Accept a Devis from a provider and your jobs will appear here.'**
  String get activityEmptyMessage;

  /// No description provided for @activityProvider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get activityProvider;

  /// No description provided for @activityPayNow.
  ///
  /// In en, this message translates to:
  /// **'Pay now'**
  String get activityPayNow;

  /// No description provided for @activityPaymentProcessingMessage.
  ///
  /// In en, this message translates to:
  /// **'Payment received. Stripe is confirming it; your job will update in a moment.'**
  String get activityPaymentProcessingMessage;

  /// No description provided for @activityPaymentProcessingTitle.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get activityPaymentProcessingTitle;

  /// No description provided for @activityPaymentPaidMessage.
  ///
  /// In en, this message translates to:
  /// **'Payment received. The money is held safely in escrow.'**
  String get activityPaymentPaidMessage;

  /// No description provided for @activityPaymentPaidTitle.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get activityPaymentPaidTitle;

  /// No description provided for @activityPaymentCancelled.
  ///
  /// In en, this message translates to:
  /// **'Payment cancelled. You can pay later from Activity.'**
  String get activityPaymentCancelled;

  /// No description provided for @activityPaymentFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Payment failed. Please try again.'**
  String get activityPaymentFailedMessage;

  /// No description provided for @activityPaymentFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment failed'**
  String get activityPaymentFailedTitle;

  /// No description provided for @activityJobNotFound.
  ///
  /// In en, this message translates to:
  /// **'This job could not be found.'**
  String get activityJobNotFound;

  /// No description provided for @activityValidateDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Validate & release payment?'**
  String get activityValidateDialogTitle;

  /// No description provided for @activityValidateDialogMessage.
  ///
  /// In en, this message translates to:
  /// **'The money held in escrow will be released to the provider. This cannot be undone.'**
  String get activityValidateDialogMessage;

  /// No description provided for @activityReleasePayment.
  ///
  /// In en, this message translates to:
  /// **'Release payment'**
  String get activityReleasePayment;

  /// No description provided for @activityWorkValidated.
  ///
  /// In en, this message translates to:
  /// **'Work validated. The payment is released to the provider.'**
  String get activityWorkValidated;

  /// No description provided for @activityRevisionDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Request a revision'**
  String get activityRevisionDialogTitle;

  /// No description provided for @activityRevisionDialogHint.
  ///
  /// In en, this message translates to:
  /// **'Explain what still needs to be done'**
  String get activityRevisionDialogHint;

  /// No description provided for @activitySend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get activitySend;

  /// No description provided for @activityRevisionRequested.
  ///
  /// In en, this message translates to:
  /// **'Revision requested. The provider has been notified.'**
  String get activityRevisionRequested;

  /// No description provided for @activityDisputeDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Open a dispute'**
  String get activityDisputeDialogTitle;

  /// No description provided for @activityDisputeDialogHint.
  ///
  /// In en, this message translates to:
  /// **'Describe the problem (at least 3 characters)'**
  String get activityDisputeDialogHint;

  /// No description provided for @activityOpenDispute.
  ///
  /// In en, this message translates to:
  /// **'Open dispute'**
  String get activityOpenDispute;

  /// No description provided for @activityDisputeTooShort.
  ///
  /// In en, this message translates to:
  /// **'Please describe the problem in at least 3 characters.'**
  String get activityDisputeTooShort;

  /// No description provided for @activityDisputeOpened.
  ///
  /// In en, this message translates to:
  /// **'Dispute opened. Our team will review it and contact you.'**
  String get activityDisputeOpened;

  /// No description provided for @activityCancelDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this job?'**
  String get activityCancelDialogTitle;

  /// No description provided for @activityCancelDialogMessage.
  ///
  /// In en, this message translates to:
  /// **'The job will be cancelled and the provider notified. This cannot be undone.'**
  String get activityCancelDialogMessage;

  /// No description provided for @activityCancelJob.
  ///
  /// In en, this message translates to:
  /// **'Cancel job'**
  String get activityCancelJob;

  /// No description provided for @activityKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get activityKeep;

  /// No description provided for @activityJobCancelled.
  ///
  /// In en, this message translates to:
  /// **'The job was cancelled.'**
  String get activityJobCancelled;

  /// No description provided for @activityInvoiceOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the invoice.'**
  String get activityInvoiceOpenFailed;

  /// No description provided for @activityReviewThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your review!'**
  String get activityReviewThanks;

  /// No description provided for @activityTaskEvidenceTitle.
  ///
  /// In en, this message translates to:
  /// **'Task evidence'**
  String get activityTaskEvidenceTitle;

  /// No description provided for @activityEvidence.
  ///
  /// In en, this message translates to:
  /// **'Evidence'**
  String get activityEvidence;

  /// No description provided for @activityNoEvidence.
  ///
  /// In en, this message translates to:
  /// **'No evidence has been submitted yet.'**
  String get activityNoEvidence;

  /// No description provided for @activityWorkSummary.
  ///
  /// In en, this message translates to:
  /// **'Work summary'**
  String get activityWorkSummary;

  /// No description provided for @activityNoSummary.
  ///
  /// In en, this message translates to:
  /// **'No summary provided.'**
  String get activityNoSummary;

  /// No description provided for @activityNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get activityNote;

  /// No description provided for @activitySubmittedAt.
  ///
  /// In en, this message translates to:
  /// **'Submitted {date}'**
  String activitySubmittedAt(String date);

  /// No description provided for @activityRevisionHistory.
  ///
  /// In en, this message translates to:
  /// **'Revision history'**
  String get activityRevisionHistory;

  /// No description provided for @activityValidateButton.
  ///
  /// In en, this message translates to:
  /// **'Validate & release payment'**
  String get activityValidateButton;

  /// No description provided for @activityRequestRevision.
  ///
  /// In en, this message translates to:
  /// **'Request revision'**
  String get activityRequestRevision;

  /// No description provided for @activityWorkDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Work details'**
  String get activityWorkDetailsTitle;

  /// No description provided for @activityAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get activityAmount;

  /// No description provided for @activitySubtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get activitySubtotal;

  /// No description provided for @activityVat.
  ///
  /// In en, this message translates to:
  /// **'VAT'**
  String get activityVat;

  /// No description provided for @activityTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get activityTotal;

  /// No description provided for @activityEscrowTracker.
  ///
  /// In en, this message translates to:
  /// **'Escrow tracker'**
  String get activityEscrowTracker;

  /// No description provided for @activityPayAmount.
  ///
  /// In en, this message translates to:
  /// **'Pay {amount}'**
  String activityPayAmount(String amount);

  /// No description provided for @activityReviewEvidence.
  ///
  /// In en, this message translates to:
  /// **'Review evidence'**
  String get activityReviewEvidence;

  /// No description provided for @activityLeaveReview.
  ///
  /// In en, this message translates to:
  /// **'Leave a review'**
  String get activityLeaveReview;

  /// No description provided for @activityDownloadInvoice.
  ///
  /// In en, this message translates to:
  /// **'Download invoice'**
  String get activityDownloadInvoice;

  /// No description provided for @activityOpenChat.
  ///
  /// In en, this message translates to:
  /// **'Open chat'**
  String get activityOpenChat;

  /// No description provided for @activityCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get activityCategory;

  /// No description provided for @activityAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get activityAddress;

  /// No description provided for @activityScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get activityScheduled;

  /// No description provided for @activityCreated.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get activityCreated;

  /// No description provided for @activityCompletedOn.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get activityCompletedOn;

  /// No description provided for @activityStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total} · {label}'**
  String activityStepOf(int step, int total, String label);

  /// No description provided for @activityStatusAwaitingPayment.
  ///
  /// In en, this message translates to:
  /// **'Awaiting payment'**
  String get activityStatusAwaitingPayment;

  /// No description provided for @activityStatusEscrowFunded.
  ///
  /// In en, this message translates to:
  /// **'Escrow funded'**
  String get activityStatusEscrowFunded;

  /// No description provided for @activityStatusAssigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned'**
  String get activityStatusAssigned;

  /// No description provided for @activityStatusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get activityStatusInProgress;

  /// No description provided for @activityStatusEvidenceSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Evidence submitted'**
  String get activityStatusEvidenceSubmitted;

  /// No description provided for @activityStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get activityStatusCompleted;

  /// No description provided for @activityStatusPaidOut.
  ///
  /// In en, this message translates to:
  /// **'Paid out'**
  String get activityStatusPaidOut;

  /// No description provided for @activityStatusDisputed.
  ///
  /// In en, this message translates to:
  /// **'Disputed'**
  String get activityStatusDisputed;

  /// No description provided for @activityStatusRefunded.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get activityStatusRefunded;

  /// No description provided for @activityStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get activityStatusCancelled;

  /// No description provided for @activityRateTitle.
  ///
  /// In en, this message translates to:
  /// **'Rate the work'**
  String get activityRateTitle;

  /// No description provided for @activityChooseRating.
  ///
  /// In en, this message translates to:
  /// **'Choose a rating'**
  String get activityChooseRating;

  /// No description provided for @activityReviewHint.
  ///
  /// In en, this message translates to:
  /// **'Tell others about your experience (optional)'**
  String get activityReviewHint;

  /// No description provided for @activitySubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get activitySubmit;

  /// No description provided for @agendaTitlePlanner.
  ///
  /// In en, this message translates to:
  /// **'Planner'**
  String get agendaTitlePlanner;

  /// No description provided for @agendaTitleAssigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned deployment'**
  String get agendaTitleAssigned;

  /// No description provided for @agendaSegmentUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get agendaSegmentUpcoming;

  /// No description provided for @agendaSegmentInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get agendaSegmentInProgress;

  /// No description provided for @agendaSegmentReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get agendaSegmentReview;

  /// No description provided for @agendaSegmentDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get agendaSegmentDone;

  /// No description provided for @agendaEmptyUpcoming.
  ///
  /// In en, this message translates to:
  /// **'No upcoming jobs'**
  String get agendaEmptyUpcoming;

  /// Empty state of the "In progress" planner tab
  ///
  /// In en, this message translates to:
  /// **'No in progress jobs'**
  String get agendaEmptyInProgress;

  /// No description provided for @agendaEmptyReview.
  ///
  /// In en, this message translates to:
  /// **'No review jobs'**
  String get agendaEmptyReview;

  /// No description provided for @agendaEmptyDone.
  ///
  /// In en, this message translates to:
  /// **'No done jobs'**
  String get agendaEmptyDone;

  /// No description provided for @agendaEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Jobs will appear here as they move through this stage.'**
  String get agendaEmptyMessage;

  /// No description provided for @agendaStartJob.
  ///
  /// In en, this message translates to:
  /// **'Start job'**
  String get agendaStartJob;

  /// No description provided for @agendaStartJobMessage.
  ///
  /// In en, this message translates to:
  /// **'Start \"{title}\" now? The customer will be notified that work has begun.'**
  String agendaStartJobMessage(String title);

  /// No description provided for @agendaStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get agendaStart;

  /// No description provided for @agendaJobStarted.
  ///
  /// In en, this message translates to:
  /// **'Job started'**
  String get agendaJobStarted;

  /// No description provided for @agendaMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get agendaMap;

  /// No description provided for @agendaChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get agendaChat;

  /// No description provided for @agendaSubmitEvidence.
  ///
  /// In en, this message translates to:
  /// **'Submit evidence'**
  String get agendaSubmitEvidence;

  /// No description provided for @agendaJobNotFound.
  ///
  /// In en, this message translates to:
  /// **'This job could not be found.'**
  String get agendaJobNotFound;

  /// No description provided for @agendaMaxPhotos.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You can add up to 1 photo.} other{You can add up to {count} photos.}}'**
  String agendaMaxPhotos(int count);

  /// No description provided for @agendaWaitUploads.
  ///
  /// In en, this message translates to:
  /// **'Please wait until all photos are uploaded.'**
  String get agendaWaitUploads;

  /// No description provided for @agendaUploadsFailed.
  ///
  /// In en, this message translates to:
  /// **'Some photos failed to upload. Tap them to retry or remove them.'**
  String get agendaUploadsFailed;

  /// No description provided for @agendaEvidenceSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Evidence submitted. The customer will review your work.'**
  String get agendaEvidenceSubmitted;

  /// No description provided for @agendaEvidenceTitle.
  ///
  /// In en, this message translates to:
  /// **'Task evidence'**
  String get agendaEvidenceTitle;

  /// No description provided for @agendaEvidenceLocked.
  ///
  /// In en, this message translates to:
  /// **'Evidence can only be submitted while the job is in progress.'**
  String get agendaEvidenceLocked;

  /// No description provided for @agendaRevisionRequests.
  ///
  /// In en, this message translates to:
  /// **'Revision requests'**
  String get agendaRevisionRequests;

  /// No description provided for @agendaSubmittedReport.
  ///
  /// In en, this message translates to:
  /// **'Submitted report'**
  String get agendaSubmittedReport;

  /// No description provided for @agendaSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get agendaSummary;

  /// No description provided for @agendaNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get agendaNote;

  /// No description provided for @agendaFormTitle.
  ///
  /// In en, this message translates to:
  /// **'End task & submit evidence'**
  String get agendaFormTitle;

  /// No description provided for @agendaSummaryHint.
  ///
  /// In en, this message translates to:
  /// **'What happened?'**
  String get agendaSummaryHint;

  /// No description provided for @agendaNoteOptional.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get agendaNoteOptional;

  /// No description provided for @agendaNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Anything the customer should know'**
  String get agendaNoteHint;

  /// No description provided for @agendaPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get agendaPhotos;

  /// No description provided for @agendaUploadingProgress.
  ///
  /// In en, this message translates to:
  /// **'Uploading {uploading} of {total}…'**
  String agendaUploadingProgress(int uploading, int total);

  /// No description provided for @agendaSaveReport.
  ///
  /// In en, this message translates to:
  /// **'Save report'**
  String get agendaSaveReport;

  /// No description provided for @agendaAddPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get agendaAddPhoto;

  /// No description provided for @agendaTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get agendaTakePhoto;

  /// No description provided for @agendaChooseGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get agendaChooseGallery;

  /// No description provided for @artisanTitle.
  ///
  /// In en, this message translates to:
  /// **'Artisans'**
  String get artisanTitle;

  /// No description provided for @artisanFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get artisanFilterAll;

  /// No description provided for @artisanFilterTechnicians.
  ///
  /// In en, this message translates to:
  /// **'Technicians'**
  String get artisanFilterTechnicians;

  /// No description provided for @artisanFilterCompanies.
  ///
  /// In en, this message translates to:
  /// **'Companies'**
  String get artisanFilterCompanies;

  /// No description provided for @artisanEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No artisans found'**
  String get artisanEmptyTitle;

  /// No description provided for @artisanEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'No technicians or companies are available here yet.'**
  String get artisanEmptyMessage;

  /// No description provided for @artisanChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get artisanChat;

  /// No description provided for @artisanJobsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 job} other{{count} jobs}}'**
  String artisanJobsCount(int count);

  /// No description provided for @artisanCategoryCompany.
  ///
  /// In en, this message translates to:
  /// **'{category} · Company'**
  String artisanCategoryCompany(String category);

  /// No description provided for @artisanPriceFrom.
  ///
  /// In en, this message translates to:
  /// **'From {price}'**
  String artisanPriceFrom(String price);

  /// No description provided for @artisanCompany.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get artisanCompany;

  /// No description provided for @artisanTechnician.
  ///
  /// In en, this message translates to:
  /// **'Technician'**
  String get artisanTechnician;

  /// No description provided for @artisanChatRequestQuote.
  ///
  /// In en, this message translates to:
  /// **'Chat & request quote'**
  String get artisanChatRequestQuote;

  /// No description provided for @artisanNoProjects.
  ///
  /// In en, this message translates to:
  /// **'No projects yet'**
  String get artisanNoProjects;

  /// No description provided for @artisanNoReviews.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get artisanNoReviews;

  /// No description provided for @artisanHoursAlways.
  ///
  /// In en, this message translates to:
  /// **'Always'**
  String get artisanHoursAlways;

  /// No description provided for @artisanInQueue.
  ///
  /// In en, this message translates to:
  /// **'In queue'**
  String get artisanInQueue;

  /// No description provided for @artisanProjectsDone.
  ///
  /// In en, this message translates to:
  /// **'Projects done'**
  String get artisanProjectsDone;

  /// No description provided for @artisanOpenHours.
  ///
  /// In en, this message translates to:
  /// **'Open hours'**
  String get artisanOpenHours;

  /// No description provided for @artisanPriceFromLabel.
  ///
  /// In en, this message translates to:
  /// **'Price from'**
  String get artisanPriceFromLabel;

  /// No description provided for @artisanDispatchZone.
  ///
  /// In en, this message translates to:
  /// **'Dispatch zone'**
  String get artisanDispatchZone;

  /// No description provided for @artisanDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get artisanDistance;

  /// No description provided for @artisanPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get artisanPhone;

  /// No description provided for @artisanEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get artisanEmail;

  /// No description provided for @artisanTabServices.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get artisanTabServices;

  /// No description provided for @artisanTabOldProjects.
  ///
  /// In en, this message translates to:
  /// **'Old projects'**
  String get artisanTabOldProjects;

  /// No description provided for @artisanTabReviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get artisanTabReviews;

  /// No description provided for @artisanNoServices.
  ///
  /// In en, this message translates to:
  /// **'No services listed'**
  String get artisanNoServices;

  /// No description provided for @artisanEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency'**
  String get artisanEmergency;

  /// No description provided for @artisanRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get artisanRegular;

  /// No description provided for @artisanFromLower.
  ///
  /// In en, this message translates to:
  /// **'from'**
  String get artisanFromLower;

  /// No description provided for @artisanCompletedOn.
  ///
  /// In en, this message translates to:
  /// **'Completed {date}'**
  String artisanCompletedOn(String date);

  /// No description provided for @artisanViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get artisanViewDetails;

  /// No description provided for @artisanProjectDetails.
  ///
  /// In en, this message translates to:
  /// **'Project details'**
  String get artisanProjectDetails;

  /// No description provided for @artisanProjectNotFound.
  ///
  /// In en, this message translates to:
  /// **'Project not found'**
  String get artisanProjectNotFound;

  /// No description provided for @artisanProjectUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This project is no longer available.'**
  String get artisanProjectUnavailable;

  /// No description provided for @artisanStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get artisanStart;

  /// No description provided for @artisanEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get artisanEnd;

  /// No description provided for @artisanCustomerReview.
  ///
  /// In en, this message translates to:
  /// **'Customer review'**
  String get artisanCustomerReview;

  /// No description provided for @artisanStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get artisanStatusCompleted;

  /// No description provided for @artisanStatusPaidOut.
  ///
  /// In en, this message translates to:
  /// **'Paid out'**
  String get artisanStatusPaidOut;

  /// No description provided for @artisanProfileUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This profile is not available.'**
  String get artisanProfileUnavailable;

  /// No description provided for @artisanClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get artisanClose;

  /// No description provided for @authChooseRoleTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your role'**
  String get authChooseRoleTitle;

  /// No description provided for @authChooseRoleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How will you use Belwork?'**
  String get authChooseRoleSubtitle;

  /// No description provided for @authRoleCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get authRoleCustomer;

  /// No description provided for @authRoleCustomerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find trusted artisans'**
  String get authRoleCustomerSubtitle;

  /// No description provided for @authRoleTechnician.
  ///
  /// In en, this message translates to:
  /// **'Technician'**
  String get authRoleTechnician;

  /// No description provided for @authRoleTechnicianSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get jobs near you'**
  String get authRoleTechnicianSubtitle;

  /// No description provided for @authForgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPasswordTitle;

  /// No description provided for @authForgotPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we\'ll send you a 6-digit code.'**
  String get authForgotPasswordSubtitle;

  /// No description provided for @authEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmail;

  /// No description provided for @authSendCode.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get authSendCode;

  /// No description provided for @authLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get authLoginTitle;

  /// No description provided for @authLoginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get authLoginSubtitle;

  /// No description provided for @authPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPassword;

  /// No description provided for @authRememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get authRememberMe;

  /// No description provided for @authSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get authSignIn;

  /// No description provided for @authNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get authNoAccount;

  /// No description provided for @authSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get authSignUp;

  /// No description provided for @authPrivacyPolicies.
  ///
  /// In en, this message translates to:
  /// **'Privacy & policies'**
  String get authPrivacyPolicies;

  /// No description provided for @authResetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get authResetPasswordTitle;

  /// No description provided for @authResetPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the code sent to {email} and choose a new password.'**
  String authResetPasswordSubtitle(String email);

  /// No description provided for @authVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get authVerificationCode;

  /// No description provided for @authNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get authNewPassword;

  /// No description provided for @authConfirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get authConfirmNewPassword;

  /// No description provided for @authResendCodeIn.
  ///
  /// In en, this message translates to:
  /// **'Resend code in {seconds}s'**
  String authResendCodeIn(int seconds);

  /// No description provided for @authResendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get authResendCode;

  /// No description provided for @authApplicationRejected.
  ///
  /// In en, this message translates to:
  /// **'Application rejected'**
  String get authApplicationRejected;

  /// No description provided for @authAccountUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Account under review'**
  String get authAccountUnderReview;

  /// No description provided for @authApplicationNotApproved.
  ///
  /// In en, this message translates to:
  /// **'Your technician application was not approved.'**
  String get authApplicationNotApproved;

  /// No description provided for @authUnderReviewMessage.
  ///
  /// In en, this message translates to:
  /// **'Thanks for signing up, {name}! Our team is checking your VAT and CBE document. You can use Belwork as soon as your account is approved.'**
  String authUnderReviewMessage(String name);

  /// No description provided for @authRejectionReason.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String authRejectionReason(String reason);

  /// No description provided for @authCheckStatus.
  ///
  /// In en, this message translates to:
  /// **'Check status'**
  String get authCheckStatus;

  /// No description provided for @authLogOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get authLogOut;

  /// No description provided for @authRegisterTitle.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get authRegisterTitle;

  /// No description provided for @authRegisterTechnicianSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Technician account — reviewed by our team before activation'**
  String get authRegisterTechnicianSubtitle;

  /// No description provided for @authRegisterCustomerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Customer account'**
  String get authRegisterCustomerSubtitle;

  /// No description provided for @authCorporateEmail.
  ///
  /// In en, this message translates to:
  /// **'Corporate email'**
  String get authCorporateEmail;

  /// No description provided for @authFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get authFullName;

  /// No description provided for @authFullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Jane Doe'**
  String get authFullNameHint;

  /// No description provided for @authCorporateVat.
  ///
  /// In en, this message translates to:
  /// **'Corporate VAT'**
  String get authCorporateVat;

  /// No description provided for @authCbeRequirement.
  ///
  /// In en, this message translates to:
  /// **'CBE security requirement'**
  String get authCbeRequirement;

  /// No description provided for @authCbeUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload CBE document (PDF or image, max 10 MB)'**
  String get authCbeUpload;

  /// No description provided for @authCbeRequired.
  ///
  /// In en, this message translates to:
  /// **'The CBE document is required'**
  String get authCbeRequired;

  /// No description provided for @authPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get authPasswordHint;

  /// No description provided for @authConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get authConfirmPassword;

  /// No description provided for @authConfirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Repeat your password'**
  String get authConfirmPasswordHint;

  /// No description provided for @authCreateAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Create An Account'**
  String get authCreateAccountButton;

  /// No description provided for @authHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get authHaveAccount;

  /// No description provided for @authCodeResent.
  ///
  /// In en, this message translates to:
  /// **'A new code was sent to your email.'**
  String get authCodeResent;

  /// No description provided for @authPasswordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated. Sign in with your new password.'**
  String get authPasswordUpdated;

  /// No description provided for @authAccountApproved.
  ///
  /// In en, this message translates to:
  /// **'Your account is approved. Welcome!'**
  String get authAccountApproved;

  /// No description provided for @authApplicationRejectedInfo.
  ///
  /// In en, this message translates to:
  /// **'Your application was rejected.'**
  String get authApplicationRejectedInfo;

  /// No description provided for @authStillUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Your account is still under review.'**
  String get authStillUnderReview;

  /// No description provided for @authFileReadError.
  ///
  /// In en, this message translates to:
  /// **'Could not read this file. Try another one.'**
  String get authFileReadError;

  /// No description provided for @authFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The file is too large (max 10 MB).'**
  String get authFileTooLarge;

  /// No description provided for @authCbeUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Account created, but the CBE document could not be uploaded: {error}'**
  String authCbeUploadFailed(String error);

  /// No description provided for @chatMessagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get chatMessagesTitle;

  /// No description provided for @chatListEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get chatListEmptyTitle;

  /// No description provided for @chatListEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Your chats with customers and technicians will appear here.'**
  String get chatListEmptyMessage;

  /// No description provided for @chatTyping.
  ///
  /// In en, this message translates to:
  /// **'typing…'**
  String get chatTyping;

  /// No description provided for @chatConversationFallback.
  ///
  /// In en, this message translates to:
  /// **'Conversation'**
  String get chatConversationFallback;

  /// No description provided for @chatNoMessagesYet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get chatNoMessagesYet;

  /// No description provided for @chatEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Say hello to start the conversation.'**
  String get chatEmptyMessage;

  /// No description provided for @chatAttachment.
  ///
  /// In en, this message translates to:
  /// **'Attachment'**
  String get chatAttachment;

  /// No description provided for @chatPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get chatPhoto;

  /// No description provided for @chatPreviewQuotation.
  ///
  /// In en, this message translates to:
  /// **'Quotation: {title}'**
  String chatPreviewQuotation(String title);

  /// No description provided for @chatPhotoLibrary.
  ///
  /// In en, this message translates to:
  /// **'Photo library'**
  String get chatPhotoLibrary;

  /// No description provided for @chatTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get chatTakePhoto;

  /// No description provided for @chatAttachPhoto.
  ///
  /// In en, this message translates to:
  /// **'Attach photo'**
  String get chatAttachPhoto;

  /// No description provided for @chatSendQuotation.
  ///
  /// In en, this message translates to:
  /// **'Send quotation'**
  String get chatSendQuotation;

  /// No description provided for @chatMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Write a message…'**
  String get chatMessageHint;

  /// No description provided for @chatFileCannotOpen.
  ///
  /// In en, this message translates to:
  /// **'This file cannot be opened.'**
  String get chatFileCannotOpen;

  /// No description provided for @chatPaymentConfirming.
  ///
  /// In en, this message translates to:
  /// **'Payment received. Stripe is confirming it; your job will update in a moment.'**
  String get chatPaymentConfirming;

  /// No description provided for @chatPaymentBooked.
  ///
  /// In en, this message translates to:
  /// **'Payment received. Your job is booked.'**
  String get chatPaymentBooked;

  /// No description provided for @chatQuotationAcceptedPayLater.
  ///
  /// In en, this message translates to:
  /// **'Quotation accepted. You can finish the payment from your activity.'**
  String get chatQuotationAcceptedPayLater;

  /// No description provided for @chatPaymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed. Try again from your activity.'**
  String get chatPaymentFailed;

  /// No description provided for @chatDeclineTitle.
  ///
  /// In en, this message translates to:
  /// **'Decline quotation?'**
  String get chatDeclineTitle;

  /// No description provided for @chatDeclineMessage.
  ///
  /// In en, this message translates to:
  /// **'The technician will be told that you declined \"{title}\".'**
  String chatDeclineMessage(String title);

  /// No description provided for @chatDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get chatDecline;

  /// No description provided for @chatQuotationDeclined.
  ///
  /// In en, this message translates to:
  /// **'Quotation declined.'**
  String get chatQuotationDeclined;

  /// No description provided for @chatWithdrawTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw quotation?'**
  String get chatWithdrawTitle;

  /// No description provided for @chatWithdrawMessage.
  ///
  /// In en, this message translates to:
  /// **'The customer will no longer be able to accept \"{title}\".'**
  String chatWithdrawMessage(String title);

  /// No description provided for @chatWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get chatWithdraw;

  /// No description provided for @chatQuotationWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Quotation withdrawn.'**
  String get chatQuotationWithdrawn;

  /// No description provided for @chatQuotationSent.
  ///
  /// In en, this message translates to:
  /// **'Quotation sent.'**
  String get chatQuotationSent;

  /// No description provided for @chatTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Title is required'**
  String get chatTitleRequired;

  /// No description provided for @chatHoursRequired.
  ///
  /// In en, this message translates to:
  /// **'Labour hours is required'**
  String get chatHoursRequired;

  /// No description provided for @chatHoursMin.
  ///
  /// In en, this message translates to:
  /// **'Labour hours must be at least 0.25'**
  String get chatHoursMin;

  /// No description provided for @chatRateRequired.
  ///
  /// In en, this message translates to:
  /// **'Hourly rate is required'**
  String get chatRateRequired;

  /// No description provided for @chatRateMin.
  ///
  /// In en, this message translates to:
  /// **'Hourly rate must be at least 0'**
  String get chatRateMin;

  /// No description provided for @chatAmountMin.
  ///
  /// In en, this message translates to:
  /// **'Amount must be at least 0'**
  String get chatAmountMin;

  /// No description provided for @chatEnterNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a number'**
  String get chatEnterNumber;

  /// No description provided for @chatLabourLine.
  ///
  /// In en, this message translates to:
  /// **'Labour ({hours} h × {rate})'**
  String chatLabourLine(String hours, String rate);

  /// No description provided for @chatLabour.
  ///
  /// In en, this message translates to:
  /// **'Labour'**
  String get chatLabour;

  /// No description provided for @chatParts.
  ///
  /// In en, this message translates to:
  /// **'Parts'**
  String get chatParts;

  /// No description provided for @chatMaterial.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get chatMaterial;

  /// No description provided for @chatSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get chatSubtotal;

  /// No description provided for @chatVatRate.
  ///
  /// In en, this message translates to:
  /// **'VAT {rate}%'**
  String chatVatRate(String rate);

  /// No description provided for @chatVat.
  ///
  /// In en, this message translates to:
  /// **'VAT'**
  String get chatVat;

  /// No description provided for @chatPercent.
  ///
  /// In en, this message translates to:
  /// **'{rate}%'**
  String chatPercent(int rate);

  /// No description provided for @chatTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get chatTotal;

  /// No description provided for @chatAcceptAndPay.
  ///
  /// In en, this message translates to:
  /// **'Accept & pay'**
  String get chatAcceptAndPay;

  /// No description provided for @chatStatusSent.
  ///
  /// In en, this message translates to:
  /// **'Awaiting decision'**
  String get chatStatusSent;

  /// No description provided for @chatStatusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get chatStatusAccepted;

  /// No description provided for @chatStatusDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get chatStatusDeclined;

  /// No description provided for @chatStatusWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Withdrawn'**
  String get chatStatusWithdrawn;

  /// No description provided for @chatQuoteTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get chatQuoteTitleLabel;

  /// No description provided for @chatQuoteTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Boiler repair'**
  String get chatQuoteTitleHint;

  /// No description provided for @chatQuoteDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get chatQuoteDescriptionLabel;

  /// No description provided for @chatQuoteDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'What the work includes'**
  String get chatQuoteDescriptionHint;

  /// No description provided for @chatQuoteHoursLabel.
  ///
  /// In en, this message translates to:
  /// **'Labour hours'**
  String get chatQuoteHoursLabel;

  /// No description provided for @chatQuoteRateLabel.
  ///
  /// In en, this message translates to:
  /// **'Hourly rate (€)'**
  String get chatQuoteRateLabel;

  /// No description provided for @chatQuotePartsLabel.
  ///
  /// In en, this message translates to:
  /// **'Parts (€)'**
  String get chatQuotePartsLabel;

  /// No description provided for @chatQuoteMaterialLabel.
  ///
  /// In en, this message translates to:
  /// **'Material (€)'**
  String get chatQuoteMaterialLabel;

  /// No description provided for @chatQuoteFinalTotalNote.
  ///
  /// In en, this message translates to:
  /// **'The final total is calculated by Belwork when the quotation is sent.'**
  String get chatQuoteFinalTotalNote;

  /// No description provided for @chatCloseImage.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get chatCloseImage;

  /// No description provided for @commonContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get commonContinue;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get commonRetry;

  /// No description provided for @commonOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// No description provided for @commonDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get commonDismiss;

  /// Title of the language picker screen
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get languageTitle;

  /// No description provided for @languageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You can change it later in your profile.'**
  String get languageSubtitle;

  /// Profile menu item that opens the language picker
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageMenu;

  /// No description provided for @languageSaved.
  ///
  /// In en, this message translates to:
  /// **'Language updated'**
  String get languageSaved;

  /// No description provided for @coreAppTagline.
  ///
  /// In en, this message translates to:
  /// **'Connecting skills, building trust'**
  String get coreAppTagline;

  /// No description provided for @coreGenericError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get coreGenericError;

  /// No description provided for @coreNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Check your network and try again.'**
  String get coreNoInternet;

  /// No description provided for @coreSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get coreSessionExpired;

  /// No description provided for @coreRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get coreRetry;

  /// No description provided for @coreGoHome.
  ///
  /// In en, this message translates to:
  /// **'Go To Home'**
  String get coreGoHome;

  /// No description provided for @coreSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get coreSubmit;

  /// No description provided for @coreSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get coreSeeAll;

  /// No description provided for @coreConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get coreConfirm;

  /// No description provided for @coreAppealFalseReview.
  ///
  /// In en, this message translates to:
  /// **'False Review'**
  String get coreAppealFalseReview;

  /// No description provided for @coreAppealAbuse.
  ///
  /// In en, this message translates to:
  /// **'Abuse'**
  String get coreAppealAbuse;

  /// No description provided for @coreAppealOffTopic.
  ///
  /// In en, this message translates to:
  /// **'Off Topic'**
  String get coreAppealOffTopic;

  /// No description provided for @coreAppealMisleading.
  ///
  /// In en, this message translates to:
  /// **'Misleading'**
  String get coreAppealMisleading;

  /// No description provided for @coreAppealPolicyViolation.
  ///
  /// In en, this message translates to:
  /// **'Policy Violation'**
  String get coreAppealPolicyViolation;

  /// No description provided for @coreAppealSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam'**
  String get coreAppealSpam;

  /// No description provided for @coreAppealMistake.
  ///
  /// In en, this message translates to:
  /// **'Mistake'**
  String get coreAppealMistake;

  /// No description provided for @coreAppealOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get coreAppealOther;

  /// Snackbar title for network errors
  ///
  /// In en, this message translates to:
  /// **'No connection'**
  String get coreNoConnectionTitle;

  /// No description provided for @coreErrorNoInternetTitle.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get coreErrorNoInternetTitle;

  /// No description provided for @coreErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get coreErrorTitle;

  /// No description provided for @coreEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get coreEmptyTitle;

  /// No description provided for @coreFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get coreFieldRequired;

  /// No description provided for @coreValidationLabelRequired.
  ///
  /// In en, this message translates to:
  /// **'{label} is required'**
  String coreValidationLabelRequired(String label);

  /// No description provided for @coreValidationEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get coreValidationEmailRequired;

  /// No description provided for @coreValidationEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get coreValidationEmailInvalid;

  /// No description provided for @coreValidationPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get coreValidationPasswordRequired;

  /// No description provided for @coreValidationMinChars.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Use at least {count} characters}}'**
  String coreValidationMinChars(int count);

  /// No description provided for @coreValidationMaxChars.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Use at most {count} characters}}'**
  String coreValidationMaxChars(int count);

  /// No description provided for @coreValidationConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm your password'**
  String get coreValidationConfirmPassword;

  /// No description provided for @coreValidationPasswordsMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get coreValidationPasswordsMismatch;

  /// No description provided for @coreValidationFullNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Full name is required'**
  String get coreValidationFullNameRequired;

  /// No description provided for @coreValidationFullNameShort.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get coreValidationFullNameShort;

  /// No description provided for @coreValidationVatRequired.
  ///
  /// In en, this message translates to:
  /// **'Corporate VAT is required'**
  String get coreValidationVatRequired;

  /// No description provided for @coreValidationVatInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid VAT number, e.g. BE0123456789'**
  String get coreValidationVatInvalid;

  /// No description provided for @coreValidationPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone number is required'**
  String get coreValidationPhoneRequired;

  /// No description provided for @coreValidationPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get coreValidationPhoneInvalid;

  /// No description provided for @coreValidationValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get coreValidationValue;

  /// No description provided for @coreValidationNumberInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a number'**
  String get coreValidationNumberInvalid;

  /// No description provided for @coreValidationMin.
  ///
  /// In en, this message translates to:
  /// **'{label} must be at least {min}'**
  String coreValidationMin(String label, String min);

  /// No description provided for @coreValidationMax.
  ///
  /// In en, this message translates to:
  /// **'{label} must be at most {max}'**
  String coreValidationMax(String label, String max);

  /// No description provided for @coreValidationOtp.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code'**
  String get coreValidationOtp;

  /// No description provided for @corePaymentsNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Payments are not configured yet. Please try again later.'**
  String get corePaymentsNotConfigured;

  /// No description provided for @corePaymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed.'**
  String get corePaymentFailed;

  /// No description provided for @corePaymentFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Payment failed. Please try again.'**
  String get corePaymentFailedRetry;

  /// No description provided for @corePaymentNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Payment could not be started. Try again from the job.'**
  String get corePaymentNotStarted;

  /// No description provided for @corePhotoCameraDenied.
  ///
  /// In en, this message translates to:
  /// **'Allow camera access in your phone settings to add pictures.'**
  String get corePhotoCameraDenied;

  /// No description provided for @corePhotoGalleryDenied.
  ///
  /// In en, this message translates to:
  /// **'Allow photo access in your phone settings to add pictures.'**
  String get corePhotoGalleryDenied;

  /// No description provided for @corePhotoCameraFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the camera.'**
  String get corePhotoCameraFailed;

  /// No description provided for @corePhotoGalleryFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the gallery.'**
  String get corePhotoGalleryFailed;

  /// No description provided for @coreLinkPhoneFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the phone app.'**
  String get coreLinkPhoneFailed;

  /// No description provided for @coreLinkFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link.'**
  String get coreLinkFailed;

  /// No description provided for @coreHourly.
  ///
  /// In en, this message translates to:
  /// **'{amount}/hr'**
  String coreHourly(String amount);

  /// No description provided for @coreYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get coreYesterday;

  /// No description provided for @coreJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get coreJustNow;

  /// No description provided for @coreMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count} min ago}}'**
  String coreMinutesAgo(int count);

  /// No description provided for @coreHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count} h ago}}'**
  String coreHoursAgo(int count);

  /// No description provided for @coreDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ago} other{{count} days ago}}'**
  String coreDaysAgo(int count);

  /// No description provided for @customerProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer profile'**
  String get customerProfileTitle;

  /// No description provided for @customerProfileFallbackName.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customerProfileFallbackName;

  /// No description provided for @customerProfileReviewsHeading.
  ///
  /// In en, this message translates to:
  /// **'Reviews about this customer'**
  String get customerProfileReviewsHeading;

  /// No description provided for @customerProfileEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get customerProfileEmptyTitle;

  /// No description provided for @customerProfileEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Other providers have not reviewed this customer.'**
  String get customerProfileEmptyMessage;

  /// No description provided for @customerProfileChatQuote.
  ///
  /// In en, this message translates to:
  /// **'Chat & send quote'**
  String get customerProfileChatQuote;

  /// No description provided for @customerProfileNoRatings.
  ///
  /// In en, this message translates to:
  /// **'No ratings'**
  String get customerProfileNoRatings;

  /// No description provided for @errorNoInternetTitle.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection'**
  String get errorNoInternetTitle;

  /// No description provided for @errorNoInternetMessage.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Check your network and try again.'**
  String get errorNoInternetMessage;

  /// No description provided for @errorRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get errorRetry;

  /// No description provided for @errorGoHome.
  ///
  /// In en, this message translates to:
  /// **'Go To Home'**
  String get errorGoHome;

  /// No description provided for @errorNoDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Oops!'**
  String get errorNoDataTitle;

  /// No description provided for @errorNoDataMessage.
  ///
  /// In en, this message translates to:
  /// **'No data found here yet.'**
  String get errorNoDataMessage;

  /// No description provided for @errorNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'We\'re Unable to Find This Page'**
  String get errorNotFoundTitle;

  /// No description provided for @errorNotFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'The page you are looking for was moved or no longer exists.'**
  String get errorNotFoundMessage;

  /// No description provided for @homeAllServices.
  ///
  /// In en, this message translates to:
  /// **'All services'**
  String get homeAllServices;

  /// No description provided for @homeSearchServices.
  ///
  /// In en, this message translates to:
  /// **'Search services'**
  String get homeSearchServices;

  /// No description provided for @homeNoServices.
  ///
  /// In en, this message translates to:
  /// **'No services yet'**
  String get homeNoServices;

  /// No description provided for @homeNoMatchingServices.
  ///
  /// In en, this message translates to:
  /// **'No matching services'**
  String get homeNoMatchingServices;

  /// No description provided for @homeTryAnotherSearch.
  ///
  /// In en, this message translates to:
  /// **'Try another search term.'**
  String get homeTryAnotherSearch;

  /// No description provided for @homeEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Categories and artisans will appear here.'**
  String get homeEmptyMessage;

  /// No description provided for @homeGoodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get homeGoodMorning;

  /// No description provided for @homeGoodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get homeGoodAfternoon;

  /// No description provided for @homeGoodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get homeGoodEvening;

  /// No description provided for @homeWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get homeWelcome;

  /// No description provided for @homeHiName.
  ///
  /// In en, this message translates to:
  /// **'Hi, {name}'**
  String homeHiName(String name);

  /// No description provided for @homeNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get homeNotifications;

  /// No description provided for @homeServiceCategories.
  ///
  /// In en, this message translates to:
  /// **'Service categories'**
  String get homeServiceCategories;

  /// No description provided for @homeSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get homeSeeAll;

  /// No description provided for @homeRecommendedArtisans.
  ///
  /// In en, this message translates to:
  /// **'Recommended artisans'**
  String get homeRecommendedArtisans;

  /// No description provided for @homeViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get homeViewAll;

  /// No description provided for @homeInquireQuote.
  ///
  /// In en, this message translates to:
  /// **'Inquire quote'**
  String get homeInquireQuote;

  /// No description provided for @homeService247.
  ///
  /// In en, this message translates to:
  /// **'24/7 SERVICE'**
  String get homeService247;

  /// No description provided for @homeUrgentHelp.
  ///
  /// In en, this message translates to:
  /// **'Need urgent help?'**
  String get homeUrgentHelp;

  /// No description provided for @homeSosMessage.
  ///
  /// In en, this message translates to:
  /// **'Send an SOS dispatch and nearby artisans will respond.'**
  String get homeSosMessage;

  /// No description provided for @homeRequestDispatch.
  ///
  /// In en, this message translates to:
  /// **'Request dispatch'**
  String get homeRequestDispatch;

  /// No description provided for @homeRatesFrom.
  ///
  /// In en, this message translates to:
  /// **'Rates from {rate}'**
  String homeRatesFrom(String rate);

  /// No description provided for @mainNavHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get mainNavHome;

  /// No description provided for @mainNavManage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get mainNavManage;

  /// No description provided for @mainNavPlanner.
  ///
  /// In en, this message translates to:
  /// **'Planner'**
  String get mainNavPlanner;

  /// No description provided for @mainNavAgenda.
  ///
  /// In en, this message translates to:
  /// **'Agenda'**
  String get mainNavAgenda;

  /// No description provided for @mainNavActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get mainNavActivity;

  /// No description provided for @mainNavChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get mainNavChat;

  /// No description provided for @mainNavProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get mainNavProfile;

  /// No description provided for @manageTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get manageTitle;

  /// No description provided for @manageHoursTitle.
  ///
  /// In en, this message translates to:
  /// **'Working hours'**
  String get manageHoursTitle;

  /// No description provided for @manageHoursSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When customers can book you'**
  String get manageHoursSubtitle;

  /// No description provided for @manageOpens.
  ///
  /// In en, this message translates to:
  /// **'Opens'**
  String get manageOpens;

  /// No description provided for @manageCloses.
  ///
  /// In en, this message translates to:
  /// **'Closes'**
  String get manageCloses;

  /// No description provided for @manageSaveHours.
  ///
  /// In en, this message translates to:
  /// **'Save hours'**
  String get manageSaveHours;

  /// No description provided for @manageZoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Dispatch zone'**
  String get manageZoneTitle;

  /// No description provided for @manageZoneSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How far you travel for jobs'**
  String get manageZoneSubtitle;

  /// No description provided for @manageDistanceKm.
  ///
  /// In en, this message translates to:
  /// **'{km} km'**
  String manageDistanceKm(int km);

  /// No description provided for @manageSaveZone.
  ///
  /// In en, this message translates to:
  /// **'Save zone'**
  String get manageSaveZone;

  /// No description provided for @manageRouteTitle.
  ///
  /// In en, this message translates to:
  /// **'Route opportunities'**
  String get manageRouteTitle;

  /// No description provided for @manageRouteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get offers for jobs along your route'**
  String get manageRouteSubtitle;

  /// No description provided for @manageRouteEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable route opportunities'**
  String get manageRouteEnable;

  /// No description provided for @manageCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get manageCategoriesTitle;

  /// No description provided for @manageCategoriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Trades you work in'**
  String get manageCategoriesSubtitle;

  /// No description provided for @manageNoCategories.
  ///
  /// In en, this message translates to:
  /// **'No categories available.'**
  String get manageNoCategories;

  /// No description provided for @manageSaveCategories.
  ///
  /// In en, this message translates to:
  /// **'Save categories'**
  String get manageSaveCategories;

  /// No description provided for @manageServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get manageServicesTitle;

  /// No description provided for @manageServicesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Priced services you offer'**
  String get manageServicesSubtitle;

  /// No description provided for @manageNoServices.
  ///
  /// In en, this message translates to:
  /// **'No services yet. Add your first service.'**
  String get manageNoServices;

  /// No description provided for @manageAddService.
  ///
  /// In en, this message translates to:
  /// **'Add service'**
  String get manageAddService;

  /// No description provided for @manageEditService.
  ///
  /// In en, this message translates to:
  /// **'Edit service'**
  String get manageEditService;

  /// No description provided for @manageLevelRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get manageLevelRegular;

  /// No description provided for @manageLevelEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency'**
  String get manageLevelEmergency;

  /// No description provided for @manageEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get manageEdit;

  /// No description provided for @manageDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get manageDelete;

  /// No description provided for @manageDeleteServiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete service'**
  String get manageDeleteServiceTitle;

  /// No description provided for @manageDeleteServiceMessage.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{name}\" from your services?'**
  String manageDeleteServiceMessage(String name);

  /// No description provided for @manageVerificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Verification'**
  String get manageVerificationTitle;

  /// No description provided for @manageVerificationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'VAT and CBE registration'**
  String get manageVerificationSubtitle;

  /// No description provided for @manageVatLabel.
  ///
  /// In en, this message translates to:
  /// **'Corporate VAT'**
  String get manageVatLabel;

  /// No description provided for @manageSaveVat.
  ///
  /// In en, this message translates to:
  /// **'Save VAT'**
  String get manageSaveVat;

  /// No description provided for @manageCbeDocument.
  ///
  /// In en, this message translates to:
  /// **'CBE document'**
  String get manageCbeDocument;

  /// No description provided for @manageNoDocument.
  ///
  /// In en, this message translates to:
  /// **'No document uploaded'**
  String get manageNoDocument;

  /// No description provided for @manageUploadNew.
  ///
  /// In en, this message translates to:
  /// **'Upload new'**
  String get manageUploadNew;

  /// No description provided for @manageStatusVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get manageStatusVerified;

  /// No description provided for @manageStatusBlocked.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get manageStatusBlocked;

  /// No description provided for @manageStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get manageStatusRejected;

  /// No description provided for @manageStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get manageStatusPending;

  /// No description provided for @manageHoursInvalid.
  ///
  /// In en, this message translates to:
  /// **'Closing time must be after opening time.'**
  String get manageHoursInvalid;

  /// No description provided for @manageHoursSaved.
  ///
  /// In en, this message translates to:
  /// **'Working hours saved'**
  String get manageHoursSaved;

  /// No description provided for @manageZoneSaved.
  ///
  /// In en, this message translates to:
  /// **'Dispatch zone saved'**
  String get manageZoneSaved;

  /// No description provided for @manageRouteSaved.
  ///
  /// In en, this message translates to:
  /// **'Route opportunities saved'**
  String get manageRouteSaved;

  /// No description provided for @manageSelectCategory.
  ///
  /// In en, this message translates to:
  /// **'Select at least one category.'**
  String get manageSelectCategory;

  /// No description provided for @manageCategoriesSaved.
  ///
  /// In en, this message translates to:
  /// **'Categories saved'**
  String get manageCategoriesSaved;

  /// No description provided for @manageServiceAdded.
  ///
  /// In en, this message translates to:
  /// **'Service added'**
  String get manageServiceAdded;

  /// No description provided for @manageServiceUpdated.
  ///
  /// In en, this message translates to:
  /// **'Service updated'**
  String get manageServiceUpdated;

  /// No description provided for @manageServiceRemoved.
  ///
  /// In en, this message translates to:
  /// **'Service removed'**
  String get manageServiceRemoved;

  /// No description provided for @manageVatRequired.
  ///
  /// In en, this message translates to:
  /// **'Corporate VAT is required.'**
  String get manageVatRequired;

  /// No description provided for @manageVatSaved.
  ///
  /// In en, this message translates to:
  /// **'VAT number saved'**
  String get manageVatSaved;

  /// No description provided for @manageFilePickerError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the file picker.'**
  String get manageFilePickerError;

  /// No description provided for @manageCbeUploaded.
  ///
  /// In en, this message translates to:
  /// **'CBE document uploaded'**
  String get manageCbeUploaded;

  /// No description provided for @manageFileReadError.
  ///
  /// In en, this message translates to:
  /// **'Could not read the selected file.'**
  String get manageFileReadError;

  /// No description provided for @manageServiceName.
  ///
  /// In en, this message translates to:
  /// **'Service name'**
  String get manageServiceName;

  /// No description provided for @manageServiceNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Boiler maintenance'**
  String get manageServiceNameHint;

  /// No description provided for @managePriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price (€)'**
  String get managePriceLabel;

  /// No description provided for @managePrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get managePrice;

  /// No description provided for @manageLevel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get manageLevel;

  /// No description provided for @manageSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get manageSaveChanges;

  /// No description provided for @modelsRoleCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get modelsRoleCustomer;

  /// No description provided for @modelsRoleTechnician.
  ///
  /// In en, this message translates to:
  /// **'Technician'**
  String get modelsRoleTechnician;

  /// No description provided for @modelsRoleEmployee.
  ///
  /// In en, this message translates to:
  /// **'Employee'**
  String get modelsRoleEmployee;

  /// No description provided for @modelsRoleCompanyAdmin.
  ///
  /// In en, this message translates to:
  /// **'Company admin'**
  String get modelsRoleCompanyAdmin;

  /// No description provided for @modelsRoleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get modelsRoleAdmin;

  /// No description provided for @modelsJobAwaitingPayment.
  ///
  /// In en, this message translates to:
  /// **'Awaiting payment'**
  String get modelsJobAwaitingPayment;

  /// No description provided for @modelsJobEscrowFunded.
  ///
  /// In en, this message translates to:
  /// **'Escrow funded'**
  String get modelsJobEscrowFunded;

  /// No description provided for @modelsJobAssigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned'**
  String get modelsJobAssigned;

  /// No description provided for @modelsJobInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get modelsJobInProgress;

  /// No description provided for @modelsJobEvidenceSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Evidence submitted'**
  String get modelsJobEvidenceSubmitted;

  /// No description provided for @modelsJobCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get modelsJobCompleted;

  /// No description provided for @modelsJobPaidOut.
  ///
  /// In en, this message translates to:
  /// **'Paid out'**
  String get modelsJobPaidOut;

  /// No description provided for @modelsJobDisputed.
  ///
  /// In en, this message translates to:
  /// **'Disputed'**
  String get modelsJobDisputed;

  /// No description provided for @modelsJobRefunded.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get modelsJobRefunded;

  /// No description provided for @modelsJobCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get modelsJobCancelled;

  /// No description provided for @modelsQuotationAwaitingDecision.
  ///
  /// In en, this message translates to:
  /// **'Awaiting decision'**
  String get modelsQuotationAwaitingDecision;

  /// No description provided for @modelsQuotationAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get modelsQuotationAccepted;

  /// No description provided for @modelsQuotationDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get modelsQuotationDeclined;

  /// No description provided for @modelsQuotationWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Withdrawn'**
  String get modelsQuotationWithdrawn;

  /// No description provided for @modelsAppealUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get modelsAppealUnderReview;

  /// No description provided for @modelsAppealReviewRemoved.
  ///
  /// In en, this message translates to:
  /// **'Review removed'**
  String get modelsAppealReviewRemoved;

  /// No description provided for @modelsAppealDismissed.
  ///
  /// In en, this message translates to:
  /// **'Dismissed'**
  String get modelsAppealDismissed;

  /// No description provided for @modelsAssetDispatch.
  ///
  /// In en, this message translates to:
  /// **'Dispatch'**
  String get modelsAssetDispatch;

  /// No description provided for @modelsAssetAnnualRecurring.
  ///
  /// In en, this message translates to:
  /// **'Annual recurring'**
  String get modelsAssetAnnualRecurring;

  /// Subscription price period, as in '€9 / month'
  ///
  /// In en, this message translates to:
  /// **'month'**
  String get modelsPeriodMonth;

  /// No description provided for @modelsPeriodMonths.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count} months}}'**
  String modelsPeriodMonths(int count);

  /// No description provided for @modelsArtisanCompany.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get modelsArtisanCompany;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notificationsMarkAllRead;

  /// No description provided for @notificationsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No notifications'**
  String get notificationsEmptyTitle;

  /// No description provided for @notificationsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Updates about your jobs and messages will appear here.'**
  String get notificationsEmptyMessage;

  /// No description provided for @notificationsDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get notificationsDelete;

  /// No description provided for @opportunitiesHello.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get opportunitiesHello;

  /// No description provided for @opportunitiesHelloName.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String opportunitiesHelloName(String name);

  /// No description provided for @opportunitiesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Opportunities along my route'**
  String get opportunitiesSubtitle;

  /// No description provided for @opportunitiesNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get opportunitiesNotifications;

  /// No description provided for @opportunitiesFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get opportunitiesFilterAll;

  /// No description provided for @opportunitiesAnnualRecurring.
  ///
  /// In en, this message translates to:
  /// **'Annual recurring'**
  String get opportunitiesAnnualRecurring;

  /// No description provided for @opportunitiesDispatch.
  ///
  /// In en, this message translates to:
  /// **'Dispatch'**
  String get opportunitiesDispatch;

  /// No description provided for @opportunitiesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No opportunities right now'**
  String get opportunitiesEmptyTitle;

  /// No description provided for @opportunitiesEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'New requests near your route will appear here.'**
  String get opportunitiesEmptyMessage;

  /// No description provided for @opportunitiesUrgencyLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get opportunitiesUrgencyLow;

  /// No description provided for @opportunitiesUrgencyMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get opportunitiesUrgencyMedium;

  /// No description provided for @opportunitiesUrgencyHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get opportunitiesUrgencyHigh;

  /// No description provided for @plannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Planner'**
  String get plannerTitle;

  /// No description provided for @plannerAddAsset.
  ///
  /// In en, this message translates to:
  /// **'Add asset'**
  String get plannerAddAsset;

  /// No description provided for @plannerEditAsset.
  ///
  /// In en, this message translates to:
  /// **'Edit asset'**
  String get plannerEditAsset;

  /// No description provided for @plannerEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No assets yet'**
  String get plannerEmptyTitle;

  /// No description provided for @plannerEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add your boiler, roof or any equipment to plan inspections and receive offers.'**
  String get plannerEmptyMessage;

  /// No description provided for @plannerUncategorised.
  ///
  /// In en, this message translates to:
  /// **'Uncategorised'**
  String get plannerUncategorised;

  /// No description provided for @plannerUrgency.
  ///
  /// In en, this message translates to:
  /// **'Urgency'**
  String get plannerUrgency;

  /// No description provided for @plannerUrgencyHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get plannerUrgencyHigh;

  /// No description provided for @plannerUrgencyMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get plannerUrgencyMedium;

  /// No description provided for @plannerUrgencyLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get plannerUrgencyLow;

  /// No description provided for @plannerUrgencyHighTag.
  ///
  /// In en, this message translates to:
  /// **'High urgency'**
  String get plannerUrgencyHighTag;

  /// No description provided for @plannerUrgencyMediumTag.
  ///
  /// In en, this message translates to:
  /// **'Medium urgency'**
  String get plannerUrgencyMediumTag;

  /// No description provided for @plannerUrgencyLowTag.
  ///
  /// In en, this message translates to:
  /// **'Low urgency'**
  String get plannerUrgencyLowTag;

  /// No description provided for @plannerKindAnnualRecurring.
  ///
  /// In en, this message translates to:
  /// **'Annual recurring'**
  String get plannerKindAnnualRecurring;

  /// No description provided for @plannerKindAnnual.
  ///
  /// In en, this message translates to:
  /// **'Annual'**
  String get plannerKindAnnual;

  /// No description provided for @plannerKindDispatch.
  ///
  /// In en, this message translates to:
  /// **'Dispatch'**
  String get plannerKindDispatch;

  /// No description provided for @plannerOffersCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 offer} other{{count} offers}}'**
  String plannerOffersCount(int count);

  /// No description provided for @plannerAssetName.
  ///
  /// In en, this message translates to:
  /// **'Asset name'**
  String get plannerAssetName;

  /// No description provided for @plannerAssetNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Asset name is required'**
  String get plannerAssetNameRequired;

  /// No description provided for @plannerAssetNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Gas boiler, Roof, Heat pump'**
  String get plannerAssetNameHint;

  /// No description provided for @plannerType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get plannerType;

  /// No description provided for @plannerAnnualHelp.
  ///
  /// In en, this message translates to:
  /// **'Yearly inspection: we remind you and providers before the date.'**
  String get plannerAnnualHelp;

  /// No description provided for @plannerDispatchHelp.
  ///
  /// In en, this message translates to:
  /// **'One-off request: providers near you are notified now.'**
  String get plannerDispatchHelp;

  /// No description provided for @plannerMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get plannerMonth;

  /// No description provided for @plannerDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get plannerDay;

  /// No description provided for @plannerChooseMonth.
  ///
  /// In en, this message translates to:
  /// **'Choose a month'**
  String get plannerChooseMonth;

  /// No description provided for @plannerChooseDay.
  ///
  /// In en, this message translates to:
  /// **'Choose a day'**
  String get plannerChooseDay;

  /// No description provided for @plannerCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get plannerCategory;

  /// No description provided for @plannerChooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose a category'**
  String get plannerChooseCategory;

  /// No description provided for @plannerCategoriesError.
  ///
  /// In en, this message translates to:
  /// **'Could not load categories.'**
  String get plannerCategoriesError;

  /// No description provided for @plannerRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get plannerRetry;

  /// No description provided for @plannerDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get plannerDescription;

  /// No description provided for @plannerDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Brand, model, age, what needs to be done...'**
  String get plannerDescriptionHint;

  /// No description provided for @plannerAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get plannerAddress;

  /// No description provided for @plannerAddressHint.
  ///
  /// In en, this message translates to:
  /// **'Street, number, postcode, city'**
  String get plannerAddressHint;

  /// No description provided for @plannerPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get plannerPhotos;

  /// No description provided for @plannerAddPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get plannerAddPhoto;

  /// No description provided for @plannerSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get plannerSaveChanges;

  /// No description provided for @plannerMaxPhotos.
  ///
  /// In en, this message translates to:
  /// **'You can add up to {max} photos.'**
  String plannerMaxPhotos(int max);

  /// No description provided for @plannerAssetUpdated.
  ///
  /// In en, this message translates to:
  /// **'Asset updated.'**
  String get plannerAssetUpdated;

  /// No description provided for @plannerAssetAdded.
  ///
  /// In en, this message translates to:
  /// **'Asset added. Providers near you can now send offers.'**
  String get plannerAssetAdded;

  /// No description provided for @plannerPaymentConfirming.
  ///
  /// In en, this message translates to:
  /// **'Payment received. Stripe is confirming it; your job will update in a moment.'**
  String get plannerPaymentConfirming;

  /// No description provided for @plannerPaidMessage.
  ///
  /// In en, this message translates to:
  /// **'Offer accepted and paid. The money is held in escrow until you validate the work.'**
  String get plannerPaidMessage;

  /// No description provided for @plannerPaidTitle.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get plannerPaidTitle;

  /// No description provided for @plannerPaymentCancelled.
  ///
  /// In en, this message translates to:
  /// **'Offer accepted. Payment was cancelled; you can pay later from Activity.'**
  String get plannerPaymentCancelled;

  /// No description provided for @plannerPaymentFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Payment failed. You can retry from Activity.'**
  String get plannerPaymentFailedMessage;

  /// No description provided for @plannerPaymentFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment failed'**
  String get plannerPaymentFailedTitle;

  /// No description provided for @plannerNoConversation.
  ///
  /// In en, this message translates to:
  /// **'No conversation is linked to this offer.'**
  String get plannerNoConversation;

  /// No description provided for @plannerDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete asset?'**
  String get plannerDeleteTitle;

  /// No description provided for @plannerDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" and its open requests will be removed.'**
  String plannerDeleteMessage(String name);

  /// No description provided for @plannerDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get plannerDelete;

  /// No description provided for @plannerAssetDeleted.
  ///
  /// In en, this message translates to:
  /// **'Asset deleted.'**
  String get plannerAssetDeleted;

  /// No description provided for @plannerEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get plannerEdit;

  /// No description provided for @plannerTargetDate.
  ///
  /// In en, this message translates to:
  /// **'Target date'**
  String get plannerTargetDate;

  /// No description provided for @plannerEveryYearOn.
  ///
  /// In en, this message translates to:
  /// **'Every year on'**
  String get plannerEveryYearOn;

  /// No description provided for @plannerStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get plannerStatus;

  /// No description provided for @plannerStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get plannerStatusOpen;

  /// No description provided for @plannerStatusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get plannerStatusInProgress;

  /// No description provided for @plannerStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get plannerStatusClosed;

  /// No description provided for @plannerOffers.
  ///
  /// In en, this message translates to:
  /// **'Offers'**
  String get plannerOffers;

  /// No description provided for @plannerNoOffers.
  ///
  /// In en, this message translates to:
  /// **'No offers yet. Providers near you will send a Devis soon.'**
  String get plannerNoOffers;

  /// No description provided for @plannerLabour.
  ///
  /// In en, this message translates to:
  /// **'Labour ({hours} h × {rate})'**
  String plannerLabour(String hours, String rate);

  /// No description provided for @plannerParts.
  ///
  /// In en, this message translates to:
  /// **'Parts'**
  String get plannerParts;

  /// No description provided for @plannerMaterials.
  ///
  /// In en, this message translates to:
  /// **'Materials'**
  String get plannerMaterials;

  /// No description provided for @plannerSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get plannerSubtotal;

  /// No description provided for @plannerVat.
  ///
  /// In en, this message translates to:
  /// **'VAT {rate}%'**
  String plannerVat(String rate);

  /// No description provided for @plannerChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get plannerChat;

  /// No description provided for @plannerAcceptPay.
  ///
  /// In en, this message translates to:
  /// **'Accept & pay'**
  String get plannerAcceptPay;

  /// No description provided for @plannerQuoteAwaiting.
  ///
  /// In en, this message translates to:
  /// **'Awaiting decision'**
  String get plannerQuoteAwaiting;

  /// No description provided for @plannerQuoteAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get plannerQuoteAccepted;

  /// No description provided for @plannerQuoteDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get plannerQuoteDeclined;

  /// No description provided for @plannerQuoteWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Withdrawn'**
  String get plannerQuoteWithdrawn;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileMenuEditProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get profileMenuEditProfile;

  /// No description provided for @profileMenuPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get profileMenuPassword;

  /// No description provided for @profileMenuMyRating.
  ///
  /// In en, this message translates to:
  /// **'My rating'**
  String get profileMenuMyRating;

  /// No description provided for @profileMenuSubscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get profileMenuSubscription;

  /// No description provided for @profileMenuPayoutHistory.
  ///
  /// In en, this message translates to:
  /// **'Payout history'**
  String get profileMenuPayoutHistory;

  /// No description provided for @profileMenuRegionalSubsidy.
  ///
  /// In en, this message translates to:
  /// **'Regional subsidy'**
  String get profileMenuRegionalSubsidy;

  /// No description provided for @profileMenuPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy & policies'**
  String get profileMenuPrivacy;

  /// No description provided for @profileMenuSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get profileMenuSupport;

  /// No description provided for @profileSupportEmailSubject.
  ///
  /// In en, this message translates to:
  /// **'Belwork support'**
  String get profileSupportEmailSubject;

  /// No description provided for @profileMenuDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get profileMenuDeleteAccount;

  /// No description provided for @profileLogOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get profileLogOut;

  /// No description provided for @profileLogOutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get profileLogOutConfirm;

  /// No description provided for @profileDeleteDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account?'**
  String get profileDeleteDialogTitle;

  /// No description provided for @profileDeleteDialogMessage.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone. Your account and personal data will be permanently removed.'**
  String get profileDeleteDialogMessage;

  /// No description provided for @profileDeleteConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get profileDeleteConfirmButton;

  /// No description provided for @profileDeleteSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted'**
  String get profileDeleteSuccess;

  /// No description provided for @profileDeleteBeforeContinue.
  ///
  /// In en, this message translates to:
  /// **'Before you continue'**
  String get profileDeleteBeforeContinue;

  /// No description provided for @profileDeleteWarningProfile.
  ///
  /// In en, this message translates to:
  /// **'Your profile, photos and personal details will be permanently removed.'**
  String get profileDeleteWarningProfile;

  /// No description provided for @profileDeleteWarningHistory.
  ///
  /// In en, this message translates to:
  /// **'Your job history, quotations and messages will no longer be accessible.'**
  String get profileDeleteWarningHistory;

  /// No description provided for @profileDeleteWarningSubscription.
  ///
  /// In en, this message translates to:
  /// **'Any active subscription will be cancelled.'**
  String get profileDeleteWarningSubscription;

  /// No description provided for @profileDeleteWarningPending.
  ///
  /// In en, this message translates to:
  /// **'Pending payouts or open jobs may prevent deletion until they are settled.'**
  String get profileDeleteWarningPending;

  /// No description provided for @profileDeleteWarningUndone.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get profileDeleteWarningUndone;

  /// Label of the confirmation field; {word} is the literal word to type (DELETE), not translated
  ///
  /// In en, this message translates to:
  /// **'Type {word} to confirm'**
  String profileDeleteTypeToConfirm(String word);

  /// No description provided for @profileDeleteMyAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get profileDeleteMyAccount;

  /// No description provided for @profilePayoutSetupFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not start payout setup. Please try again.'**
  String get profilePayoutSetupFailed;

  /// No description provided for @profileWithdrawTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw earnings'**
  String get profileWithdrawTitle;

  /// No description provided for @profileWithdrawMessage.
  ///
  /// In en, this message translates to:
  /// **'Transfer {amount} to your payout account?'**
  String profileWithdrawMessage(String amount);

  /// No description provided for @profileWithdrawConfirm.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get profileWithdrawConfirm;

  /// No description provided for @profileWithdrawSuccess.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal requested'**
  String get profileWithdrawSuccess;

  /// No description provided for @profileWithdrawAmount.
  ///
  /// In en, this message translates to:
  /// **'Withdraw {amount}'**
  String profileWithdrawAmount(String amount);

  /// No description provided for @profilePayouts.
  ///
  /// In en, this message translates to:
  /// **'Payouts'**
  String get profilePayouts;

  /// No description provided for @profilePayoutsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No payouts yet'**
  String get profilePayoutsEmptyTitle;

  /// No description provided for @profilePayoutsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Your payouts will be listed here.'**
  String get profilePayoutsEmptyMessage;

  /// No description provided for @profileNetEarning.
  ///
  /// In en, this message translates to:
  /// **'Net earning'**
  String get profileNetEarning;

  /// No description provided for @profilePending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get profilePending;

  /// No description provided for @profilePaidJobs.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 paid job} other{{count} paid jobs}}'**
  String profilePaidJobs(int count);

  /// No description provided for @profilePendingJobs.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 pending job} other{{count} pending jobs}}'**
  String profilePendingJobs(int count);

  /// No description provided for @profilePayoutFinishSetup.
  ///
  /// In en, this message translates to:
  /// **'Finish setting up your payout account to receive your earnings.'**
  String get profilePayoutFinishSetup;

  /// No description provided for @profilePayoutStartSetup.
  ///
  /// In en, this message translates to:
  /// **'Set up a payout account to receive your earnings.'**
  String get profilePayoutStartSetup;

  /// No description provided for @profileSetUpPayouts.
  ///
  /// In en, this message translates to:
  /// **'Set up payouts'**
  String get profileSetUpPayouts;

  /// No description provided for @profileMethodStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get profileMethodStandard;

  /// No description provided for @profileMethodInstant.
  ///
  /// In en, this message translates to:
  /// **'Instant'**
  String get profileMethodInstant;

  /// No description provided for @profileStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get profileStatusActive;

  /// No description provided for @profileStatusTrialing.
  ///
  /// In en, this message translates to:
  /// **'Trialing'**
  String get profileStatusTrialing;

  /// No description provided for @profileStatusPastDue.
  ///
  /// In en, this message translates to:
  /// **'Past due'**
  String get profileStatusPastDue;

  /// No description provided for @profileStatusCanceled.
  ///
  /// In en, this message translates to:
  /// **'Canceled'**
  String get profileStatusCanceled;

  /// No description provided for @profileStatusIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Incomplete'**
  String get profileStatusIncomplete;

  /// No description provided for @profileStatusUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Unpaid'**
  String get profileStatusUnpaid;

  /// No description provided for @profileStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get profileStatusPaid;

  /// No description provided for @profileStatusInTransit.
  ///
  /// In en, this message translates to:
  /// **'In transit'**
  String get profileStatusInTransit;

  /// No description provided for @profileStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get profileStatusFailed;

  /// No description provided for @profileStatusProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get profileStatusProcessing;

  /// No description provided for @profileStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get profileStatusCompleted;

  /// No description provided for @profileStatusSucceeded.
  ///
  /// In en, this message translates to:
  /// **'Succeeded'**
  String get profileStatusSucceeded;

  /// No description provided for @profileMaxChars.
  ///
  /// In en, this message translates to:
  /// **'Use at most {max} characters'**
  String profileMaxChars(int max);

  /// No description provided for @profilePhotoUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile photo updated'**
  String get profilePhotoUpdated;

  /// No description provided for @profilePhotoUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not upload the photo. Please try again.'**
  String get profilePhotoUploadFailed;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated'**
  String get profileUpdated;

  /// No description provided for @profileTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get profileTakePhoto;

  /// No description provided for @profileChooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get profileChooseFromGallery;

  /// No description provided for @profileFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get profileFullName;

  /// No description provided for @profileFullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your full name'**
  String get profileFullNameHint;

  /// No description provided for @profilePhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get profilePhone;

  /// No description provided for @profileAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get profileAddress;

  /// No description provided for @profileAddressHint.
  ///
  /// In en, this message translates to:
  /// **'Street, number, city'**
  String get profileAddressHint;

  /// No description provided for @profileBio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get profileBio;

  /// No description provided for @profileBioHint.
  ///
  /// In en, this message translates to:
  /// **'Tell people a little about yourself'**
  String get profileBioHint;

  /// No description provided for @profileSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get profileSaveChanges;

  /// No description provided for @profileChooseReason.
  ///
  /// In en, this message translates to:
  /// **'Choose a reason'**
  String get profileChooseReason;

  /// No description provided for @profileAppealSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Your appeal has been submitted'**
  String get profileAppealSubmitted;

  /// No description provided for @profileAppealReview.
  ///
  /// In en, this message translates to:
  /// **'Appeal review'**
  String get profileAppealReview;

  /// No description provided for @profileAppealSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us why this review should be checked by our team.'**
  String get profileAppealSheetSubtitle;

  /// No description provided for @profileReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get profileReason;

  /// No description provided for @profileDescriptionOptional.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get profileDescriptionOptional;

  /// No description provided for @profileDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Add details for the moderator'**
  String get profileDescriptionHint;

  /// No description provided for @profileSubmitAppeal.
  ///
  /// In en, this message translates to:
  /// **'Submit appeal'**
  String get profileSubmitAppeal;

  /// No description provided for @profileAppeals.
  ///
  /// In en, this message translates to:
  /// **'Appeals'**
  String get profileAppeals;

  /// No description provided for @profileAppealAction.
  ///
  /// In en, this message translates to:
  /// **'Appeal'**
  String get profileAppealAction;

  /// No description provided for @profileAppealStatusChip.
  ///
  /// In en, this message translates to:
  /// **'Appeal: {status}'**
  String profileAppealStatusChip(String status);

  /// No description provided for @profileReviewCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 review} other{{count} reviews}}'**
  String profileReviewCount(int count);

  /// No description provided for @profileReviewsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get profileReviewsEmptyTitle;

  /// No description provided for @profileReviewsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Reviews from completed jobs appear here.'**
  String get profileReviewsEmptyMessage;

  /// No description provided for @profileAppealStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get profileAppealStatusOpen;

  /// No description provided for @profileAppealStatusRemoved.
  ///
  /// In en, this message translates to:
  /// **'Review removed'**
  String get profileAppealStatusRemoved;

  /// No description provided for @profileAppealStatusDismissed.
  ///
  /// In en, this message translates to:
  /// **'Dismissed'**
  String get profileAppealStatusDismissed;

  /// No description provided for @profileReasonFalseReview.
  ///
  /// In en, this message translates to:
  /// **'False Review'**
  String get profileReasonFalseReview;

  /// No description provided for @profileReasonAbuse.
  ///
  /// In en, this message translates to:
  /// **'Abuse'**
  String get profileReasonAbuse;

  /// No description provided for @profileReasonOffTopic.
  ///
  /// In en, this message translates to:
  /// **'Off Topic'**
  String get profileReasonOffTopic;

  /// No description provided for @profileReasonMisleading.
  ///
  /// In en, this message translates to:
  /// **'Misleading'**
  String get profileReasonMisleading;

  /// No description provided for @profileReasonPolicyViolation.
  ///
  /// In en, this message translates to:
  /// **'Policy Violation'**
  String get profileReasonPolicyViolation;

  /// No description provided for @profileReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam'**
  String get profileReasonSpam;

  /// No description provided for @profileReasonMistake.
  ///
  /// In en, this message translates to:
  /// **'Mistake'**
  String get profileReasonMistake;

  /// No description provided for @profileReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get profileReasonOther;

  /// No description provided for @profileAppealStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Appeal status'**
  String get profileAppealStatusTitle;

  /// No description provided for @profileAppealsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No appeals'**
  String get profileAppealsEmptyTitle;

  /// No description provided for @profileAppealsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Appeals you send about reviews appear here.'**
  String get profileAppealsEmptyMessage;

  /// No description provided for @profileReviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get profileReviewLabel;

  /// No description provided for @profileReviewWithCode.
  ///
  /// In en, this message translates to:
  /// **'Review {code}'**
  String profileReviewWithCode(String code);

  /// No description provided for @profileCurrentPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Current password is required'**
  String get profileCurrentPasswordRequired;

  /// No description provided for @profilePasswordSameAsCurrent.
  ///
  /// In en, this message translates to:
  /// **'Choose a password different from the current one'**
  String get profilePasswordSameAsCurrent;

  /// No description provided for @profilePasswordChanged.
  ///
  /// In en, this message translates to:
  /// **'Your password has been changed'**
  String get profilePasswordChanged;

  /// No description provided for @profileTempPasswordNotice.
  ///
  /// In en, this message translates to:
  /// **'You signed in with a temporary password. Please choose a new password to continue. Enter the temporary password as your current password.'**
  String get profileTempPasswordNotice;

  /// No description provided for @profileCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get profileCurrentPassword;

  /// No description provided for @profileCurrentPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password'**
  String get profileCurrentPasswordHint;

  /// No description provided for @profileNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get profileNewPassword;

  /// No description provided for @profileNewPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get profileNewPasswordHint;

  /// No description provided for @profileConfirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get profileConfirmNewPassword;

  /// No description provided for @profileConfirmNewPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Repeat the new password'**
  String get profileConfirmNewPasswordHint;

  /// No description provided for @profileUpdatePassword.
  ///
  /// In en, this message translates to:
  /// **'Update password'**
  String get profileUpdatePassword;

  /// No description provided for @profileNoPolicy.
  ///
  /// In en, this message translates to:
  /// **'No policy published yet'**
  String get profileNoPolicy;

  /// No description provided for @profilePrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get profilePrivacyPolicy;

  /// No description provided for @profileLastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated {date}'**
  String profileLastUpdated(String date);

  /// No description provided for @profileRegionAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get profileRegionAll;

  /// No description provided for @profileRegionBrussels.
  ///
  /// In en, this message translates to:
  /// **'Brussels'**
  String get profileRegionBrussels;

  /// No description provided for @profileRegionFlanders.
  ///
  /// In en, this message translates to:
  /// **'Flanders'**
  String get profileRegionFlanders;

  /// No description provided for @profileRegionWallonia.
  ///
  /// In en, this message translates to:
  /// **'Wallonia'**
  String get profileRegionWallonia;

  /// No description provided for @profileSubsidiesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No subsidies found'**
  String get profileSubsidiesEmptyTitle;

  /// No description provided for @profileSubsidiesEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Try another region.'**
  String get profileSubsidiesEmptyMessage;

  /// No description provided for @profileUpTo.
  ///
  /// In en, this message translates to:
  /// **'Up to {amount}'**
  String profileUpTo(String amount);

  /// No description provided for @profileLearnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get profileLearnMore;

  /// No description provided for @profileSubscribedTo.
  ///
  /// In en, this message translates to:
  /// **'You are now subscribed to {name}'**
  String profileSubscribedTo(String name);

  /// No description provided for @profilePaymentCancelled.
  ///
  /// In en, this message translates to:
  /// **'Payment cancelled'**
  String get profilePaymentCancelled;

  /// No description provided for @profilePaymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed. Please try again.'**
  String get profilePaymentFailed;

  /// No description provided for @profileCancelSubscription.
  ///
  /// In en, this message translates to:
  /// **'Cancel subscription'**
  String get profileCancelSubscription;

  /// No description provided for @profileCancelSubscriptionMessage.
  ///
  /// In en, this message translates to:
  /// **'Your plan stays active until the end of the current period, then it will not renew.'**
  String get profileCancelSubscriptionMessage;

  /// No description provided for @profileKeepPlan.
  ///
  /// In en, this message translates to:
  /// **'Keep plan'**
  String get profileKeepPlan;

  /// No description provided for @profileSubscriptionEnding.
  ///
  /// In en, this message translates to:
  /// **'Your subscription will end at the end of the period'**
  String get profileSubscriptionEnding;

  /// No description provided for @profileSubscriptionsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions are not available right now. All features are free to use.'**
  String get profileSubscriptionsUnavailable;

  /// No description provided for @profilePlans.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get profilePlans;

  /// No description provided for @profileNoPlans.
  ///
  /// In en, this message translates to:
  /// **'No plans available.'**
  String get profileNoPlans;

  /// No description provided for @profileCurrentPlan.
  ///
  /// In en, this message translates to:
  /// **'Current plan'**
  String get profileCurrentPlan;

  /// No description provided for @profilePlanPremium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get profilePlanPremium;

  /// No description provided for @profilePlanFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get profilePlanFree;

  /// No description provided for @profileEndsOn.
  ///
  /// In en, this message translates to:
  /// **'Ends on {date} (will not renew)'**
  String profileEndsOn(String date);

  /// No description provided for @profileRenewsOn.
  ///
  /// In en, this message translates to:
  /// **'Renews on {date}'**
  String profileRenewsOn(String date);

  /// No description provided for @profileUpToAssets.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Up to {count} assets}}'**
  String profileUpToAssets(int count);

  /// No description provided for @profileMessagesPerDay.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count} messages per day}}'**
  String profileMessagesPerDay(int count);

  /// No description provided for @profileStatusCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get profileStatusCurrent;

  /// No description provided for @profileSubscribe.
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get profileSubscribe;

  /// Billing period after the price, e.g. "€9 / month"
  ///
  /// In en, this message translates to:
  /// **'month'**
  String get profilePeriodMonth;

  /// No description provided for @profilePeriodMonths.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count} months}}'**
  String profilePeriodMonths(int count);

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Connecting skills, building trust'**
  String get splashTagline;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bg',
    'de',
    'en',
    'es',
    'fr',
    'it',
    'nl',
    'pl',
    'pt',
    'ro',
    'tr',
    'uk',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bg':
      return AppLocalizationsBg();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
