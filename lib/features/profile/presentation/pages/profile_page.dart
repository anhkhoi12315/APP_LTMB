/// ===================================================================
/// Profile Page - Trang tài khoản cá nhân
/// Hiển thị thông tin user, cài đặt, đăng xuất
/// ===================================================================
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            _buildProfileHeader(context),

            const SizedBox(height: 20),

            // Menu
            _buildMenuSection(context),

            const SizedBox(height: 20),

            // Nút đăng xuất
            _buildLogoutButton(context),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(bottom: 30),
      decoration: const BoxDecoration(
        gradient: AppColors.headerGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              String name = 'Khách';
              String code = '';
              if (state is AuthAuthenticated && state.user != null) {
                name = state.user!.name.isNotEmpty
                    ? state.user!.name
                    : state.user!.code;
                code = state.user!.code;
              }

              return Column(
                children: [
                  const SizedBox(height: 20),

                  // Avatar
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.4),
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        _getInitials(name),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ).animate().scale(delay: 200.ms),

                  const SizedBox(height: 14),

                  Text(
                    name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ).animate().fadeIn(delay: 300.ms),

                  if (code.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Mã: $code',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 14,
                      ),
                    ).animate().fadeIn(delay: 400.ms),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildMenuSection(BuildContext context) {
    final items = [
      (
        icon: Icons.person_outline,
        title: 'Thông tin cá nhân',
        subtitle: 'Cập nhật hồ sơ',
      ),
      (
        icon: Icons.people_outline,
        title: 'Người thụ hưởng',
        subtitle: 'Quản lý thành viên',
      ),
      (
        icon: Icons.history,
        title: 'Lịch sử giao dịch',
        subtitle: 'Xem lại các yêu cầu',
      ),
      (
        icon: Icons.notifications_outlined,
        title: 'Thông báo',
        subtitle: 'Cài đặt thông báo',
      ),
      (
        icon: Icons.lock_outline,
        title: 'Đổi mật khẩu',
        subtitle: 'Bảo mật tài khoản',
      ),
      (
        icon: Icons.info_outline,
        title: 'Về ứng dụng',
        subtitle: 'Phiên bản 1.0.0',
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 15,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            return Column(
              children: [
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 4,
                  ),
                  leading: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(item.icon, color: AppColors.primary, size: 22),
                  ),
                  title: Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  subtitle: Text(
                    item.subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textHint,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                    color: AppColors.textHint,
                  ),
                  onTap: () {
                    if (index == 1) {
                      context.push(AppRoutes.members);
                    }
                  },
                ).animate().fadeIn(
                  delay: Duration(milliseconds: 300 + (index * 60)),
                  duration: 350.ms,
                ),
                if (index < items.length - 1)
                  Divider(height: 1, indent: 76, color: Colors.grey.shade100),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: OutlinedButton.icon(
          onPressed: () {
            context.read<AuthBloc>().add(LogoutRequested());
            context.go(AppRoutes.login);
          },
          icon: const Icon(Icons.logout, color: AppColors.error),
          label: const Text(
            'Đăng xuất',
            style: TextStyle(
              color: AppColors.error,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: AppColors.error),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ),
    ).animate().fadeIn(delay: 700.ms);
  }

  String _getInitials(String name) {
    if (name.isEmpty) return '?';
    final parts = name.trim().split(' ');
    if (parts.length >= 2)
      return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    return parts.first[0].toUpperCase();
  }
}
