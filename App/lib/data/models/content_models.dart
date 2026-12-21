import '../../core/network/api_response.dart';

/// Terms / privacy / about (HTML).
class SiteContent {
  const SiteContent({required this.content, this.updatedAt});

  factory SiteContent.fromJson(JsonMap json) => SiteContent(content: asString(json['content']), updatedAt: asDate(json['updatedAt']));

  final String content;
  final DateTime? updatedAt;

  /// Plain text (the app has no HTML renderer).
  String get plainText => content
      .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n')
      .replaceAll(RegExp(r'</(p|h\d|li|div)>', caseSensitive: false), '\n\n')
      .replaceAll(RegExp(r'<li[^>]*>', caseSensitive: false), '• ')
      .replaceAll(RegExp(r'<[^>]+>'), '')
      .replaceAll('&nbsp;', ' ')
      .replaceAll('&amp;', '&')
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>')
      .replaceAll(RegExp(r'\n{3,}'), '\n\n')
      .trim();
}

/// Regional subsidy (grant).
class GrantModel {
  const GrantModel({required this.id, required this.title, required this.amount, this.subtitle, this.learnMoreUrl, this.category});

  factory GrantModel.fromJson(JsonMap json) => GrantModel(
        id: asString(json['id']),
        title: asString(json['title']),
        amount: asDouble(json['amount']),
        subtitle: asStringOrNull(json['subtitle']),
        learnMoreUrl: asStringOrNull(json['learnMoreUrl']),
        category: asStringOrNull(json['category']),
      );

  final String id;
  final String title;
  final double amount;
  final String? subtitle;
  final String? learnMoreUrl;

  /// all / brussels / flanders / wallonia
  final String? category;
}
