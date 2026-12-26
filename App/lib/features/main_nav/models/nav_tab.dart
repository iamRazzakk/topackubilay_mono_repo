import 'package:flutter/widgets.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/l10n/l10n.dart';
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
    required this.labelOf,
    required this.icon,
    required this.page,
  });

  final String id;

  /// Read at build time so the label follows the current language.
  final String Function() labelOf;
  String get label => labelOf();

  /// SVG asset.
  final String icon;
  final Widget Function() page;

  static NavTab _chat() => NavTab(
    id: 'chat',
    labelOf: () => l10n.mainNavChat,
    icon: AppAssets.navChat,
    page: () => const ChatListView(),
  );
  static NavTab _profile() => NavTab(
    id: 'profile',
    labelOf: () => l10n.mainNavProfile,
    icon: AppAssets.navProfile,
    page: () => const ProfileView(),
  );

  /// Tabs per role (see docs/ARCHITECTURE.md §4).
  static List<NavTab> forRole(UserRole? role) => switch (role) {
    UserRole.technician => [
      NavTab(
        id: 'opportunities',
        labelOf: () => l10n.mainNavHome,
        icon: AppAssets.navHome,
        page: () => const OpportunitiesView(),
      ),
      NavTab(
        id: 'manage',
        labelOf: () => l10n.mainNavManage,
        icon: AppAssets.navActivity,
        page: () => const ManageView(),
      ),
      NavTab(
        id: 'agenda',
        labelOf: () => l10n.mainNavPlanner,
        icon: AppAssets.navPlanner,
        page: () => const AgendaView(),
      ),
      _chat(),
      _profile(),
    ],
    UserRole.employee => [
      NavTab(
        id: 'agenda',
        labelOf: () => l10n.mainNavAgenda,
        icon: AppAssets.navPlanner,
        page: () => const AgendaView(),
      ),
      _chat(),
      _profile(),
    ],
    _ => [
      NavTab(
        id: 'home',
        labelOf: () => l10n.mainNavHome,
        icon: AppAssets.navHome,
        page: () => const HomeView(),
      ),
      NavTab(
        id: 'activity',
        labelOf: () => l10n.mainNavActivity,
        icon: AppAssets.navActivity,
        page: () => const ActivityView(),
      ),
      NavTab(
        id: 'planner',
        labelOf: () => l10n.mainNavPlanner,
        icon: AppAssets.navPlanner,
        page: () => const PlannerView(),
      ),
      _chat(),
      _profile(),
    ],
  };
}
