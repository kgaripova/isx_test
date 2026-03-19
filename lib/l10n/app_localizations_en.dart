// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Catalog Viewer';

  @override
  String get searchHint => 'Search by title…';

  @override
  String get categoryLabel => 'Category';

  @override
  String get idLabel => 'ID';

  @override
  String get priceLabel => 'Price';

  @override
  String get ratingLabel => 'Rating';

  @override
  String get retry => 'Retry';

  @override
  String get emptyCatalogTitle => 'Nothing here yet';

  @override
  String get emptyCatalogBody => 'The catalog is empty.';

  @override
  String get emptySearchTitle => 'No matches';

  @override
  String get emptySearchBody => 'Try a different search term.';

  @override
  String get loadErrorTitle => 'Couldn’t load catalog';

  @override
  String get loadErrorBody => 'Please try again.';

  @override
  String get favoritesSaveErrorToast =>
      'Error while toggling favorite. Please try again.';
}
