class Car {
  final String name;
  final String asset;
  final String rating;
  bool isFavorite;

  Car({
    required this.name,
    required this.asset,
    required this.rating,
    this.isFavorite = false,
  });
}
