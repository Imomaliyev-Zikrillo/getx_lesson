import 'dart:ui';

extension StringExt on String {
  Locale toCustomLocale() {
    switch (this) {
      case "uz":
        return Locale("uz", "UZ");
      case "en":
        return Locale("en", "US");
      default:
        return Locale("en", "US");
    }
  }
}
