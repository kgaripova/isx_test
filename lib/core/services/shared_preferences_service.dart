import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  SharedPreferencesService({required SharedPreferences preferences})
    : _preferences = preferences;

  static const _favoriteIdsKey = 'favorite_ids';

  final SharedPreferences _preferences;

  List<String> getFavoriteIds() {
    return _preferences.getStringList(_favoriteIdsKey) ?? const <String>[];
  }

  Future<void> setFavoriteIds(List<String> ids) {
    return _preferences.setStringList(_favoriteIdsKey, ids);
  }
}
