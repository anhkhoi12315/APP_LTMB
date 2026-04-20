/// ===================================================================
/// Medical Facility Model - JSON ↔ Entity conversion
/// ===================================================================
import '../../domain/entities/medical_facility_entity.dart';

class MedicalFacilityModel {
  final String id;
  final String? code;
  final String? name;
  final String? nameUnsign;
  final String? address;
  final String? phone;
  final String? city;

  MedicalFacilityModel({
    required this.id,
    this.code,
    this.name,
    this.nameUnsign,
    this.address,
    this.phone,
    this.city,
  });

  factory MedicalFacilityModel.fromJson(Map<String, dynamic> json) {
    return MedicalFacilityModel(
      id: json['Id']?.toString() ?? '',
      code: json['Code']?.toString(),
      name: json['Name']?.toString(),
      nameUnsign: json['NameUnsign']?.toString(),
      address: json['Address']?.toString(),
      phone: json['Phone']?.toString(),
      city: json['City']?.toString(),
    );
  }

  MedicalFacilityEntity toEntity() {
    return MedicalFacilityEntity(
      id: id,
      code: code,
      name: name,
      nameUnsign: nameUnsign,
      address: address,
      phone: phone,
      city: city,
    );
  }
}
