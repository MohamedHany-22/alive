extension NumberFormatterExtension on String {
  String formatViews() {
    final int? number = int.tryParse(this);

    if (number == null) return this;

    if (number >= 1000000000) {
      return "${(number / 1000000000).toStringAsFixed(1).removeTrailingZero()}B";
    }

    if (number >= 1000000) {
      return "${(number / 1000000).toStringAsFixed(1).removeTrailingZero()}M";
    }

    if (number >= 1000) {
      return "${(number / 1000).toStringAsFixed(1).removeTrailingZero()}K";
    }

    return number.toString();
  }
}

extension DecimalFormatterExtension on String {
  String removeTrailingZero() {
    return endsWith('.0') ? replaceAll('.0', '') : this;
  }
}