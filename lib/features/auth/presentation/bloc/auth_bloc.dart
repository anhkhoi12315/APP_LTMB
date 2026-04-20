/// ===================================================================
/// Auth BLoC - Quản lý trạng thái xác thực
/// Xử lý: đăng nhập, lấy userId, kiểm tra phiên
/// ===================================================================
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/get_ibmi_user_usecase.dart';

// ─── Events ─────────────────────────────────────────────────
abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

/// Sự kiện đăng nhập bằng SĐT + password
class LoginRequested extends AuthEvent {
  final String phone;
  final String password;

  LoginRequested({required this.phone, required this.password});

  @override
  List<Object?> get props => [phone, password];
}

/// Sự kiện đăng xuất
class LogoutRequested extends AuthEvent {}

/// Sự kiện kiểm tra phiên đăng nhập hiện tại
class CheckAuthStatus extends AuthEvent {}

// ─── States ─────────────────────────────────────────────────
abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

/// Trạng thái ban đầu
class AuthInitial extends AuthState {}

/// Đang xử lý đăng nhập
class AuthLoading extends AuthState {}

/// Đăng nhập thành công
class AuthAuthenticated extends AuthState {
  final String token;
  final UserEntity? user;

  AuthAuthenticated({required this.token, this.user});

  @override
  List<Object?> get props => [token, user];
}

/// Chưa đăng nhập
class AuthUnauthenticated extends AuthState {}

/// Đăng nhập thất bại
class AuthError extends AuthState {
  final String message;

  AuthError(this.message);

  @override
  List<Object?> get props => [message];
}

// ─── BLoC ───────────────────────────────────────────────────
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final GetIbmiUserUseCase getIbmiUserUseCase;

  AuthBloc({required this.loginUseCase, required this.getIbmiUserUseCase})
    : super(AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<LogoutRequested>(_onLogoutRequested);
    on<CheckAuthStatus>(_onCheckAuthStatus);
  }

  /// Xử lý đăng nhập
  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    // Bước 1: Đăng nhập lấy token
    final loginResult = await loginUseCase(
      phone: event.phone,
      password: event.password,
    );

    await loginResult.fold(
      // Đăng nhập thất bại
      (failure) async {
        emit(AuthError(failure.message));
      },
      // Đăng nhập thành công → lấy iBMI UserId
      (token) async {
        // Bước 2: Lấy iBMI UserId từ SĐT
        final userResult = await getIbmiUserUseCase(event.phone);

        userResult.fold(
          // Không lấy được userId nhưng vẫn đăng nhập được
          (failure) {
            emit(AuthAuthenticated(token: token));
          },
          // Lấy userId thành công
          (user) {
            emit(AuthAuthenticated(token: token, user: user));
          },
        );
      },
    );
  }

  /// Xử lý đăng xuất
  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthUnauthenticated());
  }

  /// Kiểm tra trạng thái đăng nhập
  Future<void> _onCheckAuthStatus(
    CheckAuthStatus event,
    Emitter<AuthState> emit,
  ) async {
    // TODO: Kiểm tra token trong local storage
    emit(AuthUnauthenticated());
  }
}
