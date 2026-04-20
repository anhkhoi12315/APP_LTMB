/// ===================================================================
/// Get Medical Facilities UseCase
/// ===================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/medical_facility_entity.dart';
import '../repositories/medical_facility_repository.dart';

class GetMedicalFacilitiesUseCase {
  final MedicalFacilityRepository _repository;

  GetMedicalFacilitiesUseCase(this._repository);

  Future<Either<Failure, List<MedicalFacilityEntity>>> call({
    String searchText = '',
    int limit = 20,
    int offset = 0,
  }) {
    return _repository.getMedicalFacilities(
      searchText: searchText,
      limit: limit,
      offset: offset,
    );
  }
}
