class Product {
  final String id;
  final String name;
  final String brand;
  final String category;
  final double price;
  final String imageUrl;
  final List<String> additionalImages;
  final String description;
  final List<String> sizes;
  final List<String> colors;
  final bool isNew;
  final bool isLimited;
  final double rating;
  final int reviewCount;

  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.price,
    required this.imageUrl,
    this.additionalImages = const [],
    required this.description,
    this.sizes = const ['XS', 'S', 'M', 'L', 'XL'],
    this.colors = const [],
    this.isNew = false,
    this.isLimited = false,
    this.rating = 4.5,
    this.reviewCount = 0,
  });

  String get formattedPrice => '\$${price.toStringAsFixed(0)}';
}
