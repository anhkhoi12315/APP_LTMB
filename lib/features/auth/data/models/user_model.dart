/// ===================================================================
/// User Model - Model chuyển đổi JSON ↔ Entity
/// Dùng trong data layer để parse response từ iBMI API
/// ===================================================================
import '../../domain/entities/user_entity.dart';

class UserModel {
  final String id;
  final String code;
  final String name;
  final String? email;
  final String? phone;

  UserModel({
    required this.id,
    required this.code,
    this.name = '',
    this.email,
    this.phone,
  });

  /// Parse từ JSON response của iBMI API
  /// Response dạng: { "Id": "guid", "Code": "0372234412", "Name": "..." }
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['Id']?.toString() ?? json['id']?.toString() ?? '',
      code: json['Code']?.toString() ?? json['code']?.toString() ?? '',
      name: json['Name']?.toString() ?? json['name']?.toString() ?? '',
      email: json['Email']?.toString() ?? json['email']?.toString(),
      phone: json['Phone']?.toString() ?? json['phone']?.toString(),
    );
  }

  /// Chuyển đổi sang Entity (domain layer)
  UserEntity toEntity() {
    return UserEntity(
      id: id,
      code: code,
      name: name,
      email: email,
      phone: phone,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Id': id,
      'Code': code,
      'Name': name,
      'Email': email,
      'Phone': phone,
    };
  }
}
