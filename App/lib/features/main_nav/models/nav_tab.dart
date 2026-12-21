import 'package:flutter/widgets.dart';

import '../../../core/constants/app_assets.dart';
import '../../../data/models/user_model.dart';
import '../../activity/views/activity_view.dart';
import '../../agenda/views/agenda_view.dart';
import '../../chat/views/chat_list_view.dart';
import '../../home/views/home_view.dart';
import '../../manage/views/manage_view.dart';
import '../../opportunities/views/opportunities_view.dart';
import '../../planner/views/planner_view.dart';
import '../../profile/views/profile_view.dart';

/// One bottom-navigation tab.
class NavTab {
  const NavTab({
    required this.id,
    required this.label,
    required this.icon,
    required this.page,
  });

  final String id;
  final String label;

  /// SVG asset.
  final String icon;
  final Widget Function() page;

  static NavTab _chat() => NavTab(
    id: 'chat',
    label: 'Chat',
    icon: AppAssets.navChat,
    page: () => const ChatListView(),
  );
  static NavTab _profile() => NavTab(
    id: 'profile',
    label: 'Profile',
    icon: AppAssets.navProfile,
    page: () => const ProfileView(),
  );

  /// Tabs per role (see docs/ARCHITECTURE.md §4).
  static List<NavTab> forRole(UserRole? role) => switch (role) {
    UserRole.technician => [
      NavTab(
        id: 'opportunities',
        label: 'Home',
        icon: AppAssets.navHome,
        page: () => const OpportunitiesView(),
      ),
      NavTab(
        id: 'manage',
        label: 'Manage',
        icon: AppAssets.navActivity,
        page: () => const ManageView(),
      ),
      NavTab(
        id: 'agenda',
        label: 'Planner',
        icon: AppAssets.navPlanner,
        page: () => const AgendaView(),
      ),
      _chat(),
      _profile(),
    ],
    UserRole.employee => [
      NavTab(
        id: 'agenda',
        label: 'Agenda',
        icon: AppAssets.navPlanner,
        page: () => const AgendaView(),
      ),
      _chat(),
      _profile(),
    ],
    _ => [
      NavTab(
        id: 'home',
        label: 'Home',
        icon: AppAssets.navHome,
        page: () => const HomeView(),
      ),
      NavTab(
        id: 'activity',
        label: 'Activity',
        icon: AppAssets.navActivity,
        page: () => const ActivityView(),
      ),
      NavTab(
        id: 'planner',
        label: 'Planner',
        icon: AppAssets.navPlanner,
        page: () => const PlannerView(),
      ),
      _chat(),
      _profile(),
    ],
  };
}
