/// ===================================================================
/// Auth Repository Interface - Contract cho data layer
/// Domain layer chỉ biết interface, không biết implementation
/// ===================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  /// Đăng nhập bằng SĐT + mật khẩu
  /// Trả về token string nếu thành công
  Future<Either<Failure, String>> login({
    required String phone,
    required String password,
  });

  /// Lấy thông tin iBMI User từ SĐT (mã code)
  /// Trả về UserEntity chứa userId (GUID)
  Future<Either<Failure, UserEntity>> getIbmiUser(String phone);

  /// Kiểm tra đã đăng nhập chưa (có token trong local storage)
  Future<bool> isLoggedIn();

  /// Đăng xuất - xóa token và thông tin local
  Future<void> logout();

  /// Lấy iBMI UserId đã lưu
  Future<String?> getSavedIbmiUserId();
}
