import 'package:isx_test/core/exceptions/app_error_code.dart';
import 'package:isx_test/features/catalog/model/catalog_item.dart';

enum CatalogLoadStatus { loading, loaded, empty, error }

class CatalogState {
  const CatalogState({
    required this.items,
    required this.favoriteIds,
    required this.query,
    required this.status,
    this.errorCode,
  });

  final List<CatalogItem> items;
  final Set<String> favoriteIds;
  final String query;
  final CatalogLoadStatus status;
  final AppErrorCode? errorCode;

  List<CatalogItem> get visibleItems {
    final q = query.trim().toLowerCase();
    return items.where((item) {
      if (q.isEmpty) return true;
      return item.title.toLowerCase().contains(q);
    }).toList(growable: false);
  }

  CatalogState copyWith({
    List<CatalogItem>? items,
    Set<String>? favoriteIds,
    String? query,
    CatalogLoadStatus? status,
    Object? errorCode = _noChange,
  }) {
    return CatalogState(
      items: items ?? this.items,
      favoriteIds: favoriteIds ?? this.favoriteIds,
      query: query ?? this.query,
      status: status ?? this.status,
      errorCode: identical(errorCode, _noChange)
          ? this.errorCode
          : errorCode as AppErrorCode?,
    );
  }

  static const initial = CatalogState(
    items: <CatalogItem>[],
    favoriteIds: <String>{},
    query: '',
    status: CatalogLoadStatus.loading,
  );
}

const Object _noChange = Object();
