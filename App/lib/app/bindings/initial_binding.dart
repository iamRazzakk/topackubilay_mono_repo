import 'package:get/get.dart';

import '../../core/network/api_client.dart';
import '../../core/services/link_service.dart';
import '../../core/services/payment_service.dart';
import '../../core/services/photo_picker.dart';
import '../../core/services/push_service.dart';
import '../../core/services/session_service.dart';
import '../../core/services/socket_service.dart';
import '../../core/services/storage_service.dart';
import '../../data/repositories/artisan_repository.dart';
import '../../data/repositories/asset_repository.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/catalog_repository.dart';
import '../../data/repositories/chat_repository.dart';
import '../../data/repositories/earnings_repository.dart';
import '../../data/repositories/job_repository.dart';
import '../../data/repositories/notification_repository.dart';
import '../../data/repositories/profile_repository.dart';
import '../../data/repositories/review_repository.dart';
import '../../data/repositories/subscription_repository.dart';
import '../../data/repositories/technician_repository.dart';
import '../../data/repositories/upload_repository.dart';
import '../flows/job_checkout.dart';

/// App-wide services (permanent) and shared repositories (recreated on demand).
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    final storage = Get.find<StorageService>();
    final api = Get.put(ApiClient(storage), permanent: true);
    final socket = Get.put(SocketService(), permanent: true);
    Get.put(SessionService(storage, api, socket), permanent: true);
    Get.put(PushService(), permanent: true);
    Get.put<PaymentService>(StripePaymentService(), permanent: true);
    Get.put(LinkService(), permanent: true);
    Get.lazyPut(PhotoPicker.new, fenix: true);

    Get.lazyPut(() => AuthRepository(api), fenix: true);
    Get.lazyPut(() => ProfileRepository(api), fenix: true);
    Get.lazyPut(() => UploadRepository(api), fenix: true);
    Get.lazyPut(() => CatalogRepository(api), fenix: true);
    Get.lazyPut(() => TechnicianRepository(api), fenix: true);
    Get.lazyPut(() => ArtisanRepository(api), fenix: true);
    Get.lazyPut(() => AssetRepository(api), fenix: true);
    Get.lazyPut(() => ChatRepository(api), fenix: true);
    Get.lazyPut(() => JobRepository(api), fenix: true);
    Get.lazyPut(() => ReviewRepository(api), fenix: true);
    Get.lazyPut(() => NotificationRepository(api), fenix: true);
    Get.lazyPut(() => SubscriptionRepository(api), fenix: true);
    Get.lazyPut(() => EarningsRepository(api), fenix: true);
    Get.lazyPut(() => JobCheckout(Get.find(), Get.find()), fenix: true);
  }
}
