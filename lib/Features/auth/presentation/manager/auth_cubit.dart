import 'package:askor/Features/auth/domain/entity/auth_entity.dart';
import 'package:askor/Features/auth/domain/repo/auth_repo.dart';
import 'package:askor/Features/auth/domain/usecase/forget_password_use_case.dart';
import 'package:askor/Features/auth/domain/usecase/get_current_user_use_case.dart';
import 'package:askor/Features/auth/domain/usecase/sign_in_use_case.dart';
import 'package:askor/Features/auth/domain/usecase/sign_out_use_case.dart';
import 'package:askor/Features/auth/domain/usecase/sign_up_use_case.dart';
import 'package:askor/Features/auth/domain/usecase/verify_otp_use_case.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  SignUpUseCase signUpUseCase;
  SignInUseCase signInUseCase;
  SignOutUseCase signOutUseCase;
  GetCurrentUserUseCase getCurrentUserUseCase;
  ForgetPasswordUseCase forgetPasswordUseCase;
  VerifyOtpAndResetPasswordUseCase verifyOtpAndResetPasswordUseCase;
   TextEditingController emailverify = TextEditingController() ;

  bool isSecure = true;

  AuthCubit({
    required this.signUpUseCase,
    required this.signInUseCase,
    required this.signOutUseCase,
    required this.getCurrentUserUseCase,
    required this.forgetPasswordUseCase,
    required this.verifyOtpAndResetPasswordUseCase,
  }) : super(AuthInitial());

  secureIcon() {
    isSecure = !isSecure;
    emit(AuthIsSecure(isSecure.toString()));
  }

  Future<void> signUp({
    required String email,
    required String password,
    String? name,
  }) async {
    emit(AuthLoading());

    await signUpUseCase(email: email, password: password, name: name).then(

      (value) => value.fold(
        (failure) => emit(AuthFailure(failure.message)),
        (user) => emit(AuthSuccess(user)),
      ),
    );
  }

  Future<void> signIn({required String email, required String password}) async {
    emit(AuthLoading());
    await signInUseCase(email: email, password: password).then(
      (value) => value.fold(
        (failure) => emit(AuthFailure(failure.message)),
        (user) => emit(AuthSuccess(user)),
      ),
    );
  }

  Future<void> getCurrentUser() async {
    emit(AuthLoading());
    await getCurrentUserUseCase().then(
      (value) =>
          value.fold((failure) => emit(AuthFailure(failure.message)), (user) {
            if (user == null) {
              emit(AuthInitial());
            } else {
              emit(AuthSuccess(user));
            }
          }),
    );
  }

  Future<void> forgetPassword({String? email}) async {
    emit(AuthLoading());


    await forgetPasswordUseCase(emailverify.text).then(
      (value) => value.fold(
        (failure) => emit(AuthFailure(failure.message)),
        (_) => emit(AuthPasswordResetEmailSent()),
      ),
    );
  }

  Future<void> verifyOtpAndResetPassword({
    required String otp,
    required String newPassword,
  }) async {

    emit(AuthLoading());

    await verifyOtpAndResetPasswordUseCase(
      email: emailverify.text.trim(),
      otp: otp,
      newPassword: newPassword,
    ).then(
      (value) => value.fold(
        (failure) => emit(AuthFailure(failure.message)),
        (user) => emit(AuthPasswordReseted(user)),
      ),
    );
  }

  Future<void> signOut() async {
    emit(AuthLoading());
    final result = await signOutUseCase();
    result.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (_) => emit(AuthInitial()),
    );
  }
}
