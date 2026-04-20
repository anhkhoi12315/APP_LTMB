/// ===================================================================
/// Claim Detail Page - Trang chi tiết yêu cầu bồi thường
/// Hiển thị đầy đủ thông tin: người BH, liên hệ, điều trị, thanh toán
/// ===================================================================
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/theme/app_theme.dart';
import '../bloc/claim_list_bloc.dart';

class ClaimDetailPage extends StatefulWidget {
  final String claimId;

  const ClaimDetailPage({super.key, required this.claimId});

  @override
  State<ClaimDetailPage> createState() => _ClaimDetailPageState();
}

class _ClaimDetailPageState extends State<ClaimDetailPage> {
  @override
  void initState() {
    super.initState();
    // Tải chi tiết claim
    final userId = getIt<ApiClient>().ibmiUserId ?? '';
    if (userId.isNotEmpty) {
      context.read<ClaimListBloc>().add(
        LoadClaimDetail(userId: userId, claimId: widget.claimId),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App bar với gradient
      appBar: AppBar(
        title: const Text('Chi tiết bồi thường'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
        ),
      ),

      body: BlocBuilder<ClaimListBloc, ClaimListState>(
        builder: (context, state) {
          if (state is ClaimDetailLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ClaimDetailError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 48,
                    color: AppColors.error,
                  ),
                  const SizedBox(height: 16),
                  Text(state.message),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Quay lại'),
                  ),
                ],
              ),
            );
          }

          if (state is ClaimDetailLoaded) {
            final claim = state.claim;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ─── Thẻ tổng quan ────────────────────────────
                  _buildOverviewCard(
                    claim,
                  ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.05),

                  const SizedBox(height: 16),

                  // ─── Thông tin người được BH ──────────────────
                  _buildSection(
                    title: 'Thông tin người được bảo hiểm',
                    icon: Icons.person_outline,
                    children: [
                      _buildDetailRow('Tên', claim.insuredName),
                      _buildDetailRow('Mã', claim.insuredCode),
                      _buildDetailRow('Số HĐ', claim.policyNo),
                    ],
                  ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.05),

                  const SizedBox(height: 16),

                  // ─── Thông tin điều trị ───────────────────────
                  _buildSection(
                    title: 'Thông tin điều trị',
                    icon: Icons.local_hospital_outlined,
                    children: [
                      _buildDetailRow('Cơ sở y tế', claim.medicalFacility),
                      _buildDetailRow('Loại điều trị', claim.treatmentType),
                      _buildDetailRow('Chuẩn đoán', claim.diagnosis),
                    ],
                  ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.05),

                  const SizedBox(height: 16),

                  // ─── Thông tin thanh toán ─────────────────────
                  _buildSection(
                    title: 'Thông tin thanh toán',
                    icon: Icons.payment_outlined,
                    children: [
                      _buildAmountRow(
                        'Số tiền yêu cầu',
                        claim.requestAmount,
                        AppColors.primary,
                      ),
                      _buildAmountRow(
                        'Số tiền bồi thường',
                        claim.claimAmount,
                        AppColors.success,
                      ),
                    ],
                  ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.05),

                  const SizedBox(height: 32),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  /// Thẻ tổng quan phía trên cùng
  Widget _buildOverviewCard(claim) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Mã khai báo',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  claim.status ?? 'Chờ xử lý',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            claim.declarationNo ?? 'N/A',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Ngày gửi: ${_formatDate(claim.sentDate)}',
            style: const TextStyle(color: Colors.white60, fontSize: 13),
          ),
        ],
      ),
    );
  }

  /// Section với tiêu đề
  Widget _buildSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 20, color: AppColors.primary),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  /// Hàng thông tin chi tiết
  Widget _buildDetailRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(fontSize: 14, color: AppColors.textHint),
            ),
          ),
          Expanded(
            child: Text(
              value ?? '-',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Hàng hiển thị số tiền
  Widget _buildAmountRow(String label, double? amount, Color color) {
    final formatter = NumberFormat('#,###', 'vi_VN');
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 14, color: AppColors.textHint),
          ),
          Text(
            amount != null ? '${formatter.format(amount)} đ' : '0 đ',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null) return '-';
    try {
      return DateFormat('dd/MM/yyyy').format(DateTime.parse(dateStr));
    } catch (_) {
      return dateStr;
    }
  }
}
