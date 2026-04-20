/// ===================================================================
/// Exceptions - Các exception dùng trong data layer
/// Được convert thành Failure ở repository
/// ===================================================================

/// Exception khi server trả về lỗi
class ServerException implements Exception {
  final String message;
  final int? statusCode;

  ServerException({required this.message, this.statusCode});

  @override
  String toString() => 'ServerException: $message (status: $statusCode)';
}

/// Exception khi không có kết nối mạng
class NetworkException implements Exception {
  final String message;

  NetworkException({this.message = 'Không có kết nối mạng'});
}

/// Exception khi đọc/ghi cache thất bại
class CacheException implements Exception {
  final String message;

  CacheException({this.message = 'Lỗi cache'});
}

/// Exception khi xác thực thất bại
class AuthException implements Exception {
  final String message;
  final int? statusCode;

  AuthException({required this.message, this.statusCode});
}
