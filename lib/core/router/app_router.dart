/// ===================================================================
/// App Router - Điều hướng toàn bộ app bằng GoRouter
/// Hỗ trợ deep link, redirect khi chưa đăng nhập
/// ===================================================================
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/home/presentation/pages/main_shell.dart';
import '../../features/claims/presentation/pages/claim_list_page.dart';
import '../../features/claims/presentation/pages/claim_detail_page.dart';
import '../../features/medical_facility/presentation/pages/medical_facility_page.dart';
import '../../features/member/presentation/pages/member_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';

/// Danh sách tên route
class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String claims = '/claims';
  static const String claimDetail = '/claims/detail';
  static const String medicalFacilities = '/medical-facilities';
  static const String members = '/members';
  static const String profile = '/profile';
}

/// Cấu hình GoRouter
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  debugLogDiagnostics: true,
  routes: [
    // ─── Splash screen (kiểm tra đăng nhập) ──────────────────
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashPage(),
    ),

    // ─── Trang đăng nhập ─────────────────────────────────────
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const LoginPage(),
    ),

    // ─── Shell chính với Bottom Navigation ───────────────────
    ShellRoute(
      builder: (context, state, child) => MainShell(child: child),
      routes: [
        GoRoute(
          path: AppRoutes.home,
          pageBuilder: (context, state) =>
              const NoTransitionPage(child: HomePage()),
        ),
        GoRoute(
          path: AppRoutes.claims,
          pageBuilder: (context, state) =>
              const NoTransitionPage(child: ClaimListPage()),
        ),
        GoRoute(
          path: AppRoutes.medicalFacilities,
          pageBuilder: (context, state) =>
              const NoTransitionPage(child: MedicalFacilityPage()),
        ),
        GoRoute(
          path: AppRoutes.profile,
          pageBuilder: (context, state) =>
              const NoTransitionPage(child: ProfilePage()),
        ),
      ],
    ),

    // ─── Trang chi tiết (ngoài shell) ────────────────────────
    GoRoute(
      path: AppRoutes.claimDetail,
      builder: (context, state) {
        final claimId = state.extra as String? ?? '';
        return ClaimDetailPage(claimId: claimId);
      },
    ),
    GoRoute(
      path: AppRoutes.members,
      builder: (context, state) => const MemberPage(),
    ),
  ],
);
