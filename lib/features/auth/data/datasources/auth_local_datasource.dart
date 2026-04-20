/// ===================================================================
/// Auth Local Datasource - Lưu/đọc token và user info từ local storage
/// ===================================================================
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/app_constants.dart';

class AuthLocalDatasource {
  final SharedPreferences _prefs;

  AuthLocalDatasource(this._prefs);

  /// Lưu token xác thực
  Future<void> saveToken(String token) async {
    await _prefs.setString(AppConstants.tokenKey, token);
  }

  /// Lấy token đã lưu
  String? getToken() {
    return _prefs.getString(AppConstants.tokenKey);
  }

  /// Lưu iBMI UserId
  Future<void> saveIbmiUserId(String userId) async {
    await _prefs.setString(AppConstants.ibmiUserIdKey, userId);
  }

  /// Lấy iBMI UserId đã lưu
  String? getIbmiUserId() {
    return _prefs.getString(AppConstants.ibmiUserIdKey);
  }

  /// Lưu SĐT
  Future<void> savePhone(String phone) async {
    await _prefs.setString(AppConstants.phoneKey, phone);
  }

  /// Lấy SĐT đã lưu
  String? getPhone() {
    return _prefs.getString(AppConstants.phoneKey);
  }

  /// Kiểm tra đã đăng nhập chưa
  bool isLoggedIn() {
    final token = getToken();
    return token != null && token.isNotEmpty;
  }

  /// Xóa tất cả thông tin xác thực
  Future<void> clearAll() async {
    await _prefs.remove(AppConstants.tokenKey);
    await _prefs.remove(AppConstants.ibmiUserIdKey);
    await _prefs.remove(AppConstants.phoneKey);
  }
}
