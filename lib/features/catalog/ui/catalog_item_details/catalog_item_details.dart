import 'package:flutter/material.dart';
import 'package:isx_test/core/extensions/buld_context_extensions.dart';
import 'package:isx_test/core/extensions/double_extensions.dart';
import 'package:isx_test/features/catalog/model/catalog_item.dart';
import 'package:isx_test/features/catalog/ui/catalog_item_details/widgets/favorite_button.dart';
import 'package:isx_test/features/catalog/ui/catalog_item_details/widgets/key_value_row.dart';

class CatalogItemDetails extends StatelessWidget {
  const CatalogItemDetails({super.key, required this.item, required this.onToggleFavorite});

  final CatalogItem item;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(item.title),
        actions: [Padding(
          padding: const EdgeInsets.only(right: 8.0, bottom: 4),
          child: FavoriteButton(itemId: item.id, onPressed: onToggleFavorite),
        )],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          KeyValueRow(label: l10n.categoryLabel, value: item.category),
          KeyValueRow(label: l10n.priceLabel, value: item.price.formatCurrency),
          KeyValueRow(label: l10n.ratingLabel, value: item.rating.toStringAsFixed(1)),
          KeyValueRow(label: l10n.idLabel, value: item.id),
        ],
      ),
    );
  }
}
