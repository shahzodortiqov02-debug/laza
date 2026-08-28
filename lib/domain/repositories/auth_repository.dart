import 'package:laza_app/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity?> login(String email, String password);
  Future<UserEntity?> register(String name, String email, String password);
  Future<UserEntity?> signInWithSocial(String provider); // Unified social sign in
  Future<void> logout();
  UserEntity? get currentUser;
  Stream<UserEntity?> get authStateChanges;
}
