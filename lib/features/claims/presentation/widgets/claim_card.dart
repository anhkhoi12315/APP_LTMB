/// ===================================================================
/// Claim Card Widget - Thẻ hiển thị thông tin 1 claim trong danh sách
/// Thiết kế đẹp với badge trạng thái màu, số tiền nổi bật
/// ===================================================================
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/claim_entity.dart';

class ClaimCard extends StatelessWidget {
  final ClaimEntity claim;
  final VoidCallback onTap;

  const ClaimCard({super.key, required this.claim, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ─── Header: Số khai báo + Badge trạng thái ─────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Số khai báo
                  Expanded(
                    child: Text(
                      claim.declarationNo ?? 'Chưa có mã',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  // Badge trạng thái
                  _buildStatusBadge(claim.status),
                ],
              ),

              const SizedBox(height: 12),

              // ─── Thông tin chính ────────────────────────────
              // Tên người được bảo hiểm
              _buildInfoRow(
                icon: Icons.person_outline,
                label: 'Người được BH',
                value: claim.insuredName ?? '-',
              ),

              const SizedBox(height: 8),

              // Số hợp đồng
              _buildInfoRow(
                icon: Icons.description_outlined,
                label: 'Số HĐ',
                value: claim.policyNo ?? '-',
              ),

              const SizedBox(height: 8),

              // Ngày gửi
              _buildInfoRow(
                icon: Icons.calendar_today_outlined,
                label: 'Ngày gửi',
                value: _formatDate(claim.sentDate),
              ),

              const SizedBox(height: 12),

              // ─── Divider ────────────────────────────────────
              Divider(color: Colors.grey.shade100),

              const SizedBox(height: 8),

              // ─── Số tiền ────────────────────────────────────
              Row(
                children: [
                  // Số tiền yêu cầu
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Yêu cầu',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _formatCurrency(claim.requestAmount),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Số tiền bồi thường
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Bồi thường',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _formatCurrency(claim.claimAmount),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.success,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // ─── Nút xem chi tiết ──────────────────────────
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Xem chi tiết',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 12,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Badge hiển thị trạng thái claim
  Widget _buildStatusBadge(String? status) {
    final statusInfo = _getStatusInfo(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: statusInfo.color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: statusInfo.color.withOpacity(0.3)),
      ),
      child: Text(
        statusInfo.label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: statusInfo.color,
        ),
      ),
    );
  }

  /// Hàng thông tin (icon + label + value)
  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.textHint),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: const TextStyle(fontSize: 13, color: AppColors.textHint),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  /// Lấy thông tin hiển thị theo trạng thái
  ({String label, Color color}) _getStatusInfo(String? status) {
    switch (status?.toLowerCase()) {
      case 'approved':
      case 'đã duyệt':
        return (label: 'Đã duyệt', color: AppColors.statusApproved);
      case 'rejected':
      case 'từ chối':
        return (label: 'Từ chối', color: AppColors.statusRejected);
      case 'processing':
      case 'đang xử lý':
        return (label: 'Đang xử lý', color: AppColors.statusProcessing);
      case 'pending':
      case 'chờ xử lý':
      default:
        return (label: 'Chờ xử lý', color: AppColors.statusPending);
    }
  }

  /// Format số tiền VND
  String _formatCurrency(double? amount) {
    if (amount == null) return '0 đ';
    final formatter = NumberFormat('#,###', 'vi_VN');
    return '${formatter.format(amount)} đ';
  }

  /// Format ngày tháng
  String _formatDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return '-';
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('dd/MM/yyyy').format(date);
    } catch (_) {
      return dateStr;
    }
  }
}
