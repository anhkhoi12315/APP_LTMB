/// ===================================================================
/// Claim Repository Interface - Contract cho data layer
/// ===================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/claim_entity.dart';

abstract class ClaimRepository {
  /// Lấy danh sách claim theo userId
  /// [userId] - iBMI User GUID
  /// [limit] - Số record mỗi trang
  /// [offset] - Vị trí bắt đầu
  /// [statusFilter] - Lọc theo trạng thái (rỗng = tất cả)
  Future<Either<Failure, List<ClaimEntity>>> getClaimList({
    required String userId,
    int limit = 20,
    int offset = 0,
    String statusFilter = '',
  });

  /// Lấy chi tiết 1 claim theo ID
  Future<Either<Failure, ClaimEntity>> getClaimDetail({
    required String userId,
    required String claimId,
  });
}
