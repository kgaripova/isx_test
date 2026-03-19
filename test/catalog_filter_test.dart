import 'package:flutter_test/flutter_test.dart';
import 'package:isx_test/features/catalog/model/catalog_item.dart';
import 'package:isx_test/features/catalog/state/catalog_state.dart';

void main() {
  test('filterCatalogItems: case-insensitive title match', () {
    const items = [
      CatalogItem(
        id: '1',
        title: 'The Blue Fox',
        category: 'Fiction',
        price: 1,
        rating: 4,
      ),
      CatalogItem(
        id: '2',
        title: 'Data Sketches',
        category: 'Non-Fiction',
        price: 1,
        rating: 4,
      ),
    ];

    final state = CatalogState.initial.copyWith(items: items, query: 'blue');

    final filtered = state.visibleItems;

    expect(filtered.map((e) => e.id), ['1']);
  });
}
