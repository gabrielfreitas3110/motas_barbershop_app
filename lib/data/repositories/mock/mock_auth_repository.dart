import '../../datasources/mock/mock_data.dart';
import '../../models/user_model.dart';
import '../interfaces/i_auth_repository.dart';

class MockAuthRepository implements IAuthRepository {
  UserModel? _currentUser;

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));

    final allUsers = [
      ...MockData.clients,
      ...MockData.barberUsers,
      MockData.adminUser,
    ];

    final user = allUsers.firstWhere(
      (u) => u.email == email,
      orElse: () => throw Exception('Usuário não encontrado'),
    );

    _currentUser = user;
    return user;
  }

  @override
  Future<UserModel> loginWithProfile(UserRole role) async {
    await Future.delayed(const Duration(milliseconds: 600));

    _currentUser = switch (role) {
      UserRole.client => MockData.demoClient,
      UserRole.barber => MockData.demoBarber,
      UserRole.admin => MockData.adminUser,
    };

    return _currentUser!;
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _currentUser = null;
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    return _currentUser;
  }
}
