import 'package:isx_test/features/catalog/model/catalog_item.dart';

abstract class CatalogRepository {
  Future<List<CatalogItem>> getItems();
}

