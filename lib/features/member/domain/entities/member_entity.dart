/// ===================================================================
/// Member Entity - Thông tin người thụ hưởng
/// ===================================================================
import 'package:equatable/equatable.dart';

class MemberEntity extends Equatable {
  final String id;
  final String? code;
  final String? name;
  final String? relationship;
  final String? dob;
  final String? policyNo;

  const MemberEntity({
    required this.id,
    this.code,
    this.name,
    this.relationship,
    this.dob,
    this.policyNo,
  });

  @override
  List<Object?> get props => [id, code, name];
}
