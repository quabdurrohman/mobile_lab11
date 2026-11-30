class AddedProduct {
  const AddedProduct({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
  });

  final int id;
  final String title;
  final double price;
  final String description;

  factory AddedProduct.fromJson(Map<String, dynamic> json) => AddedProduct(
        id: json['id'] as int,
        title: json['title'] as String,
        price: (json['price'] as num).toDouble(),
        description: json['description'] as String? ?? '',
      );
}