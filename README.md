# Catalog Viewer

Small Flutter app for the "Catalog Viewer" exercise: list, details, search, and favorites.  
Catalog data is bundled locally (no network).

## Run

```bash
flutter pub get
flutter run
```

## Test

```bash
flutter test
```

## Architecture

- Feature-first structure: `lib/features/catalog/{data,model,state,ui}`.
- State management: `flutter_bloc` (`CatalogCubit` + immutable `CatalogState`).
- Dependencies are wired in `lib/main.dart`.
- Favorites persistence goes through `SharedPreferencesService` and `FavoritesStore`.

## Demo Note

Item 'Windswept' intentionally fails to toggle to demonstrate error handling.


