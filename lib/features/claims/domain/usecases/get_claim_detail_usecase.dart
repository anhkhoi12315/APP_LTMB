/// ===================================================================
/// Get Claim Detail UseCase
/// ===================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/claim_entity.dart';
import '../repositories/claim_repository.dart';

class GetClaimDetailUseCase {
  final ClaimRepository _repository;

  GetClaimDetailUseCase(this._repository);

  Future<Either<Failure, ClaimEntity>> call({
    required String userId,
    required String claimId,
  }) {
    return _repository.getClaimDetail(userId: userId, claimId: claimId);
  }
}
