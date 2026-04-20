/// ===================================================================
/// Claim Remote Datasource - Gọi API iBMI cho claim
/// ===================================================================
import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/claim_model.dart';

class ClaimRemoteDatasource {
  final ApiClient _apiClient;

  ClaimRemoteDatasource(this._apiClient);

  /// Lấy danh sách claim
  /// POST /Claim/QueryClaim/VmClaimIntiView
  Future<List<ClaimModel>> getClaimList({
    required String userId,
    int limit = 20,
    int offset = 0,
    String statusFilter = '',
  }) async {
    try {
      final response = await _apiClient.post(
        AppConstants.claimListEndpoint,
        data: {
          'UserId': userId,
          'Order': 'CreatedAt desc',
          'Limit': limit,
          'Offset': offset,
          'QueryArgs': [
            {'Name': 'StatusClaimDeclare', 'Value': statusFilter},
          ],
        },
      );

      // Response: { "Model": [ {...}, {...} ] }
      final modelList = response['Model'] ?? response['model'] ?? [];
      if (modelList is List) {
        return modelList
            .map((json) => ClaimModel.fromJson(json as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e) {
      throw ServerException(
        message: 'Lỗi lấy danh sách claim: ${e.toString()}',
      );
    }
  }

  /// Lấy chi tiết claim theo ID
  /// POST /Claim/QueryClaim/VmClaimIntiView
  Future<ClaimModel> getClaimDetail({
    required String userId,
    required String claimId,
  }) async {
    try {
      final response = await _apiClient.post(
        AppConstants.claimListEndpoint,
        data: {
          'UserId': userId,
          'QueryArgs': [
            {'Name': 'Id', 'Value': claimId},
          ],
        },
      );

      final modelList = response['Model'] ?? response['model'] ?? [];
      if (modelList is List && modelList.isNotEmpty) {
        return ClaimModel.fromJson(modelList.first as Map<String, dynamic>);
      }
      throw ServerException(message: 'Không tìm thấy claim');
    } catch (e) {
      throw ServerException(message: 'Lỗi lấy chi tiết claim: ${e.toString()}');
    }
  }
}
