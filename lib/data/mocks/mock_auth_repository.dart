import '../../domain/models/user_model.dart';
import '../../domain/repositories/i_auth_repository.dart';
import 'mock_data_store.dart';

class MockAuthRepository implements IAuthRepository {
  UserModel? _currentUser;

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 700));

    final user = MockDataStore.instance.allLoginUsers.firstWhere(
      (u) => u.email.toLowerCase() == email.toLowerCase(),
      orElse: () => throw StateError('Usuário não encontrado'),
    );

    _currentUser = user;
    return user;
  }

  @override
  Future<UserModel> loginWithProfile(UserRole role) async {
    await Future.delayed(const Duration(milliseconds: 500));

    _currentUser = switch (role) {
      UserRole.client => MockDataStore.instance.clients.first,
      UserRole.barber => MockDataStore.instance.barberUsers.first,
      UserRole.admin => MockDataStore.instance.adminUser,
    };

    return _currentUser!;
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 250));
    _currentUser = null;
  }

  @override
  Future<UserModel?> getCurrentUser() async => _currentUser;
}
