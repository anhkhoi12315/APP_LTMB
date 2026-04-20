/// ===================================================================
/// Medical Facility Repository Implementation
/// ===================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/medical_facility_entity.dart';
import '../../domain/repositories/medical_facility_repository.dart';
import '../datasources/medical_facility_remote_datasource.dart';

class MedicalFacilityRepositoryImpl implements MedicalFacilityRepository {
  final MedicalFacilityRemoteDatasource remoteDatasource;

  MedicalFacilityRepositoryImpl({required this.remoteDatasource});

  @override
  Future<Either<Failure, List<MedicalFacilityEntity>>> getMedicalFacilities({
    String searchText = '',
    int limit = 20,
    int offset = 0,
  }) async {
    try {
      final models = await remoteDatasource.getMedicalFacilities(
        searchText: searchText,
        limit: limit,
        offset: offset,
      );
      return Right(models.map((m) => m.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException {
      return Left(const NetworkFailure());
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }
}
