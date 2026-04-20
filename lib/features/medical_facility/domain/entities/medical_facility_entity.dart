/// ===================================================================
/// Medical Facility Entity - Thông tin cơ sở y tế
/// ===================================================================
import 'package:equatable/equatable.dart';

class MedicalFacilityEntity extends Equatable {
  final String id;
  final String? code;
  final String? name;
  final String? nameUnsign;
  final String? address;
  final String? phone;
  final String? city;

  const MedicalFacilityEntity({
    required this.id,
    this.code,
    this.name,
    this.nameUnsign,
    this.address,
    this.phone,
    this.city,
  });

  @override
  List<Object?> get props => [id, code, name];
}
