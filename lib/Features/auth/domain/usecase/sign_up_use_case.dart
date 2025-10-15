import 'package:dartz/dartz.dart';
import 'package:askor/Features/auth/domain/entity/auth_entity.dart';
import 'package:askor/Features/auth/domain/repo/auth_repo.dart';
import 'package:askor/core/errors/failure.dart';


class SignUpUseCase {
  final AuthRepository repository;

  SignUpUseCase(this.repository);

  Future<Either<Failure, UserEntity>> call({
    required String email,
    required String password,
    String? name,
  }) {
    return repository.signUpWithEmail(email, password, name: name);
  }
}
