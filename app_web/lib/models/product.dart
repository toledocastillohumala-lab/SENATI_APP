class Product {
  final int? id; // opcional si no tienes id en algunos casos
  final String name;
  final double price;
  int quantity; // cantidad para carrito

  Product({
    this.id,
    required this.name,
    required this.price,
    this.quantity = 0,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] != null ? json['id'] as int : null,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      quantity: json['quantity'] != null ? json['quantity'] as int : 0,
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{
      'name': name,
      'price': price,
      'quantity': quantity,
    };
    if (id != null) {
      data['id'] = id;
    }
    return data;
  }
}
