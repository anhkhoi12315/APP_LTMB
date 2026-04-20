/// ===================================================================
/// Failure classes - Định nghĩa các loại lỗi trong ứng dụng
/// Sử dụng pattern Either<Failure, Success> từ dartz
/// ===================================================================
import 'package:equatable/equatable.dart';

/// Base class cho tất cả các loại lỗi
abstract class Failure extends Equatable {
  final String message;
  final int? statusCode;

  const Failure({required this.message, this.statusCode});

  @override
  List<Object?> get props => [message, statusCode];
}

/// Lỗi từ server (API trả về lỗi)
class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.statusCode});
}

/// Lỗi mạng (không có internet, timeout, v.v.)
class NetworkFailure extends Failure {
  const NetworkFailure({
    super.message = 'Không có kết nối mạng. Vui lòng kiểm tra lại.',
  });
}

/// Lỗi cache/local storage
class CacheFailure extends Failure {
  const CacheFailure({super.message = 'Lỗi đọc dữ liệu từ bộ nhớ cục bộ.'});
}

/// Lỗi xác thực (token hết hạn, sai mật khẩu, v.v.)
class AuthFailure extends Failure {
  const AuthFailure({required super.message, super.statusCode});
}

/// Lỗi không xác định
class UnknownFailure extends Failure {
  const UnknownFailure({super.message = 'Đã xảy ra lỗi không xác định.'});
}
