import '../../core/l10n/l10n.dart';
import '../../core/network/api_response.dart';

class SubscriptionPackage {
  const SubscriptionPackage({
    required this.id,
    required this.packageId,
    required this.name,
    required this.price,
    this.currency = 'EUR',
    this.interval = 'monthly',
    this.durationMonths = 1,
    this.features = const [],
    this.activeUsers = 0,
  });

  factory SubscriptionPackage.fromJson(JsonMap json) => SubscriptionPackage(
        id: asString(json['id']),
        packageId: asString(json['packageId']),
        name: asString(json['name']),
        price: asDouble(json['price']),
        currency: asString(json['currency'], 'EUR'),
        interval: asString(json['interval'], 'monthly'),
        durationMonths: asInt(json['durationMonths'], 1),
        features: asStringList(json['features']),
        activeUsers: asInt(json['activeUsers']),
      );

  final String id;
  final String packageId;
  final String name;
  final double price;
  final String currency;
  final String interval;
  final int durationMonths;
  final List<String> features;
  final int activeUsers;

  bool get isFree => price <= 0;
  String get periodLabel => durationMonths == 1 ? l10n.modelsPeriodMonth : l10n.modelsPeriodMonths(durationMonths);
}

/// `GET /subscriptions/me`.
class MySubscription {
  const MySubscription({
    required this.enabled,
    required this.premium,
    this.packageId,
    this.packageName,
    this.status,
    this.currentPeriodEnd,
    this.cancelAtPeriodEnd = false,
    this.maxAssets,
    this.dailyMessages,
  });

  factory MySubscription.fromJson(JsonMap json) {
    final subscription = asMap(json['subscription']);
    final package = asMapOrNull(json['package']);
    final entitlements = asMap(json['entitlements']);
    return MySubscription(
      enabled: asBool(json['enabled']),
      premium: asBool(entitlements['premium']),
      packageId: asStringOrNull(package?['id']),
      packageName: asStringOrNull(package?['name']),
      status: asStringOrNull(subscription['status']),
      currentPeriodEnd: asDate(subscription['currentPeriodEnd']),
      cancelAtPeriodEnd: asBool(subscription['cancelAtPeriodEnd']),
      maxAssets: entitlements['maxAssets'] == null ? null : asInt(entitlements['maxAssets']),
      dailyMessages: entitlements['dailyMessages'] == null ? null : asInt(entitlements['dailyMessages']),
    );
  }

  final bool enabled;
  final bool premium;
  final String? packageId;
  final String? packageName;
  final String? status;
  final DateTime? currentPeriodEnd;
  final bool cancelAtPeriodEnd;
  final int? maxAssets;
  final int? dailyMessages;
}

/// `POST /subscriptions/checkout`: PaymentSheet params for the first invoice.
class SubscriptionCheckout {
  const SubscriptionCheckout({required this.clientSecret, this.publishableKey, this.customerId, this.ephemeralKey});

  factory SubscriptionCheckout.fromJson(JsonMap json) => SubscriptionCheckout(
        clientSecret: asString(json['clientSecret']),
        publishableKey: asStringOrNull(json['publishableKey']),
        customerId: asStringOrNull(json['customerId']),
        ephemeralKey: asStringOrNull(json['ephemeralKey']),
      );

  final String clientSecret;
  final String? publishableKey;
  final String? customerId;
  final String? ephemeralKey;
}
