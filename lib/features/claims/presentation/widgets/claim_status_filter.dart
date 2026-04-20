/// ===================================================================
/// Claim Status Filter - Bộ lọc trạng thái claim
/// Hiển thị dạng chip ngang, có thể scroll
/// ===================================================================
import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class ClaimStatusFilter extends StatelessWidget {
  final String selectedStatus;
  final ValueChanged<String> onStatusChanged;

  const ClaimStatusFilter({
    super.key,
    required this.selectedStatus,
    required this.onStatusChanged,
  });

  /// Danh sách các trạng thái filter
  static const List<({String value, String label, IconData icon})> _statuses = [
    (value: '', label: 'Tất cả', icon: Icons.list_alt),
    (value: 'Pending', label: 'Chờ xử lý', icon: Icons.hourglass_empty),
    (value: 'Processing', label: 'Đang xử lý', icon: Icons.sync),
    (value: 'Approved', label: 'Đã duyệt', icon: Icons.check_circle_outline),
    (value: 'Rejected', label: 'Từ chối', icon: Icons.cancel_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _statuses.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final status = _statuses[index];
          final isSelected = selectedStatus == status.value;

          return FilterChip(
            selected: isSelected,
            label: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  status.icon,
                  size: 16,
                  color: isSelected ? Colors.white : AppColors.textSecondary,
                ),
                const SizedBox(width: 6),
                Text(status.label),
              ],
            ),
            labelStyle: TextStyle(
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              color: isSelected ? Colors.white : AppColors.textSecondary,
            ),
            backgroundColor: AppColors.surfaceVariant,
            selectedColor: AppColors.primary,
            checkmarkColor: Colors.white,
            showCheckmark: false,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                color: isSelected ? AppColors.primary : Colors.grey.shade200,
              ),
            ),
            onSelected: (_) => onStatusChanged(status.value),
          );
        },
      ),
    );
  }
}
