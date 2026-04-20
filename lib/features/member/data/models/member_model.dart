/// ===================================================================
/// Member Model - JSON ↔ Entity conversion
/// ===================================================================
import '../../domain/entities/member_entity.dart';

class MemberModel {
  final String id;
  final String? code;
  final String? name;
  final String? relationship;
  final String? dob;
  final String? policyNo;

  MemberModel({
    required this.id,
    this.code,
    this.name,
    this.relationship,
    this.dob,
    this.policyNo,
  });

  factory MemberModel.fromJson(Map<String, dynamic> json) {
    return MemberModel(
      id: json['Id']?.toString() ?? '',
      code: json['Code']?.toString(),
      name: json['Name']?.toString(),
      relationship: json['Relationship']?.toString(),
      dob: json['Dob']?.toString(),
      policyNo: json['PolicyNo']?.toString(),
    );
  }

  MemberEntity toEntity() {
    return MemberEntity(
      id: id,
      code: code,
      name: name,
      relationship: relationship,
      dob: dob,
      policyNo: policyNo,
    );
  }
}
