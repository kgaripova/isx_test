import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:isx_test/core/exceptions/app_error_code.dart';
import 'package:isx_test/features/catalog/data/repositories/catalog_repository.dart';
import 'package:isx_test/features/catalog/data/stores/favorites_store.dart';

import 'catalog_state.dart';

class CatalogCubit extends Cubit<CatalogState> {
  CatalogCubit({
    required CatalogRepository catalogRepository,
    required FavoritesStore favoritesStore,
    bool autoLoad = true,
    Duration loadDelay = const Duration(seconds: 2),
  })
    : _catalogRepository = catalogRepository,
      _favoritesStore = favoritesStore,
      _loadDelay = loadDelay,
      super(CatalogState.initial) {
    if (autoLoad) {
      unawaited(load());
    }
  }

  final CatalogRepository _catalogRepository;
  final FavoritesStore _favoritesStore;
  final Duration _loadDelay;
  Timer? _searchDebounce;

  static const Duration _searchDebounceDuration = Duration(milliseconds: 300);

  Future<void> load() async {
    emit(state.copyWith(status: CatalogLoadStatus.loading, errorCode: null));

    // Delay to demonstrate loading state
    await Future.delayed(_loadDelay);

    try {
      final items = await _catalogRepository.getItems();
      final favoriteIds = await _favoritesStore.loadIds();

      final status = items.isEmpty
          ? CatalogLoadStatus.empty
          : CatalogLoadStatus.loaded;
      emit(
        state.copyWith(
          items: items,
          favoriteIds: favoriteIds,
          status: status,
          errorCode: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: CatalogLoadStatus.error,
        ),
      );
    }
  }

  void setQuery(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(_searchDebounceDuration, () {
      if (isClosed) return;
      emit(state.copyWith(query: value));
    });
  }

  Future<void> toggleFavorite(String id) async {
    try {
      final favoriteIds = await _favoritesStore.toggleId(id);
      emit(state.copyWith(favoriteIds: favoriteIds, errorCode: null));
    } catch (_) {
      emit(state.copyWith(errorCode: AppErrorCode.favoritesSaveError));
    }
  }

  void clearErrorCode() {
    emit(state.copyWith(errorCode: null));
  }

  @override
  Future<void> close() {
    _searchDebounce?.cancel();
    return super.close();
  }
}
