import 'package:dartz/dartz.dart';
import 'package:askor/Features/auth/data/model/auth_model.dart';

import 'package:askor/Features/auth/domain/entity/auth_entity.dart';
import 'package:askor/core/errors/failure.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> signInWithEmail(String email, String password);
  Future<Either<Failure, UserEntity>> signUpWithEmail(String email, String password, {String? name});
  Future<Either<Failure, UserEntity?>> getCurrentUser();
  Future<Either<Failure, Unit>> forgetPassword({required String email});
  Future<Either<Failure, UserEntity>> verifyOtpAndResetPassword({
    required String email,
    required String otp,
    required String newPassword,
  });


  Future<Either<Failure, void>> signOut();

}