class Phone {
  String? name;
  double? price;

  // instance kerak
  static final Phone _instance = Phone._internal();

  // private named constructor
  Phone._internal();

  // factory constructor
  factory Phone() {
    return _instance;
  }
}
