/// ===================================================================
/// Auth Repository Implementation - Triển khai AuthRepository interface
/// Kết hợp remote datasource (API) và local datasource (SharedPrefs)
/// Chuyển đổi Exception → Failure (Either pattern)
/// ===================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource remoteDatasource;
  final AuthLocalDatasource localDatasource;
  final ApiClient apiClient;

  AuthRepositoryImpl({
    required this.remoteDatasource,
    required this.localDatasource,
    required this.apiClient,
  });

  @override
  Future<Either<Failure, String>> login({
    required String phone,
    required String password,
  }) async {
    try {
      // 1. Gọi API login
      final token = await remoteDatasource.login(
        phone: phone,
        password: password,
      );

      // 2. Lưu token vào local storage
      await localDatasource.saveToken(token);
      await localDatasource.savePhone(phone);

      // 3. Set token cho ApiClient (tự động gắn vào header)
      apiClient.setAuthToken(token);

      return Right(token);
    } on AuthException catch (e) {
      return Left(AuthFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getIbmiUser(String phone) async {
    try {
      // Gọi API lấy iBMI User từ SĐT
      final userModel = await remoteDatasource.getIbmiUser(phone);

      // Lưu iBMI UserId vào local storage
      await localDatasource.saveIbmiUserId(userModel.id);

      // Set userId cho ApiClient
      apiClient.setIbmiUserId(userModel.id);

      return Right(userModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    return localDatasource.isLoggedIn();
  }

  @override
  Future<void> logout() async {
    apiClient.clearAuth();
    await localDatasource.clearAll();
  }

  @override
  Future<String?> getSavedIbmiUserId() async {
    return localDatasource.getIbmiUserId();
  }
}
