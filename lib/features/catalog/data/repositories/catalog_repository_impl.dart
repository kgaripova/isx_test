import 'dart:convert';

import 'package:isx_test/features/catalog/data/dto/catalog_item_dto.dart';
import 'package:isx_test/features/catalog/data/repositories/catalog_repository.dart';
import 'package:isx_test/features/catalog/data/sources/catalog_data_source.dart';
import 'package:isx_test/features/catalog/model/catalog_item.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  CatalogRepositoryImpl({required this.dataSource});

  final CatalogDataSource dataSource;

  @override
  Future<List<CatalogItem>> getItems() async {
    final jsonString = await dataSource.loadCatalogJson();

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map<String, Object?>) {
        throw const FormatException('Invalid catalog schema');
      }

      final items = decoded['items'];
      if (items is! List) {
        throw const FormatException('Invalid catalog schema');
      }

      return items
          .cast<Object?>()
          .map((e) => e is Map<String, Object?> ? e : null)
          .whereType<Map<String, Object?>>()
          .map(CatalogItemDto.fromJson)
          .map((dto) => dto.toModel())
          .toList(growable: false);
    } on FormatException {
      rethrow;
    } catch (e) {
      throw FormatException('Failed to parse catalog: $e');
    }
  }
}

