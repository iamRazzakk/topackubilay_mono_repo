import 'package:get/get.dart';

import '../../activity/bindings/activity_binding.dart';
import '../../agenda/bindings/agenda_binding.dart';
import '../../chat/bindings/chat_list_binding.dart';
import '../../home/bindings/home_binding.dart';
import '../../manage/bindings/manage_binding.dart';
import '../../opportunities/bindings/opportunities_binding.dart';
import '../../planner/bindings/planner_binding.dart';
import '../../profile/bindings/profile_binding.dart';
import '../controllers/main_nav_controller.dart';

/// The shell plus every tab's binding (all lazy + fenix: a tab's controller exists once opened).
class MainNavBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MainNavController(Get.find()));
    HomeBinding().dependencies();
    ActivityBinding().dependencies();
    PlannerBinding().dependencies();
    OpportunitiesBinding().dependencies();
    ManageBinding().dependencies();
    AgendaBinding().dependencies();
    ChatListBinding().dependencies();
    ProfileBinding().dependencies();
  }
}
