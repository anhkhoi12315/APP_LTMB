/// ===================================================================
/// Member Remote Datasource - Gọi API iBMI
/// POST /Claim/QueryDbView/BeneficiaryMember
/// ===================================================================
import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/member_model.dart';

class MemberRemoteDatasource {
  final ApiClient _apiClient;

  MemberRemoteDatasource(this._apiClient);

  Future<List<MemberModel>> getMembers({
    required String userId,
    int limit = 20,
    int offset = 0,
  }) async {
    try {
      final response = await _apiClient.post(
        AppConstants.beneficiaryMemberEndpoint,
        data: {
          'UserId': userId,
          'Limit': limit,
          'Offset': offset,
          'QueryArgs': [],
        },
      );

      final modelList = response['Model'] ?? response['model'] ?? [];
      if (modelList is List) {
        return modelList
            .map((json) => MemberModel.fromJson(json as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e) {
      throw ServerException(
        message: 'Lỗi lấy danh sách thành viên: ${e.toString()}',
      );
    }
  }
}
