import 'package:flutter/material.dart';
import 'package:isx_test/l10n/app_localizations.dart';
import 'package:isx_test/features/catalog/ui/catalog/catalog.dart';

class CatalogViewerApp extends StatelessWidget {
  const CatalogViewerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const Catalog(),
    );
  }
}

