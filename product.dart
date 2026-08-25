class Product {
  String _productName;
  double _productPrice;
  int _productId;
  int _availableQuantity;

  Product(this._productName, this._productPrice, this._productId, this._availableQuantity);

  String get productName => _productName;
  set productName(String value) => _productName = value;

  double get productPrice => _productPrice;
  set productPrice(double value) => _productPrice = value;

  int get productId => _productId;

  int get availableQuantity => _availableQuantity;
  set availableQuantity(int value) => _availableQuantity = value;

}