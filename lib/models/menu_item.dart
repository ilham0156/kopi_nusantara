class MenuItem {
  final int id;
  final String name;
  final String category;
  final String description;
  final int price;
  final double rating;
  final String imageUrl;

  const MenuItem({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.rating,
    required this.imageUrl,
  });
}