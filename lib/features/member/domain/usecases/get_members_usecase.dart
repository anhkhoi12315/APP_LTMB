/// ===================================================================
/// Get Members UseCase
/// ===================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/member_entity.dart';
import '../repositories/member_repository.dart';

class GetMembersUseCase {
  final MemberRepository _repository;

  GetMembersUseCase(this._repository);

  Future<Either<Failure, List<MemberEntity>>> call({
    required String userId,
    int limit = 20,
    int offset = 0,
  }) {
    return _repository.getMembers(userId: userId, limit: limit, offset: offset);
  }
}
