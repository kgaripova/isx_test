import 'package:flutter/material.dart';
import 'package:isx_test/core/extensions/buld_context_extensions.dart';
import 'package:isx_test/core/extensions/double_extensions.dart';
import 'package:isx_test/features/catalog/model/catalog_item.dart';
import 'package:isx_test/ui/widgets/index.dart';

class CatalogItemCard extends StatelessWidget {
  const CatalogItemCard({
    super.key,
    required this.item,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.onOpen,
  });

  final CatalogItem item;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: BoxBorder.all(color: Colors.black26),
      ),
      child: InkWell(
        onTap: onOpen,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 12,
                      runSpacing: 6,
                      children: [
                        ChipText(
                          label: l10n.categoryLabel,
                          value: item.category,
                        ),
                        ChipText(
                          label: l10n.priceLabel,
                          value: item.price.formatCurrency,
                        ),
                        ChipText(
                          label: l10n.ratingLabel,
                          value: item.rating.toStringAsFixed(1),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            IconButton(
              onPressed: onToggleFavorite,
              icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
              color: Colors.pink,
            ),
          ],
        ),
      ),
    );
  }
}
