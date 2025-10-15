import 'package:dartz/dartz.dart';
import 'package:askor/Features/auth/data/datasource/auth_remote_data_source.dart';
import 'package:askor/Features/auth/domain/entity/auth_entity.dart';
import 'package:askor/Features/auth/domain/repo/auth_repo.dart';
import 'package:askor/core/errors/failure.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, UserEntity>> signInWithEmail(
    String email,
    String password,
  ) async {
    try {
      final user = await remoteDataSource.signInWithEmail(email, password);
      return Right(user);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> forgetPassword({required String email}) async {
    try {
      await remoteDataSource.sendResetPasswordEmail(email);
      return right(unit);
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }
  @override
  Future<Either<Failure, UserEntity>> verifyOtpAndResetPassword({
    required String email,
    required String otp,
    required String newPassword,
  }) async {
    try {
      final user=await remoteDataSource.verifyOtpAndResetPassword(
        email: email,
        otp: otp,
        newPassword: newPassword,
      );
      return right(user);
    } catch (e) {
      return left(ServerFailure( e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signUpWithEmail(
    String email,
    String password, {
    String? name,
  }) async {
    try {
      final user = await remoteDataSource.signUpWithEmail(
        email,
        password,
        name: name,
      );
      return Right(user);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity?>> getCurrentUser() async {
    try {
      final user = await remoteDataSource.getCurrentUser();
      return Right(user);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await remoteDataSource.signOut();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }


}
