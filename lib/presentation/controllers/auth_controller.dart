import 'package:flutter/material.dart';
import 'package:laza_app/core/locator.dart';
import 'package:laza_app/domain/entities/user_entity.dart';

class AuthController {
  AuthController._internal();
  static final AuthController instance = AuthController._internal();

  final ValueNotifier<UserEntity?> user = ValueNotifier<UserEntity?>(null);
  final ValueNotifier<bool> loading = ValueNotifier<bool>(false);

  void init() {
    Locator.authRepository.authStateChanges.listen((u) {
      user.value = u;
    });
  }

  Future<bool> login(String email, String password) async {
    loading.value = true;
    try {
      final u = await Locator.authRepository.login(email, password);
      return u != null;
    } finally {
      loading.value = false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    loading.value = true;
    try {
      final u = await Locator.authRepository.register(name, email, password);
      return u != null;
    } finally {
      loading.value = false;
    }
  }

  Future<bool> loginWithSocial(String provider) async {
    loading.value = true;
    try {
      final u = await Locator.authRepository.signInWithSocial(provider);
      return u != null;
    } finally {
      loading.value = false;
    }
  }

  void logout() {
    Locator.authRepository.logout();
  }
}
