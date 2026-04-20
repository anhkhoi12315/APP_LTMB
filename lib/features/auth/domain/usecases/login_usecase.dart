/// ===================================================================
/// Login UseCase - Xử lý logic đăng nhập
/// Nhận SĐT + password, trả về token
/// ===================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  /// Thực thi đăng nhập
  /// [phone] - Số điện thoại
  /// [password] - Mật khẩu
  Future<Either<Failure, String>> call({
    required String phone,
    required String password,
  }) {
    return _repository.login(phone: phone, password: password);
  }
}
