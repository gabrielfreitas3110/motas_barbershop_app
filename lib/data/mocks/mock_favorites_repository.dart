import '../../domain/repositories/i_favorites_repository.dart';
import 'mock_data_store.dart';

class MockFavoritesRepository implements IFavoritesRepository {
  MockDataStore get _store => MockDataStore.instance;

  @override
  Future<Set<String>> getFavoriteBarberIds(String clientId) async {
    await Future.delayed(const Duration(milliseconds: 120));
    return Set<String>.from(_store.favoriteBarberIdsByClient[clientId] ?? {});
  }

  @override
  Future<Set<String>> getFavoriteServiceIds(String clientId) async {
    await Future.delayed(const Duration(milliseconds: 120));
    return Set<String>.from(_store.favoriteServiceIdsByClient[clientId] ?? {});
  }

  @override
  Future<bool> toggleFavoriteBarber(String clientId, String barberId) async {
    await Future.delayed(const Duration(milliseconds: 150));
    final set = _store.favoriteBarberIdsByClient.putIfAbsent(
      clientId,
      () => <String>{},
    );
    if (set.contains(barberId)) {
      set.remove(barberId);
      return false;
    }
    set.add(barberId);
    return true;
  }

  @override
  Future<bool> toggleFavoriteService(String clientId, String serviceId) async {
    await Future.delayed(const Duration(milliseconds: 150));
    final set = _store.favoriteServiceIdsByClient.putIfAbsent(
      clientId,
      () => <String>{},
    );
    if (set.contains(serviceId)) {
      set.remove(serviceId);
      return false;
    }
    set.add(serviceId);
    return true;
  }
}
