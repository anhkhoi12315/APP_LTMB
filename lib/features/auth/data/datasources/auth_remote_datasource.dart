/// ===================================================================
/// Auth Remote Datasource - Gọi API iBMI cho xác thực
/// Xử lý login và lấy thông tin user
/// ===================================================================
import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/user_model.dart';

class AuthRemoteDatasource {
  final ApiClient _apiClient;

  AuthRemoteDatasource(this._apiClient);

  /// Đăng nhập bằng SĐT + password
  /// POST /account/login
  /// Body: { "UserName": "...", "Password": "..." }
  Future<String> login({
    required String phone,
    required String password,
  }) async {
    try {
      final response = await _apiClient.post(
        AppConstants.loginEndpoint,
        data: {'UserName': phone, 'Password': password},
      );

      // Trích xuất token từ response
      final token = response['Token'] ?? response['token'] ?? '';
      if (token.isEmpty) {
        throw AuthException(
          message: 'Đăng nhập thất bại. Không nhận được token.',
        );
      }
      return token;
    } on AuthException {
      rethrow;
    } catch (e) {
      throw ServerException(message: 'Đăng nhập thất bại: ${e.toString()}');
    }
  }

  /// Lấy thông tin iBMI User từ SĐT
  /// POST /DataCommon/QueryDbView/User
  /// Body: { "QueryArgs": [{ "Name": "Code", "Value": "0372234412" }] }
  Future<UserModel> getIbmiUser(String phone) async {
    try {
      final response = await _apiClient.post(
        AppConstants.getUserEndpoint,
        data: {
          'QueryArgs': [
            {'Name': 'Code', 'Value': phone},
          ],
        },
      );

      // Response dạng: { "Model": [ { "Id": "...", "Code": "..." } ] }
      final modelList = response['Model'] ?? response['model'] ?? [];
      if (modelList is List && modelList.isNotEmpty) {
        return UserModel.fromJson(modelList.first);
      }

      throw ServerException(message: 'Không tìm thấy user với SĐT: $phone');
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(message: 'Lỗi lấy thông tin user: ${e.toString()}');
    }
  }
}
