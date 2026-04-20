/// ===================================================================
/// User Entity - Thông tin user trong domain layer
/// Không phụ thuộc vào bất kỳ framework nào
/// ===================================================================
import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  /// ID user trong hệ thống iBMI (GUID)
  final String id;

  /// Mã user (thường là SĐT)
  final String code;

  /// Tên đầy đủ
  final String name;

  /// Email
  final String? email;

  /// Số điện thoại
  final String? phone;

  const UserEntity({
    required this.id,
    required this.code,
    this.name = '',
    this.email,
    this.phone,
  });

  @override
  List<Object?> get props => [id, code, name, email, phone];
}
