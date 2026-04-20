/// ===================================================================
/// Home Page - Trang chủ ứng dụng Bảo Minh Insurance
/// Hiển thị: banner, thống kê nhanh, menu dịch vụ, sản phẩm
/// Thiết kế sáng tạo, hiện đại, chuẩn app bảo hiểm
/// ===================================================================
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ─── Header gradient + thông tin user ──────────────
            _buildHeader(context, size),

            // ─── Menu dịch vụ nhanh ────────────────────────────
            _buildQuickServices(context),

            // ─── Banner quảng cáo ──────────────────────────────
            _buildPromoBanner(context),

            // ─── Sản phẩm bảo hiểm ────────────────────────────
            _buildInsuranceProducts(context),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  /// Header gradient với tên user và thống kê
  Widget _buildHeader(BuildContext context, Size size) {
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),

              // Hàng trên: Logo + Notification
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.shield_outlined,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'Bảo Minh',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  // Nút thông báo
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.notifications_outlined,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ],
              ).animate().fadeIn(duration: 400.ms),

              const SizedBox(height: 20),

              // Tên user
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, state) {
                  String userName = 'Khách';
                  if (state is AuthAuthenticated && state.user != null) {
                    userName = state.user!.name.isNotEmpty
                        ? state.user!.name
                        : state.user!.code;
                  }
                  return Text(
                    'Xin chào, $userName 👋',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  );
                },
              ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.1),

              const SizedBox(height: 6),

              Text(
                'Quản lý bảo hiểm dễ dàng',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 14,
                ),
              ).animate().fadeIn(delay: 300.ms),

              const SizedBox(height: 20),

              // ─── Thẻ thống kê nhanh ───────────────────────
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatItem(
                      icon: Icons.assignment_outlined,
                      label: 'Bồi thường',
                      value: '--',
                      color: AppColors.primary,
                    ),
                    Container(
                      width: 1,
                      height: 40,
                      color: Colors.grey.shade200,
                    ),
                    _buildStatItem(
                      icon: Icons.check_circle_outline,
                      label: 'Đã duyệt',
                      value: '--',
                      color: AppColors.success,
                    ),
                    Container(
                      width: 1,
                      height: 40,
                      color: Colors.grey.shade200,
                    ),
                    _buildStatItem(
                      icon: Icons.hourglass_empty,
                      label: 'Đang chờ',
                      value: '--',
                      color: AppColors.warning,
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1),
            ],
          ),
        ),
      ),
    );
  }

  /// Widget thống kê nhỏ
  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 22),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: AppColors.textHint),
        ),
      ],
    );
  }

  /// Menu dịch vụ nhanh (grid 2x2)
  Widget _buildQuickServices(BuildContext context) {
    final services = [
      (
        icon: Icons.assignment_add,
        label: 'Yêu cầu\nbồi thường',
        color: AppColors.primary,
        route: AppRoutes.claims,
      ),
      (
        icon: Icons.local_hospital,
        label: 'Cơ sở\ny tế',
        color: AppColors.info,
        route: AppRoutes.medicalFacilities,
      ),
      (
        icon: Icons.people_outline,
        label: 'Người\nthụ hưởng',
        color: AppColors.success,
        route: AppRoutes.members,
      ),
      (
        icon: Icons.shield_outlined,
        label: 'Mua\nbảo hiểm',
        color: AppColors.warning,
        route: '', // Coming soon
      ),
    ];

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Dịch vụ',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ).animate().fadeIn(delay: 500.ms),

          const SizedBox(height: 16),

          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 4,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.85,
            children: services.asMap().entries.map((entry) {
              final index = entry.key;
              final service = entry.value;
              return GestureDetector(
                onTap: () {
                  if (service.route.isNotEmpty) {
                    context.go(service.route);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Tính năng đang phát triển'),
                      ),
                    );
                  }
                },
                child: Column(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: service.color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(service.icon, color: service.color, size: 28),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      service.label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(
                delay: Duration(milliseconds: 550 + (index * 80)),
                duration: 400.ms,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  /// Banner quảng cáo / khuyến mãi
  Widget _buildPromoBanner(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF667EEA).withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Bảo hiểm sức khỏe',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'An tâm bảo vệ gia đình bạn với gói bảo hiểm toàn diện',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Tìm hiểu ngay',
                      style: TextStyle(
                        color: Color(0xFF667EEA),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.favorite_border,
                color: Colors.white,
                size: 40,
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.1);
  }

  /// Sản phẩm bảo hiểm
  Widget _buildInsuranceProducts(BuildContext context) {
    final products = [
      (
        icon: Icons.directions_car_outlined,
        title: 'BH Ô tô',
        desc: 'Vật chất xe',
        color: const Color(0xFFFF6B6B),
      ),
      (
        icon: Icons.two_wheeler,
        title: 'BH Xe máy',
        desc: 'TNDS bắt buộc',
        color: const Color(0xFF4ECDC4),
      ),
      (
        icon: Icons.home_outlined,
        title: 'BH Nhà',
        desc: 'Tài sản & Hỏa hoạn',
        color: const Color(0xFF45B7D1),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Sản phẩm bảo hiểm',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Xem tất cả',
                  style: TextStyle(color: AppColors.primary),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          SizedBox(
            height: 140,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final product = products[index];
                return Container(
                  width: 140,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: product.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: product.color.withOpacity(0.2)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: product.color.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          product.icon,
                          color: product.color,
                          size: 24,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        product.title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: product.color,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        product.desc,
                        style: TextStyle(
                          fontSize: 11,
                          color: product.color.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(
                  delay: Duration(milliseconds: 800 + (index * 100)),
                  duration: 400.ms,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
