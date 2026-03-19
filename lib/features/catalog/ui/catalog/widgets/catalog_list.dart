import 'package:flutter/material.dart';
import 'package:isx_test/core/extensions/buld_context_extensions.dart';

import 'package:isx_test/features/catalog/model/catalog_item.dart';
import 'package:isx_test/features/catalog/ui/catalog/widgets/catalog_item_card.dart';

class CatalogList extends StatelessWidget {
  const CatalogList({
    super.key,
    required this.items,
    required this.favoriteIds,
    required this.onToggleFavorite,
    required this.onOpenDetails,
  });

  final List<CatalogItem> items;
  final Set<String> favoriteIds;

  final void Function(String id) onToggleFavorite;
  final void Function(CatalogItem item) onOpenDetails;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(16, 8, 16, context.padding.bottom),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final isFavorite = favoriteIds.contains(item.id);

        return CatalogItemCard(
          key: ValueKey(item.id),
          item: item,
          isFavorite: isFavorite,
          onToggleFavorite: () => onToggleFavorite(item.id),
          onOpen: () => onOpenDetails(item),
        );
      },
      separatorBuilder: (context, index) => const SizedBox(height: 10),
    );
  }
}

