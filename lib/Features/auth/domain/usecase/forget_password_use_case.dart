// domain/usecases/forget_password_usecase_impl.dart

import 'package:dartz/dartz.dart';
import 'package:askor/Features/auth/domain/repo/auth_repo.dart';
import '../../../../core/errors/failure.dart';


class ForgetPasswordUseCase {
  final AuthRepository repository;

  ForgetPasswordUseCase(this.repository);

  Future<Either<Failure, Unit>> call(String email) async {
    return await repository.forgetPassword(email: email);
  }
}
