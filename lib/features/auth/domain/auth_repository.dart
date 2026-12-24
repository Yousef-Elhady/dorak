import 'package:dorak/features/auth/domain/entities/app_user.dart';

abstract interface class AuthRepository {
  Future<AppUser> login({
    required String identifier,
    required String password,
  });

  Future<AppUser> register({
    required String name,
    required String identifier,
    required String password,
    String? email,
    String? phone,
  });

  Future<void> refreshSession();

  Future<AppUser> getProfile();

  Future<void> logout();

  Future<bool> hasActiveSession();
}
