/// ===================================================================
/// Claim Repository Implementation
/// Chuyển đổi Exception → Failure
/// ===================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/claim_entity.dart';
import '../../domain/repositories/claim_repository.dart';
import '../datasources/claim_remote_datasource.dart';

class ClaimRepositoryImpl implements ClaimRepository {
  final ClaimRemoteDatasource remoteDatasource;

  ClaimRepositoryImpl({required this.remoteDatasource});

  @override
  Future<Either<Failure, List<ClaimEntity>>> getClaimList({
    required String userId,
    int limit = 20,
    int offset = 0,
    String statusFilter = '',
  }) async {
    try {
      final models = await remoteDatasource.getClaimList(
        userId: userId,
        limit: limit,
        offset: offset,
        statusFilter: statusFilter,
      );
      return Right(models.map((m) => m.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException {
      return Left(const NetworkFailure());
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ClaimEntity>> getClaimDetail({
    required String userId,
    required String claimId,
  }) async {
    try {
      final model = await remoteDatasource.getClaimDetail(
        userId: userId,
        claimId: claimId,
      );
      return Right(model.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException {
      return Left(const NetworkFailure());
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }
}
