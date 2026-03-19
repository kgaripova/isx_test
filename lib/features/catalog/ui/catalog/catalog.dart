import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isx_test/core/exceptions/app_error_message_resolver.dart';
import 'package:isx_test/core/extensions/buld_context_extensions.dart';
import 'package:isx_test/features/catalog/model/catalog_item.dart';
import 'package:isx_test/features/catalog/state/catalog_cubit.dart';
import 'package:isx_test/features/catalog/state/catalog_state.dart';
import 'package:isx_test/features/catalog/ui/catalog/widgets/catalog_list.dart';
import 'package:isx_test/features/catalog/ui/catalog_item_details/catalog_item_details.dart';
import 'package:isx_test/ui/widgets/index.dart';

class Catalog extends StatelessWidget {
  const Catalog({super.key});

  void _toggleFavorite(BuildContext context, String id) {
    context.read<CatalogCubit>().toggleFavorite(id);
  }

  void _openDetails({
    required BuildContext context,
    required CatalogItem item,
  }) {
    final cubit = context.read<CatalogCubit>();

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CatalogItemDetails(
          item: item,
          onToggleFavorite: () => cubit.toggleFavorite(item.id),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: BlocListener<CatalogCubit, CatalogState>(
        listenWhen: (previous, current) =>
            previous.errorCode != current.errorCode &&
            current.errorCode != null &&
            current.status == CatalogLoadStatus.loaded,
        listener: (context, state) {
          final message = resolveAppErrorMessage(
            l10n: l10n,
            errorCode: state.errorCode,
          );
          context.read<CatalogCubit>().clearErrorCode();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(message),
              behavior: SnackBarBehavior.floating,
              margin: const EdgeInsets.fromLTRB(24, 12, 24, 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: TextField(
                decoration: InputDecoration(
                  hintText: l10n.searchHint,
                  prefixIcon: const Icon(Icons.search),
                  border: const OutlineInputBorder(),
                ),
                onChanged: (v) => context.read<CatalogCubit>().setQuery(v),
              ),
            ),
            Expanded(
              child: BlocBuilder<CatalogCubit, CatalogState>(
                builder: (context, state) {
                  switch (state.status) {
                    case CatalogLoadStatus.loading:
                      return const ProgressState();
                    case CatalogLoadStatus.error:
                      return ErrorState(
                        title: l10n.loadErrorTitle,
                        body: l10n.loadErrorBody,
                        onRetry: () => context.read<CatalogCubit>().load(),
                      );
                    case CatalogLoadStatus.empty:
                      return EmptyState(
                        title: l10n.emptyCatalogTitle,
                        body: l10n.emptyCatalogBody,
                      );
                    case CatalogLoadStatus.loaded:
                      final items = state.visibleItems;
                      if (items.isEmpty) {
                        return EmptyState(
                          title: l10n.emptySearchTitle,
                          body: l10n.emptySearchBody,
                        );
                      }

                      return CatalogList(
                        items: items,
                        favoriteIds: state.favoriteIds,
                        onToggleFavorite: (id) => _toggleFavorite(context, id),
                        onOpenDetails: (item) =>
                            _openDetails(context: context, item: item),
                      );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
