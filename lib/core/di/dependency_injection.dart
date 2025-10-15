import 'package:askor/Features/auth/data/datasource/auth_remote_data_source.dart';
import 'package:askor/Features/auth/data/repo/auth_repo_imp.dart';
import 'package:askor/Features/auth/domain/repo/auth_repo.dart';
import 'package:askor/Features/auth/domain/usecase/forget_password_use_case.dart';
import 'package:askor/Features/auth/domain/usecase/get_current_user_use_case.dart';
import 'package:askor/Features/auth/domain/usecase/sign_in_use_case.dart';
import 'package:askor/Features/auth/domain/usecase/sign_out_use_case.dart';
import 'package:askor/Features/auth/domain/usecase/sign_up_use_case.dart';
import 'package:askor/Features/auth/domain/usecase/verify_otp_use_case.dart';
import 'package:askor/Features/auth/presentation/manager/auth_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


final sl = GetIt.instance;

void setupLocator() {
// ✅ External
  final supabase = Supabase.instance.client;
  sl.registerLazySingleton<SupabaseClient>(() => supabase);

  // ✅ Data Layer
  sl.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImpl(client: sl()),
  );

  sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(sl()),
  );

  // ✅ Domain Layer - Use Cases
  sl.registerLazySingleton(() => SignUpUseCase(sl()));
  sl.registerLazySingleton(() => SignInUseCase(sl()));
  sl.registerLazySingleton(() => SignOutUseCase(sl()));
  sl.registerLazySingleton(() => GetCurrentUserUseCase(sl()));
  sl.registerLazySingleton(() => ForgetPasswordUseCase(sl()));
  sl.registerLazySingleton(() => VerifyOtpAndResetPasswordUseCase(sl()));

  // ✅ Presentation Layer - Cubit
  sl.registerFactory(() => AuthCubit(
    signUpUseCase: sl(),
    signInUseCase: sl(),
    signOutUseCase: sl(),
    getCurrentUserUseCase: sl(),
    forgetPasswordUseCase: sl(),
    verifyOtpAndResetPasswordUseCase: sl(),
  ));
}
