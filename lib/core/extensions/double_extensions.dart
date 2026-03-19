extension CurrencyExtension on double {
  // € is hardcoded for now since we have no idea about currency
  String get formatCurrency => '${toStringAsFixed(2)}\u202F€';
}
