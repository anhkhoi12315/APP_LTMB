/// ===================================================================
/// Member Repository Implementation
/// ===================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/member_entity.dart';
import '../../domain/repositories/member_repository.dart';
import '../datasources/member_remote_datasource.dart';

class MemberRepositoryImpl implements MemberRepository {
  final MemberRemoteDatasource remoteDatasource;

  MemberRepositoryImpl({required this.remoteDatasource});

  @override
  Future<Either<Failure, List<MemberEntity>>> getMembers({
    required String userId,
    int limit = 20,
    int offset = 0,
  }) async {
    try {
      final models = await remoteDatasource.getMembers(
        userId: userId,
        limit: limit,
        offset: offset,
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
}
