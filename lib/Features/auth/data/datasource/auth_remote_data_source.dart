import 'package:dartz/dartz.dart';
import 'package:askor/Features/auth/data/model/auth_model.dart';
import 'package:askor/core/errors/failure.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entity/auth_entity.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> signInWithEmail(String email, String password);

  Future<UserModel> signUpWithEmail(
    String email,
    String password, {
    String? name,
  });



  Future<void> sendResetPasswordEmail(String email);
  Future<UserModel> verifyOtpAndResetPassword({
    required String email,
    required String otp,
    required String newPassword,
  });
  Future<void> signOut();

  Future<UserModel?> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient client;

  AuthRemoteDataSourceImpl({required this.client});

  @override
  Future<UserModel> verifyOtpAndResetPassword({
    required String email,
    required String otp,
    required String newPassword,
  }) async {
    // 1. Verify OTP (signs the user in)
   try {
     final response= await client.auth.verifyOTP(
        type: OtpType.email,
        email: email,
        token: otp,
      );
     final user = response.user;



      // 2. Update password
       await client.auth.updateUser(
        UserAttributes(email: email, password: newPassword),

      );



     if (user == null) throw Exception('verify failed: No user returned');
     return UserModel(
       id: user.id,
       email: email,
       name: user.userMetadata?['name'],
     );
   } on Exception catch (e) {
     print('No user returned $e');
     throw Exception('No user returned $e');
   }


  }

  // forget password
  @override
  Future<void> sendResetPasswordEmail(String email) async {
    try {
      await client.auth.resetPasswordForEmail(email);
    } catch (e) {
      throw Exception('Failed to send reset email: $e');
    }
  }
  // signUpWithEmail
  @override
  Future<UserModel> signUpWithEmail(
      String email,
      String password, {
        String? name,
      }) async {
    try {
      final response = await client.auth.signUp(
        email: email,
        password: password,
        data: name != null ? {'name': name} : null,
      );

      final user = response.user;
      if (user == null) throw Exception('Signup failed: No user returned');

      return UserModel(
        id: user.id,
        email: user.email!,
        name: user.userMetadata?['name'],
      );
    } catch (e) {
      throw Exception('Signup error: ${e.toString()}');
    }
  }

  //signInWithEmail
  @override
  Future<UserModel> signInWithEmail(String email, String password) async {
    final response = await client.auth.signInWithPassword(
      email: email,
      password: password,
    );

    final user = response.user;
    if (user == null) throw Exception('No user returned');

    return UserModel(
      id: user.id,
      email: user.email!,
      name: user.userMetadata?['name'] ?? '',
    );
  }
  // getCurrentUser
  @override
  Future<UserModel?> getCurrentUser() async {
    final user = client.auth.currentUser;
    if (user == null) return null;

    return UserModel(
      id: user.id,
      email: user.email!,
      name: user.userMetadata?['name'] ?? '',
    );
  }

  @override
  Future<void> signOut() async {
    await client.auth.signOut();
  }





}
