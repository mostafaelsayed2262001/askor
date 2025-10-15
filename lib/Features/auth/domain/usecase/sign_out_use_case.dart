
import 'package:dartz/dartz.dart';

import 'package:askor/Features/auth/domain/repo/auth_repo.dart';
import 'package:askor/core/errors/failure.dart';

class SignOutUseCase {
  final AuthRepository repository;

  SignOutUseCase(this.repository);

  Future<Either<Failure, void>> call() {
    return repository.signOut();
  }
}
