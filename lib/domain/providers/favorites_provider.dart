import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/i_favorites_repository.dart';
import '../../data/mocks/mock_favorites_repository.dart';

final favoritesRepositoryProvider = Provider<IFavoritesRepository>(
  (_) => MockFavoritesRepository(),
);

final favoriteBarberIdsProvider =
    FutureProvider.autoDispose.family<Set<String>, String>(
        (ref, clientId) async {
  return ref.read(favoritesRepositoryProvider).getFavoriteBarberIds(clientId);
});

final favoriteServiceIdsProvider =
    FutureProvider.autoDispose.family<Set<String>, String>(
        (ref, clientId) async {
  return ref.read(favoritesRepositoryProvider).getFavoriteServiceIds(clientId);
});
