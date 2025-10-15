import 'package:askor/Features/auth/domain/entity/auth_entity.dart';



class UserModel extends UserEntity {
   UserModel({
    required super.id,
    required super.email,
    required super.name,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as String,
      email: map['email'] as String,
      name: map['user_metadata']?['name'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'name': name,
    };
  }
}
