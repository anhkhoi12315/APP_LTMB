/// ===================================================================
/// Get iBMI User UseCase - Lấy userId từ iBMI bằng SĐT
/// Sau khi login thành công, cần lấy userId để gọi các API khác
/// ===================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class GetIbmiUserUseCase {
  final AuthRepository _repository;

  GetIbmiUserUseCase(this._repository);

  /// Lấy thông tin iBMI User từ số điện thoại
  Future<Either<Failure, UserEntity>> call(String phone) {
    return _repository.getIbmiUser(phone);
  }
}
