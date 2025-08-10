import 'package:get/get.dart';

class Messages extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    "en_US": {"phone": "Phone", "products": "Products"},
    "uz_UZ": {"phone": "Telefon", "products": "Mahsulotlar"},
  };
}
