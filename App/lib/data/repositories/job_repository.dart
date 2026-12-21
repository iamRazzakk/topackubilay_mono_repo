import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_response.dart';
import '../models/job_model.dart';

class JobRepository {
  JobRepository(this._api);

  final ApiClient _api;

  /// [statuses]: e.g. ['IN_PROGRESS', 'ASSIGNED'].
  Future<Paginated<JobModel>> list({int page = 1, List<String>? statuses}) => _api.get(
        ApiEndpoints.jobs,
        query: {'page': page, 'limit': 10, 'status': statuses?.join(',')},
        map: Mappers.page(JobModel.fromJson),
      );

  Future<JobModel> get(String id) => _api.get(ApiEndpoints.job(id), map: Mappers.object(JobModel.fromJson));

  Future<AcceptQuotationResult> acceptQuotation(String quotationId, {String? idempotencyKey}) => _api.post(
        ApiEndpoints.quotationAccept(quotationId),
        idempotencyKey: idempotencyKey ?? ApiClient.newIdempotencyKey(),
        map: Mappers.object(AcceptQuotationResult.fromJson),
      );

  Future<void> declineQuotation(String quotationId) => _api.post(ApiEndpoints.quotationDecline(quotationId), map: Mappers.none);

  Future<PaymentSheetParams> payment(String jobId, {String? idempotencyKey}) => _api.post(
        ApiEndpoints.jobPayment(jobId),
        idempotencyKey: idempotencyKey ?? ApiClient.newIdempotencyKey(),
        map: Mappers.object(PaymentSheetParams.fromJson),
      );

  Future<JobModel> cancel(String id) => _post(ApiEndpoints.jobCancel(id));

  Future<JobModel> start(String id) => _post(ApiEndpoints.jobStart(id));

  Future<JobModel> submitEvidence(String id, {String? note, String? summary, List<String> photoKeys = const []}) =>
      _post(ApiEndpoints.jobEvidence(id), body: {'note': ?note, 'summary': ?summary, 'photoKeys': photoKeys});

  Future<JobModel> requestRevision(String id, String text) => _post(ApiEndpoints.jobRevision(id), body: {'text': text});

  Future<JobModel> validate(String id, {String? note}) => _api.post(
        ApiEndpoints.jobValidate(id),
        body: {'note': ?note},
        idempotencyKey: ApiClient.newIdempotencyKey(),
        map: Mappers.object(JobModel.fromJson),
      );

  Future<JobModel> dispute(String id, String reason) => _post(ApiEndpoints.jobDispute(id), body: {'reason': reason});

  Future<InvoiceModel> invoice(String id) => _api.get(ApiEndpoints.jobInvoice(id), map: Mappers.object(InvoiceModel.fromJson));

  Future<JobModel> _post(String path, {Object? body}) => _api.post(path, body: body, map: Mappers.object(JobModel.fromJson));
}
