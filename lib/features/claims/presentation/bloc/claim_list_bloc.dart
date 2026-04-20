/// ===================================================================
/// Claim List BLoC - Quản lý trạng thái danh sách & chi tiết claim
/// ===================================================================
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/claim_entity.dart';
import '../../domain/usecases/get_claim_list_usecase.dart';
import '../../domain/usecases/get_claim_detail_usecase.dart';

// ─── Events ─────────────────────────────────────────────────
abstract class ClaimListEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

/// Tải danh sách claim
class LoadClaimList extends ClaimListEvent {
  final String userId;
  final String statusFilter;
  final int limit;
  final int offset;

  LoadClaimList({
    required this.userId,
    this.statusFilter = '',
    this.limit = 20,
    this.offset = 0,
  });

  @override
  List<Object?> get props => [userId, statusFilter, limit, offset];
}

/// Tải thêm claim (phân trang)
class LoadMoreClaims extends ClaimListEvent {
  final String userId;
  final String statusFilter;

  LoadMoreClaims({required this.userId, this.statusFilter = ''});
}

/// Tải chi tiết claim
class LoadClaimDetail extends ClaimListEvent {
  final String userId;
  final String claimId;

  LoadClaimDetail({required this.userId, required this.claimId});

  @override
  List<Object?> get props => [userId, claimId];
}

// ─── States ─────────────────────────────────────────────────
abstract class ClaimListState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ClaimListInitial extends ClaimListState {}

class ClaimListLoading extends ClaimListState {}

/// Đã tải xong danh sách
class ClaimListLoaded extends ClaimListState {
  final List<ClaimEntity> claims;
  final bool hasMore;
  final int currentOffset;

  ClaimListLoaded({
    required this.claims,
    this.hasMore = true,
    this.currentOffset = 0,
  });

  @override
  List<Object?> get props => [claims, hasMore, currentOffset];
}

class ClaimListError extends ClaimListState {
  final String message;
  ClaimListError(this.message);

  @override
  List<Object?> get props => [message];
}

/// Đang tải chi tiết
class ClaimDetailLoading extends ClaimListState {}

/// Đã tải chi tiết
class ClaimDetailLoaded extends ClaimListState {
  final ClaimEntity claim;
  ClaimDetailLoaded(this.claim);

  @override
  List<Object?> get props => [claim];
}

class ClaimDetailError extends ClaimListState {
  final String message;
  ClaimDetailError(this.message);

  @override
  List<Object?> get props => [message];
}

// ─── BLoC ───────────────────────────────────────────────────
class ClaimListBloc extends Bloc<ClaimListEvent, ClaimListState> {
  final GetClaimListUseCase getClaimListUseCase;
  final GetClaimDetailUseCase getClaimDetailUseCase;

  // Lưu danh sách hiện tại cho phân trang
  List<ClaimEntity> _currentClaims = [];
  int _currentOffset = 0;
  static const int _pageSize = 20;

  ClaimListBloc({
    required this.getClaimListUseCase,
    required this.getClaimDetailUseCase,
  }) : super(ClaimListInitial()) {
    on<LoadClaimList>(_onLoadClaimList);
    on<LoadMoreClaims>(_onLoadMoreClaims);
    on<LoadClaimDetail>(_onLoadClaimDetail);
  }

  /// Tải danh sách claim (trang đầu)
  Future<void> _onLoadClaimList(
    LoadClaimList event,
    Emitter<ClaimListState> emit,
  ) async {
    emit(ClaimListLoading());
    _currentClaims = [];
    _currentOffset = 0;

    final result = await getClaimListUseCase(
      userId: event.userId,
      limit: _pageSize,
      offset: 0,
      statusFilter: event.statusFilter,
    );

    result.fold((failure) => emit(ClaimListError(failure.message)), (claims) {
      _currentClaims = claims;
      _currentOffset = claims.length;
      emit(
        ClaimListLoaded(
          claims: claims,
          hasMore: claims.length >= _pageSize,
          currentOffset: _currentOffset,
        ),
      );
    });
  }

  /// Tải thêm claim (infinite scroll)
  Future<void> _onLoadMoreClaims(
    LoadMoreClaims event,
    Emitter<ClaimListState> emit,
  ) async {
    final result = await getClaimListUseCase(
      userId: event.userId,
      limit: _pageSize,
      offset: _currentOffset,
      statusFilter: event.statusFilter,
    );

    result.fold((failure) => emit(ClaimListError(failure.message)), (
      newClaims,
    ) {
      _currentClaims = [..._currentClaims, ...newClaims];
      _currentOffset += newClaims.length;
      emit(
        ClaimListLoaded(
          claims: _currentClaims,
          hasMore: newClaims.length >= _pageSize,
          currentOffset: _currentOffset,
        ),
      );
    });
  }

  /// Tải chi tiết 1 claim
  Future<void> _onLoadClaimDetail(
    LoadClaimDetail event,
    Emitter<ClaimListState> emit,
  ) async {
    emit(ClaimDetailLoading());

    final result = await getClaimDetailUseCase(
      userId: event.userId,
      claimId: event.claimId,
    );

    result.fold(
      (failure) => emit(ClaimDetailError(failure.message)),
      (claim) => emit(ClaimDetailLoaded(claim)),
    );
  }
}
