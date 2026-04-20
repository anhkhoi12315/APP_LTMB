/// ===================================================================
/// Dependency Injection - Đăng ký tất cả services, repositories, BLoC
/// Sử dụng GetIt service locator
/// ===================================================================
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../network/api_client.dart';

// Data Sources
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/claims/data/datasources/claim_remote_datasource.dart';
import '../../features/medical_facility/data/datasources/medical_facility_remote_datasource.dart';
import '../../features/member/data/datasources/member_remote_datasource.dart';

// Repositories
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/claims/data/repositories/claim_repository_impl.dart';
import '../../features/claims/domain/repositories/claim_repository.dart';
import '../../features/medical_facility/data/repositories/medical_facility_repository_impl.dart';
import '../../features/medical_facility/domain/repositories/medical_facility_repository.dart';
import '../../features/member/data/repositories/member_repository_impl.dart';
import '../../features/member/domain/repositories/member_repository.dart';

// Use Cases
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/get_ibmi_user_usecase.dart';
import '../../features/claims/domain/usecases/get_claim_list_usecase.dart';
import '../../features/claims/domain/usecases/get_claim_detail_usecase.dart';
import '../../features/medical_facility/domain/usecases/get_medical_facilities_usecase.dart';
import '../../features/member/domain/usecases/get_members_usecase.dart';

// BLoCs
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/claims/presentation/bloc/claim_list_bloc.dart';
import '../../features/medical_facility/presentation/bloc/medical_facility_bloc.dart';
import '../../features/member/presentation/bloc/member_bloc.dart';

final getIt = GetIt.instance;

/// Khởi tạo tất cả dependencies
Future<void> configureDependencies() async {
  // ─── External ─────────────────────────────────────────────
  final prefs = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(prefs);

  // ─── Core ─────────────────────────────────────────────────
  getIt.registerLazySingleton<ApiClient>(() => ApiClient());

  // ─── Data Sources ─────────────────────────────────────────
  getIt.registerLazySingleton<AuthRemoteDatasource>(
    () => AuthRemoteDatasource(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<AuthLocalDatasource>(
    () => AuthLocalDatasource(getIt<SharedPreferences>()),
  );
  getIt.registerLazySingleton<ClaimRemoteDatasource>(
    () => ClaimRemoteDatasource(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<MedicalFacilityRemoteDatasource>(
    () => MedicalFacilityRemoteDatasource(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<MemberRemoteDatasource>(
    () => MemberRemoteDatasource(getIt<ApiClient>()),
  );

  // ─── Repositories ─────────────────────────────────────────
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDatasource: getIt<AuthRemoteDatasource>(),
      localDatasource: getIt<AuthLocalDatasource>(),
      apiClient: getIt<ApiClient>(),
    ),
  );
  getIt.registerLazySingleton<ClaimRepository>(
    () => ClaimRepositoryImpl(remoteDatasource: getIt<ClaimRemoteDatasource>()),
  );
  getIt.registerLazySingleton<MedicalFacilityRepository>(
    () => MedicalFacilityRepositoryImpl(
      remoteDatasource: getIt<MedicalFacilityRemoteDatasource>(),
    ),
  );
  getIt.registerLazySingleton<MemberRepository>(
    () =>
        MemberRepositoryImpl(remoteDatasource: getIt<MemberRemoteDatasource>()),
  );

  // ─── Use Cases ────────────────────────────────────────────
  getIt.registerLazySingleton(() => LoginUseCase(getIt<AuthRepository>()));
  getIt.registerLazySingleton(
    () => GetIbmiUserUseCase(getIt<AuthRepository>()),
  );
  getIt.registerLazySingleton(
    () => GetClaimListUseCase(getIt<ClaimRepository>()),
  );
  getIt.registerLazySingleton(
    () => GetClaimDetailUseCase(getIt<ClaimRepository>()),
  );
  getIt.registerLazySingleton(
    () => GetMedicalFacilitiesUseCase(getIt<MedicalFacilityRepository>()),
  );
  getIt.registerLazySingleton(
    () => GetMembersUseCase(getIt<MemberRepository>()),
  );

  // ─── BLoCs ────────────────────────────────────────────────
  getIt.registerFactory(
    () => AuthBloc(
      loginUseCase: getIt<LoginUseCase>(),
      getIbmiUserUseCase: getIt<GetIbmiUserUseCase>(),
    ),
  );
  getIt.registerFactory(
    () => ClaimListBloc(
      getClaimListUseCase: getIt<GetClaimListUseCase>(),
      getClaimDetailUseCase: getIt<GetClaimDetailUseCase>(),
    ),
  );
  getIt.registerFactory(
    () => MedicalFacilityBloc(
      getMedicalFacilitiesUseCase: getIt<GetMedicalFacilitiesUseCase>(),
    ),
  );
  getIt.registerFactory(
    () => MemberBloc(getMembersUseCase: getIt<GetMembersUseCase>()),
  );
}
