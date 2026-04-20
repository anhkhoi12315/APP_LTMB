/// ===================================================================
/// API Client - Cấu hình Dio HTTP client để gọi API iBMI
/// Tự động thêm token, log request/response, xử lý lỗi
/// ===================================================================
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../constants/app_constants.dart';
import '../error/exceptions.dart';

class ApiClient {
  late final Dio _dio;
  String? _authToken;
  String? _ibmiUserId;

  ApiClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.ibmiBaseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Thêm logger để debug (chỉ chạy ở môi trường dev)
    _dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
      ),
    );

    // Interceptor xử lý token tự động
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Tự động gắn Bearer token nếu có
          if (_authToken != null) {
            options.headers['Authorization'] = 'Bearer $_authToken';
          }
          handler.next(options);
        },
        onError: (error, handler) {
          // Xử lý lỗi chung
          if (error.response?.statusCode == 401) {
            // Token hết hạn → cần đăng nhập lại
            handler.reject(error);
          } else {
            handler.next(error);
          }
        },
      ),
    );
  }

  /// Cập nhật token sau khi đăng nhập
  void setAuthToken(String token) {
    _authToken = token;
  }

  /// Cập nhật iBMI UserId sau khi lấy được
  void setIbmiUserId(String userId) {
    _ibmiUserId = userId;
  }

  String? get ibmiUserId => _ibmiUserId;

  /// Xóa token khi đăng xuất
  void clearAuth() {
    _authToken = null;
    _ibmiUserId = null;
  }

  /// POST request - Hầu hết API iBMI dùng POST
  Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? data,
  }) async {
    try {
      final response = await _dio.post(path, data: data);
      return _handleResponse(response);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// GET request
  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParams);
      return _handleResponse(response);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// Xử lý response thành công
  Map<String, dynamic> _handleResponse(Response response) {
    if (response.statusCode == 200 || response.statusCode == 201) {
      if (response.data is Map<String, dynamic>) {
        return response.data;
      }
      return {'data': response.data};
    }
    throw ServerException(
      message: 'Server trả về lỗi: ${response.statusCode}',
      statusCode: response.statusCode,
    );
  }

  /// Chuyển đổi DioException thành Exception của app
  Exception _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException(message: 'Kết nối timeout. Vui lòng thử lại.');
      case DioExceptionType.connectionError:
        return NetworkException(message: 'Không thể kết nối tới server.');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final data = error.response?.data;
        String message = 'Lỗi server';
        if (data is Map && data.containsKey('message')) {
          message = data['message'];
        } else if (data is Map && data.containsKey('Message')) {
          message = data['Message'];
        }
        if (statusCode == 401) {
          return AuthException(
            message: 'Phiên đăng nhập hết hạn.',
            statusCode: 401,
          );
        }
        return ServerException(message: message, statusCode: statusCode);
      default:
        return ServerException(message: 'Đã xảy ra lỗi: ${error.message}');
    }
  }
}
