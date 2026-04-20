/// ===================================================================
/// Member BLoC - Quản lý trạng thái danh sách người thụ hưởng
/// ===================================================================
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/member_entity.dart';
import '../../domain/usecases/get_members_usecase.dart';

// Events
abstract class MemberEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadMembers extends MemberEvent {
  final String userId;
  LoadMembers({required this.userId});
}

// States
abstract class MemberState extends Equatable {
  @override
  List<Object?> get props => [];
}

class MemberInitial extends MemberState {}

class MemberLoading extends MemberState {}

class MemberLoaded extends MemberState {
  final List<MemberEntity> members;
  MemberLoaded(this.members);

  @override
  List<Object?> get props => [members];
}

class MemberError extends MemberState {
  final String message;
  MemberError(this.message);

  @override
  List<Object?> get props => [message];
}

// BLoC
class MemberBloc extends Bloc<MemberEvent, MemberState> {
  final GetMembersUseCase getMembersUseCase;

  MemberBloc({required this.getMembersUseCase}) : super(MemberInitial()) {
    on<LoadMembers>(_onLoadMembers);
  }

  Future<void> _onLoadMembers(
    LoadMembers event,
    Emitter<MemberState> emit,
  ) async {
    emit(MemberLoading());
    final result = await getMembersUseCase(userId: event.userId);
    result.fold(
      (failure) => emit(MemberError(failure.message)),
      (members) => emit(MemberLoaded(members)),
    );
  }
}
