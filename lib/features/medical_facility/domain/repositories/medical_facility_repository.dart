/// ===================================================================
/// Medical Facility Repository Interface
/// ===================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/medical_facility_entity.dart';

abstract class MedicalFacilityRepository {
  /// Lấy danh sách cơ sở y tế
  /// [searchText] - Tìm kiếm theo tên (không dấu)
  Future<Either<Failure, List<MedicalFacilityEntity>>> getMedicalFacilities({
    String searchText = '',
    int limit = 20,
    int offset = 0,
  });
}
