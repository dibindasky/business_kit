extension StringExtensions on String {
  String capitalizeFirstChar() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  String getFirstTwoCharInUpperCase() {
    if (isEmpty) return this;
    if (length < 2) return toUpperCase();
    return '${this[0]}${this[1]}'.toUpperCase();
  }
}
