/// ===================================================================
/// Get Claim List UseCase
/// ===================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/claim_entity.dart';
import '../repositories/claim_repository.dart';

class GetClaimListUseCase {
  final ClaimRepository _repository;

  GetClaimListUseCase(this._repository);

  Future<Either<Failure, List<ClaimEntity>>> call({
    required String userId,
    int limit = 20,
    int offset = 0,
    String statusFilter = '',
  }) {
    return _repository.getClaimList(
      userId: userId,
      limit: limit,
      offset: offset,
      statusFilter: statusFilter,
    );
  }
}
