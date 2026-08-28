import 'dart:async';
import 'package:laza_app/domain/entities/user_entity.dart';
import 'package:laza_app/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  UserEntity? _currentUser;
  final _authStateController = StreamController<UserEntity?>.broadcast();

  @override
  UserEntity? get currentUser => _currentUser;

  @override
  Stream<UserEntity?> get authStateChanges => _authStateController.stream;

  @override
  Future<UserEntity?> login(String email, String password) async {
    // Mock login logic
    await Future.delayed(const Duration(milliseconds: 500));
    if (email == 'admin@gmail.com' && password == 'password') {
      _currentUser = UserEntity(
        id: '1',
        name: 'Mrh Raju',
        email: email,
        orderCount: 3,
      );
      _authStateController.add(_currentUser);
      return _currentUser;
    }
    return null;
  }

  @override
  Future<UserEntity?> register(String name, String email, String password) async {
    // Mock register logic
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = UserEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      email: email,
      orderCount: 0,
    );
    _authStateController.add(_currentUser);
    return _currentUser;
  }

  @override
  Future<UserEntity?> signInWithSocial(String provider) async {
    // Mock social login logic
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = UserEntity(
      id: 'social_${DateTime.now().millisecondsSinceEpoch}',
      name: '$provider User',
      email: '${provider.toLowerCase()}@example.com',
      orderCount: 0,
    );
    _authStateController.add(_currentUser);
    return _currentUser;
  }

  @override
  Future<void> logout() async {
    _currentUser = null;
    _authStateController.add(null);
  }
}
