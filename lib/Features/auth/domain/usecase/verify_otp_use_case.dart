import 'package:dartz/dartz.dart';
import 'package:askor/Features/auth/data/model/auth_model.dart';
import 'package:askor/Features/auth/domain/entity/auth_entity.dart';
import 'package:askor/Features/auth/domain/repo/auth_repo.dart';
import 'package:askor/core/errors/failure.dart';


class VerifyOtpAndResetPasswordUseCase {
  final AuthRepository repository;

  VerifyOtpAndResetPasswordUseCase(this.repository);

  Future<Either<Failure, UserEntity>> call({
    required String email,
    required String otp,
    required String newPassword,
  }) {
    return repository.verifyOtpAndResetPassword(
      email: email,
      otp: otp,
      newPassword: newPassword,
    );
  }
}
