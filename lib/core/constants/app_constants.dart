/// ===================================================================
/// App Constants - Các hằng số cấu hình toàn cục
/// ===================================================================

class AppConstants {
  // ─── API Base URL ─────────────────────────────────────────
  /// URL gốc của hệ thống iBMI UAT (thay đổi theo môi trường)
  static const String ibmiBaseUrl = 'https://api-uat-ibmi.baominh.vn:8500';

  // ─── API Endpoints iBMI ───────────────────────────────────
  /// Đăng nhập tài khoản
  static const String loginEndpoint = '/account/login';

  /// Lấy thông tin user từ mã (SĐT)
  static const String getUserEndpoint = '/DataCommon/QueryDbView/User';

  /// Danh sách và chi tiết claim
  static const String claimListEndpoint = '/Claim/QueryClaim/VmClaimIntiView';

  /// Danh sách cơ sở y tế
  static const String medicalFacilityEndpoint =
      '/Claim/QueryDbView/MedicalFacility';

  /// Danh sách người thụ hưởng
  static const String beneficiaryMemberEndpoint =
      '/Claim/QueryDbView/BeneficiaryMember';

  /// Thông tin thành viên
  static const String memberInfoEndpoint = '/Claim/QueryDbView/VmMemberInfo';

  /// Thông tin liên hệ
  static const String contactInfoEndpoint = '/Claim/QueryDbView/VmContactInfo';

  // ─── Local Storage Keys ───────────────────────────────────
  static const String tokenKey = 'auth_token';
  static const String userIdKey = 'user_id';
  static const String phoneKey = 'phone_number';
  static const String ibmiUserIdKey = 'ibmi_user_id';

  // ─── Pagination ───────────────────────────────────────────
  static const int defaultPageSize = 20;
  static const int defaultOffset = 0;

  // ─── App Info ─────────────────────────────────────────────
  static const String appName = 'Bảo Minh Insurance';
  static const String appVersion = '1.0.0';
}
