/// ===================================================================
/// BMI Insurance - Bảo Minh Mobile App
/// Main entry point - Khởi tạo app, DI, và chạy MaterialApp
/// ===================================================================
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/di/injection.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/claims/presentation/bloc/claim_list_bloc.dart';
import 'features/medical_facility/presentation/bloc/medical_facility_bloc.dart';
import 'features/member/presentation/bloc/member_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Cố định thanh trạng thái màu trong suốt
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  // Khởi tạo Dependency Injection
  await configureDependencies();

  runApp(const BMIInsuranceApp());
}

/// Root widget của ứng dụng
class BMIInsuranceApp extends StatelessWidget {
  const BMIInsuranceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      // Cung cấp các BLoC toàn cục cho toàn bộ app
      providers: [
        BlocProvider(create: (_) => getIt<AuthBloc>()),
        BlocProvider(create: (_) => getIt<ClaimListBloc>()),
        BlocProvider(create: (_) => getIt<MedicalFacilityBloc>()),
        BlocProvider(create: (_) => getIt<MemberBloc>()),
      ],
      child: MaterialApp.router(
        title: 'Bảo Minh Insurance',
        debugShowCheckedModeBanner: false,

        // Theme sáng - màu chủ đạo đỏ Bảo Minh
        theme: AppTheme.lightTheme,

        // Theme tối
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,

        // Điều hướng bằng GoRouter
        routerConfig: appRouter,
      ),
    );
  }
}
