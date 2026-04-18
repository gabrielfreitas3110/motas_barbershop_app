import '../../models/user_model.dart';

abstract interface class IAuthRepository {
  Future<UserModel> login({required String email, required String password});
  Future<void> logout();
  Future<UserModel?> getCurrentUser();
  Future<UserModel> loginWithProfile(UserRole role);
}
