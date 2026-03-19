import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:isx_test/core/exceptions/app_error_code.dart';
import 'package:isx_test/core/services/shared_preferences_service.dart';
import 'package:isx_test/features/catalog/data/repositories/catalog_repository.dart';
import 'package:isx_test/features/catalog/data/stores/favorites_store.dart';
import 'package:isx_test/features/catalog/model/catalog_item.dart';
import 'package:isx_test/features/catalog/state/catalog_cubit.dart';
import 'package:isx_test/features/catalog/state/catalog_state.dart';

const _sampleItems = <CatalogItem>[
  CatalogItem(
    id: '1',
    title: 'Blue Item',
    category: 'Books',
    price: 10,
    rating: 4.5,
  ),
];

void main() {
  group('CatalogCubit', () {
    test('load sets loaded state with items and favorites', () async {
      SharedPreferences.setMockInitialValues({'favorite_ids': ['1']});
      final prefsService = await _prefsService();
      final cubit = CatalogCubit(
        catalogRepository: _FakeCatalogRepository(() async => _sampleItems),
        favoritesStore: FavoritesStore(preferencesService: prefsService),
        autoLoad: false,
        loadDelay: Duration.zero,
      );

      await cubit.load();

      expect(cubit.state.status, CatalogLoadStatus.loaded);
      expect(cubit.state.items.map((e) => e.id), ['1']);
      expect(cubit.state.favoriteIds, {'1'});
      await cubit.close();
    });

    test('load sets empty state when repository returns no items', () async {
      SharedPreferences.setMockInitialValues({});
      final cubit = CatalogCubit(
        catalogRepository: _FakeCatalogRepository(() async => const []),
        favoritesStore: FavoritesStore(
          preferencesService: await _prefsService(),
        ),
        autoLoad: false,
        loadDelay: Duration.zero,
      );

      await cubit.load();

      expect(cubit.state.status, CatalogLoadStatus.empty);
      expect(cubit.state.items, isEmpty);
      await cubit.close();
    });

    test('load sets error state when repository throws', () async {
      SharedPreferences.setMockInitialValues({});
      final cubit = CatalogCubit(
        catalogRepository: _FakeCatalogRepository(
          () async => throw Exception('load failed'),
        ),
        favoritesStore: FavoritesStore(
          preferencesService: await _prefsService(),
        ),
        autoLoad: false,
        loadDelay: Duration.zero,
      );

      await cubit.load();

      expect(cubit.state.status, CatalogLoadStatus.error);
      await cubit.close();
    });

    test('toggleFavorite updates ids on success and clears error', () async {
      SharedPreferences.setMockInitialValues({'favorite_ids': ['1']});
      final cubit = CatalogCubit(
        catalogRepository: _FakeCatalogRepository(() async => _sampleItems),
        favoritesStore: FavoritesStore(
          preferencesService: await _prefsService(),
        ),
        autoLoad: false,
        loadDelay: Duration.zero,
      );
      await cubit.load();

      await cubit.toggleFavorite('1');

      expect(cubit.state.favoriteIds, isEmpty);
      expect(cubit.state.errorCode, isNull);
      await cubit.close();
    });

    test('toggleFavorite keeps ids unchanged and sets error on failure', () async {
      SharedPreferences.setMockInitialValues({'favorite_ids': ['1']});
      final cubit = CatalogCubit(
        catalogRepository: _FakeCatalogRepository(() async => _sampleItems),
        favoritesStore: _FakeFavoritesStore(
          preferencesService: await _prefsService(),
          loadIdsFn: () async => {'1'},
          toggleIdFn: (_) async => throw Exception('save failed'),
        ),
        autoLoad: false,
        loadDelay: Duration.zero,
      );
      await cubit.load();

      await cubit.toggleFavorite('1');

      expect(cubit.state.favoriteIds, {'1'});
      expect(cubit.state.errorCode, AppErrorCode.favoritesSaveError);
      await cubit.close();
    });
  });
}

Future<SharedPreferencesService> _prefsService() async {
  final prefs = await SharedPreferences.getInstance();
  return SharedPreferencesService(preferences: prefs);
}

class _FakeCatalogRepository implements CatalogRepository {
  _FakeCatalogRepository(this._getItems);

  final Future<List<CatalogItem>> Function() _getItems;

  @override
  Future<List<CatalogItem>> getItems() => _getItems();
}

class _FakeFavoritesStore extends FavoritesStore {
  _FakeFavoritesStore({
    required super.preferencesService,
    this.loadIdsFn,
    this.toggleIdFn,
  });

  final Future<Set<String>> Function()? loadIdsFn;
  final Future<Set<String>> Function(String id)? toggleIdFn;

  @override
  Future<Set<String>> loadIds() async {
    if (loadIdsFn != null) return loadIdsFn!();
    return super.loadIds();
  }

  @override
  Future<Set<String>> toggleId(String id) async {
    if (toggleIdFn != null) return toggleIdFn!(id);
    return super.toggleId(id);
  }
}
