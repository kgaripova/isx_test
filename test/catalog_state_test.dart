import 'package:flutter_test/flutter_test.dart';
import 'package:isx_test/features/catalog/model/catalog_item.dart';
import 'package:isx_test/features/catalog/state/catalog_state.dart';

const _items = <CatalogItem>[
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

void main() {
  group('CatalogState.visibleItems', () {
    test('returns all items when query is empty', () {
      final state = CatalogState.initial.copyWith(
        items: _items,
        query: '',
      );

      expect(state.visibleItems.map((e) => e.id), ['1', '2']);
    });

    test('filters by title case-insensitively', () {
      final state = CatalogState.initial.copyWith(
        items: _items,
        query: 'blue',
      );

      expect(state.visibleItems.map((e) => e.id), ['1']);
    });

    test('trims query before filtering', () {
      final state = CatalogState.initial.copyWith(
        items: _items,
        query: '  SKETCH  ',
      );

      expect(state.visibleItems.map((e) => e.id), ['2']);
    });

    test('returns empty list when there are no matches', () {
      final state = CatalogState.initial.copyWith(
        items: _items,
        query: 'not-found',
      );

      expect(state.visibleItems, isEmpty);
    });
  });
}
