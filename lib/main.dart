import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:isx_test/app.dart';
import 'package:isx_test/core/services/shared_preferences_service.dart';
import 'package:isx_test/features/catalog/data/repositories/catalog_repository_impl.dart';
import 'package:isx_test/features/catalog/data/sources/local_catalog_data_source.dart';
import 'package:isx_test/features/catalog/data/stores/favorites_store.dart';
import 'package:isx_test/features/catalog/state/catalog_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final preferences = await SharedPreferences.getInstance();
  final preferencesService = SharedPreferencesService(preferences: preferences);
  final repository = CatalogRepositoryImpl(
    dataSource: LocalCatalogDataSource(),
  );
  final favoritesStore = FavoritesStore(preferencesService: preferencesService);

  runApp(
    BlocProvider(
      create: (_) => CatalogCubit(
        catalogRepository: repository,
        favoritesStore: favoritesStore,
      ),
      child: const CatalogViewerApp(),
    ),
  );
}
