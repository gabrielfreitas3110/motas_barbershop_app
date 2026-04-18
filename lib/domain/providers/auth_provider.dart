import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_model.dart';
import '../repositories/i_auth_repository.dart';
import '../../data/mocks/mock_auth_repository.dart';

final authRepositoryProvider = Provider<IAuthRepository>(
  (_) => MockAuthRepository(),
);

class AuthNotifier extends AsyncNotifier<UserModel?> {
  IAuthRepository get _repo => ref.read(authRepositoryProvider);

  @override
  Future<UserModel?> build() async => null;

  Future<void> loginWithProfile(UserRole role) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _repo.loginWithProfile(role));
  }

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => _repo.login(email: email, password: password),
    );
  }

  Future<void> logout() async {
    await _repo.logout();
    state = const AsyncData(null);
  }
}

final authNotifierProvider =
    AsyncNotifierProvider<AuthNotifier, UserModel?>(AuthNotifier.new);

final authStateProvider = authNotifierProvider;

final currentUserProvider = Provider<UserModel?>((ref) {
  return ref.watch(authNotifierProvider).valueOrNull;
});

final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(currentUserProvider) != null;
});

final userRoleProvider = Provider<UserRole?>((ref) {
  return ref.watch(currentUserProvider)?.role;
});
