/// ===================================================================
/// Claim List Page - Danh sách yêu cầu bồi thường
/// Hiển thị danh sách claim với filter theo trạng thái
/// ===================================================================
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/network/api_client.dart';
import '../bloc/claim_list_bloc.dart';
import '../widgets/claim_card.dart';
import '../widgets/claim_status_filter.dart';

class ClaimListPage extends StatefulWidget {
  const ClaimListPage({super.key});

  @override
  State<ClaimListPage> createState() => _ClaimListPageState();
}

class _ClaimListPageState extends State<ClaimListPage> {
  String _selectedStatus = ''; // Rỗng = tất cả

  @override
  void initState() {
    super.initState();
    _loadClaims();
  }

  /// Tải danh sách claim từ iBMI
  void _loadClaims() {
    final userId = getIt<ApiClient>().ibmiUserId ?? '';
    if (userId.isNotEmpty) {
      context.read<ClaimListBloc>().add(
        LoadClaimList(userId: userId, statusFilter: _selectedStatus),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ─── App Bar gradient ────────────────────────────────
          SliverAppBar(
            expandedHeight: 140,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'Bồi thường',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.primaryGradient,
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 20, left: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.assignment_outlined,
                          color: Colors.white54,
                          size: 40,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ─── Filter theo trạng thái ──────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: ClaimStatusFilter(
                selectedStatus: _selectedStatus,
                onStatusChanged: (status) {
                  setState(() => _selectedStatus = status);
                  _loadClaims();
                },
              ),
            ).animate().fadeIn(delay: 200.ms),
          ),

          // ─── Danh sách claim ────────────────────────────────
          BlocBuilder<ClaimListBloc, ClaimListState>(
            builder: (context, state) {
              if (state is ClaimListLoading) {
                return const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              if (state is ClaimListError) {
                return SliverFillRemaining(
                  child: _buildErrorWidget(state.message),
                );
              }

              if (state is ClaimListLoaded) {
                if (state.claims.isEmpty) {
                  return SliverFillRemaining(child: _buildEmptyWidget());
                }

                return SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final claim = state.claims[index];
                      return ClaimCard(
                        claim: claim,
                        onTap: () {
                          // Mở chi tiết claim
                          context.push(AppRoutes.claimDetail, extra: claim.id);
                        },
                      ).animate().fadeIn(
                        delay: Duration(milliseconds: 100 * index),
                        duration: 400.ms,
                      );
                    }, childCount: state.claims.length),
                  ),
                );
              }

              return const SliverToBoxAdapter(child: SizedBox.shrink());
            },
          ),
        ],
      ),
    );
  }

  /// Widget hiển thị khi danh sách rỗng
  Widget _buildEmptyWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inbox_outlined, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            'Chưa có yêu cầu bồi thường',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Các yêu cầu bồi thường sẽ hiển thị ở đây',
            style: TextStyle(fontSize: 14, color: Colors.grey.shade400),
          ),
        ],
      ),
    );
  }

  /// Widget hiển thị khi có lỗi
  Widget _buildErrorWidget(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: AppColors.error),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: _loadClaims,
              icon: const Icon(Icons.refresh),
              label: const Text('Thử lại'),
            ),
          ],
        ),
      ),
    );
  }
}
