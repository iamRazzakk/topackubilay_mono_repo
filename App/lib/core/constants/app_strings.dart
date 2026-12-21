/// Reusable UI strings.
class AppStrings {
  AppStrings._();

  static const String appName = 'Belwork';
  static const String tagline = 'Connecting skills, building trust';

  static const String genericError = 'Something went wrong. Please try again.';
  static const String noInternet = 'No internet connection. Check your network and try again.';
  static const String sessionExpired = 'Your session has expired. Please sign in again.';
  static const String retry = 'Retry';
  static const String goHome = 'Go To Home';
  static const String cancel = 'Cancel';
  static const String save = 'Save';
  static const String submit = 'Submit';
  static const String seeAll = 'See all';

  /// Languages offered on first launch (code → label).
  static const Map<String, String> languages = {
    'en': 'English',
    'fr': 'Français',
    'nl': 'Nederlands',
    'de': 'Deutsch',
    'pl': 'Polski',
    'uk': 'Українська',
    'bg': 'Български',
    'ar': 'العربية',
    'tr': 'Türkçe',
    'ro': 'Română',
    'es': 'Español',
    'it': 'Italiano',
    'pt': 'Português',
  };

  /// Review appeal reasons (value sent to the API → label).
  static const Map<String, String> appealReasons = {
    'false_review': 'False Review',
    'abuse': 'Abuse',
    'off_topic': 'Off Topic',
    'misleading': 'Misleading',
    'policy_violation': 'Policy Violation',
    'spam': 'Spam',
    'mistake': 'Mistake',
    'other': 'Other',
  };
}
