import 'package:flutter/material.dart';
import 'package:isx_test/l10n/app_localizations.dart';

extension ExTheme on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;
  AppLocalizations get l10n => AppLocalizations.of(this);
}

extension ExScreenMetrics on BuildContext {
  MediaQueryData get mq => MediaQuery.of(this);
  double get width => mq.size.width;
  double get height => mq.size.height;
  EdgeInsets get padding => mq.padding;
}