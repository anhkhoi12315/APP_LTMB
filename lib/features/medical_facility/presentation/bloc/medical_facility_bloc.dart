/// ===================================================================
/// Medical Facility BLoC
/// ===================================================================
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/medical_facility_entity.dart';
import '../../domain/usecases/get_medical_facilities_usecase.dart';

// Events
abstract class MedicalFacilityEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadMedicalFacilities extends MedicalFacilityEvent {
  final String searchText;
  LoadMedicalFacilities({this.searchText = ''});
}

class SearchMedicalFacilities extends MedicalFacilityEvent {
  final String query;
  SearchMedicalFacilities(this.query);
}

// States
abstract class MedicalFacilityState extends Equatable {
  @override
  List<Object?> get props => [];
}

class MedicalFacilityInitial extends MedicalFacilityState {}

class MedicalFacilityLoading extends MedicalFacilityState {}

class MedicalFacilityLoaded extends MedicalFacilityState {
  final List<MedicalFacilityEntity> facilities;
  MedicalFacilityLoaded(this.facilities);

  @override
  List<Object?> get props => [facilities];
}

class MedicalFacilityError extends MedicalFacilityState {
  final String message;
  MedicalFacilityError(this.message);

  @override
  List<Object?> get props => [message];
}

// BLoC
class MedicalFacilityBloc
    extends Bloc<MedicalFacilityEvent, MedicalFacilityState> {
  final GetMedicalFacilitiesUseCase getMedicalFacilitiesUseCase;

  MedicalFacilityBloc({required this.getMedicalFacilitiesUseCase})
    : super(MedicalFacilityInitial()) {
    on<LoadMedicalFacilities>(_onLoad);
    on<SearchMedicalFacilities>(_onSearch);
  }

  Future<void> _onLoad(
    LoadMedicalFacilities event,
    Emitter<MedicalFacilityState> emit,
  ) async {
    emit(MedicalFacilityLoading());
    final result = await getMedicalFacilitiesUseCase(
      searchText: event.searchText,
    );
    result.fold(
      (failure) => emit(MedicalFacilityError(failure.message)),
      (facilities) => emit(MedicalFacilityLoaded(facilities)),
    );
  }

  Future<void> _onSearch(
    SearchMedicalFacilities event,
    Emitter<MedicalFacilityState> emit,
  ) async {
    emit(MedicalFacilityLoading());
    final result = await getMedicalFacilitiesUseCase(searchText: event.query);
    result.fold(
      (failure) => emit(MedicalFacilityError(failure.message)),
      (facilities) => emit(MedicalFacilityLoaded(facilities)),
    );
  }
}
