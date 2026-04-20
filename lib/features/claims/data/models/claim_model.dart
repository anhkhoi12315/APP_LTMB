/// ===================================================================
/// Claim Model - JSON ↔ Entity conversion
/// Parse response từ iBMI /Claim/QueryClaim/VmClaimIntiView
/// ===================================================================
import '../../domain/entities/claim_entity.dart';

class ClaimModel {
  final String id;
  final String? declarationNo;
  final String? recordNo;
  final String? policyNo;
  final String? insuredName;
  final String? insuredCode;
  final double? requestAmount;
  final double? claimAmount;
  final String? status;
  final String? sentDate;
  final String? createdAt;
  final String? treatmentType;
  final String? diagnosis;
  final String? medicalFacility;

  ClaimModel({
    required this.id,
    this.declarationNo,
    this.recordNo,
    this.policyNo,
    this.insuredName,
    this.insuredCode,
    this.requestAmount,
    this.claimAmount,
    this.status,
    this.sentDate,
    this.createdAt,
    this.treatmentType,
    this.diagnosis,
    this.medicalFacility,
  });

  /// Parse từ JSON response iBMI
  factory ClaimModel.fromJson(Map<String, dynamic> json) {
    return ClaimModel(
      id: json['Id']?.toString() ?? '',
      declarationNo: json['DeclarationNo']?.toString(),
      recordNo: json['RecordNo']?.toString(),
      policyNo: json['PolicyNo']?.toString(),
      insuredName: json['InsuredName']?.toString(),
      insuredCode: json['InsuredCode']?.toString(),
      requestAmount: _parseDouble(json['RequestAmount']),
      claimAmount: _parseDouble(json['ClaimAmount']),
      status:
          json['StatusClaimDeclare']?.toString() ?? json['Status']?.toString(),
      sentDate: json['SentDate']?.toString(),
      createdAt: json['CreatedAt']?.toString(),
      treatmentType: json['TreatmentType']?.toString(),
      diagnosis: json['Diagnosis']?.toString(),
      medicalFacility: json['MedicalFacilityName']?.toString(),
    );
  }

  /// Chuyển đổi sang Entity
  ClaimEntity toEntity() {
    return ClaimEntity(
      id: id,
      declarationNo: declarationNo,
      recordNo: recordNo,
      policyNo: policyNo,
      insuredName: insuredName,
      insuredCode: insuredCode,
      requestAmount: requestAmount,
      claimAmount: claimAmount,
      status: status,
      sentDate: sentDate,
      createdAt: createdAt,
      treatmentType: treatmentType,
      diagnosis: diagnosis,
      medicalFacility: medicalFacility,
    );
  }

  /// Helper: parse double an toàn từ dynamic value
  static double? _parseDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    return double.tryParse(value.toString());
  }
}
