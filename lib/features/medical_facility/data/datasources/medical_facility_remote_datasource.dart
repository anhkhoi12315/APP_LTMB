/// ===================================================================
/// Medical Facility Remote Datasource - Gọi API iBMI
/// POST /Claim/QueryDbView/MedicalFacility
/// ===================================================================
import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/medical_facility_model.dart';

class MedicalFacilityRemoteDatasource {
  final ApiClient _apiClient;

  MedicalFacilityRemoteDatasource(this._apiClient);

  /// Lấy danh sách cơ sở y tế từ iBMI
  Future<List<MedicalFacilityModel>> getMedicalFacilities({
    String searchText = '',
    int limit = 20,
    int offset = 0,
  }) async {
    try {
      final queryArgs = <Map<String, dynamic>>[];

      // Thêm filter tìm kiếm nếu có
      if (searchText.isNotEmpty) {
        queryArgs.add({'Name': 'NameUnsign', 'Value': searchText});
      }

      final response = await _apiClient.post(
        AppConstants.medicalFacilityEndpoint,
        data: {'Limit': limit, 'Offset': offset, 'QueryArgs': queryArgs},
      );

      final modelList = response['Model'] ?? response['model'] ?? [];
      if (modelList is List) {
        return modelList
            .map(
              (json) =>
                  MedicalFacilityModel.fromJson(json as Map<String, dynamic>),
            )
            .toList();
      }
      return [];
    } catch (e) {
      throw ServerException(message: 'Lỗi lấy danh sách CSYT: ${e.toString()}');
    }
  }
}
