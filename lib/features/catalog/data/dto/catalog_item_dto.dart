import 'package:isx_test/features/catalog/model/catalog_item.dart';

class CatalogItemDto {
  const CatalogItemDto({
    required this.id,
    required this.title,
    required this.category,
    required this.price,
    required this.rating,
  });

  factory CatalogItemDto.fromJson(Map<String, Object?> json) {
    final id = json['id'];
    final title = json['title'];
    final category = json['category'];
    final price = json['price'];
    final rating = json['rating'];

    if (id is! String ||
        title is! String ||
        category is! String ||
        price is! num ||
        rating is! num) {
      throw const FormatException('Invalid item schema');
    }

    return CatalogItemDto(
      id: id,
      title: title,
      category: category,
      price: price.toDouble(),
      rating: rating.toDouble(),
    );
  }

  final String id;
  final String title;
  final String category;
  final double price;
  final double rating;

  CatalogItem toModel() => CatalogItem(
        id: id,
        title: title,
        category: category,
        price: price,
        rating: rating,
      );
}

