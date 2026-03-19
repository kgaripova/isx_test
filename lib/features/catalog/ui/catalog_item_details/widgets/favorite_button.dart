import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isx_test/features/catalog/state/catalog_cubit.dart';
import 'package:isx_test/features/catalog/state/catalog_state.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({
    super.key,
    required this.itemId,
    required this.onPressed,
  });

  final String itemId;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CatalogCubit, CatalogState>(
      builder: (context, state) {
        final isFavorite = state.favoriteIds.contains(itemId);
        return IconButton(
          onPressed: onPressed,
          icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
          color: Colors.pink,
        );
      },
    );
  }
}