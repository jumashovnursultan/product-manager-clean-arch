class ProductId {
  final String value;
  ProductId(this.value) {
    assert(value.isNotEmpty);
  }
}

class ProductName {
  final String value;
  ProductName(this.value) {
    assert(value.trim().isNotEmpty);
  }
}

class Price {
  final double value;
  Price(this.value) {
    assert(value >= 0);
  }
}
