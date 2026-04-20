/// ===================================================================
/// Claim Entity - Thông tin bồi thường bảo hiểm (domain layer)
/// ===================================================================
import 'package:equatable/equatable.dart';

class ClaimEntity extends Equatable {
  /// ID claim trong iBMI
  final String id;

  /// Số khai báo
  final String? declarationNo;

  /// Số hồ sơ
  final String? recordNo;

  /// Số hợp đồng bảo hiểm
  final String? policyNo;

  /// Tên người được bảo hiểm
  final String? insuredName;

  /// Mã người được bảo hiểm
  final String? insuredCode;

  /// Số tiền yêu cầu bồi thường
  final double? requestAmount;

  /// Số tiền đã bồi thường
  final double? claimAmount;

  /// Trạng thái claim (Pending, Approved, Rejected, Processing)
  final String? status;

  /// Ngày gửi yêu cầu
  final String? sentDate;

  /// Ngày tạo
  final String? createdAt;

  /// Loại điều trị
  final String? treatmentType;

  /// Chuẩn đoán
  final String? diagnosis;

  /// Tên cơ sở y tế
  final String? medicalFacility;

  const ClaimEntity({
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

  @override
  List<Object?> get props => [id, declarationNo, status];
}
