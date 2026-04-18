abstract interface class IFavoritesRepository {
  Future<Set<String>> getFavoriteBarberIds(String clientId);

  Future<Set<String>> getFavoriteServiceIds(String clientId);

  /// Returns new favorite state (`true` = now favorite).
  Future<bool> toggleFavoriteBarber(String clientId, String barberId);

  /// Returns new favorite state (`true` = now favorite).
  Future<bool> toggleFavoriteService(String clientId, String serviceId);
}
