import '../../core/network/api_response.dart';

class EarningsSummary {
  const EarningsSummary({
    this.netEarning = 0,
    this.pending = 0,
    this.paidJobs = 0,
    this.pendingJobs = 0,
    this.currency = 'EUR',
    this.hasPayoutAccount = false,
    this.payoutsEnabled = false,
  });

  factory EarningsSummary.fromJson(JsonMap json) => EarningsSummary(
        netEarning: asDouble(json['netEarning']),
        pending: asDouble(json['pending']),
        paidJobs: asInt(json['paidJobs']),
        pendingJobs: asInt(json['pendingJobs']),
        currency: asString(json['currency'], 'EUR'),
        hasPayoutAccount: asBool(json['hasPayoutAccount']),
        payoutsEnabled: asBool(json['payoutsEnabled']),
      );

  final double netEarning;
  final double pending;
  final int paidJobs;
  final int pendingJobs;
  final String currency;
  final bool hasPayoutAccount;
  final bool payoutsEnabled;
}

class PayoutModel {
  const PayoutModel({required this.id, required this.amount, required this.status, this.method, this.jobId, this.transactionId, this.createdAt});

  factory PayoutModel.fromJson(JsonMap json) => PayoutModel(
        id: asString(json['id']),
        amount: asDouble(json['amount']),
        status: asString(json['status'], 'pending'),
        method: asStringOrNull(json['method']),
        jobId: asStringOrNull(json['jobId']),
        transactionId: asStringOrNull(json['transactionId']),
        createdAt: asDate(json['createdAt']),
      );

  final String id;
  final double amount;
  final String status;
  final String? method;
  final String? jobId;
  final String? transactionId;
  final DateTime? createdAt;
}

class ConnectStatus {
  const ConnectStatus({this.hasAccount = false, this.payoutsEnabled = false, this.detailsSubmitted = false, this.requirementsDue = const []});

  factory ConnectStatus.fromJson(JsonMap json) => ConnectStatus(
        hasAccount: asBool(json['hasAccount']),
        payoutsEnabled: asBool(json['payoutsEnabled']),
        detailsSubmitted: asBool(json['detailsSubmitted']),
        requirementsDue: asStringList(json['requirementsDue']),
      );

  final bool hasAccount;
  final bool payoutsEnabled;
  final bool detailsSubmitted;
  final List<String> requirementsDue;
}
