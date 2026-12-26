import '../l10n/l10n.dart';

/// Reusable UI strings. Everything except the app name is translated
/// (getters, so they follow the language picked at the moment of use).
class AppStrings {
  AppStrings._();

  static const String appName = 'Belwork';

  /// Where "Contact support" e-mails go.
  static const String supportEmail = 'support@belwork.be';
  static String get tagline => l10n.coreAppTagline;

  static String get genericError => l10n.coreGenericError;
  static String get noInternet => l10n.coreNoInternet;
  static String get sessionExpired => l10n.coreSessionExpired;
  static String get retry => l10n.coreRetry;
  static String get goHome => l10n.coreGoHome;
  static String get cancel => l10n.commonCancel;
  static String get save => l10n.commonSave;
  static String get submit => l10n.coreSubmit;
  static String get seeAll => l10n.coreSeeAll;

  /// Review appeal reasons: values sent to the API.
  static const List<String> appealReasonValues = [
    'false_review',
    'abuse',
    'off_topic',
    'misleading',
    'policy_violation',
    'spam',
    'mistake',
    'other',
  ];

  /// Review appeal reasons (value sent to the API → translated label).
  static Map<String, String> get appealReasons => {for (final value in appealReasonValues) value: appealReasonLabel(value)};

  /// Translated label of an appeal reason (the value itself when unknown).
  static String appealReasonLabel(String value) => switch (value) {
        'false_review' => l10n.coreAppealFalseReview,
        'abuse' => l10n.coreAppealAbuse,
        'off_topic' => l10n.coreAppealOffTopic,
        'misleading' => l10n.coreAppealMisleading,
        'policy_violation' => l10n.coreAppealPolicyViolation,
        'spam' => l10n.coreAppealSpam,
        'mistake' => l10n.coreAppealMistake,
        'other' => l10n.coreAppealOther,
        _ => value,
      };
}
