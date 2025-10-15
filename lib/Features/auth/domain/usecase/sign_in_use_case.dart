import 'package:dartz/dartz.dart';
import 'package:askor/Features/auth/domain/entity/auth_entity.dart';
import 'package:askor/Features/auth/domain/repo/auth_repo.dart';
import 'package:askor/core/errors/failure.dart';


class SignInUseCase {
  final AuthRepository repository;

  SignInUseCase(this.repository);

  Future<Either<Failure, UserEntity>> call({
    required String email,
    required String password,
  }) {
    return repository.signInWithEmail(email, password);
  }
}
