/// ===================================================================
/// Member Repository Interface
/// ===================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/member_entity.dart';

abstract class MemberRepository {
  /// Lấy danh sách người thụ hưởng (BeneficiaryMember)
  Future<Either<Failure, List<MemberEntity>>> getMembers({
    required String userId,
    int limit = 20,
    int offset = 0,
  });
}
