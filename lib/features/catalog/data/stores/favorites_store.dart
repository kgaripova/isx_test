import 'package:isx_test/core/services/shared_preferences_service.dart';

class FavoritesStore {
  FavoritesStore({required SharedPreferencesService preferencesService})
    : _preferencesService = preferencesService;

  final SharedPreferencesService _preferencesService;

  Future<Set<String>> loadIds() async {
    return _preferencesService.getFavoriteIds().toSet();
  }

  Future<Set<String>> toggleId(String id) async {
    // Intentionally throw exception on the last element to demonstrate error handling
    if (id == 'bk_005') {
      throw Exception('Error while toggle favorite');
    }

    final ids = await loadIds();
    if (!ids.add(id)) {
      ids.remove(id);
    }
    await _preferencesService.setFavoriteIds(ids.toList());
    return ids;
  }
}
