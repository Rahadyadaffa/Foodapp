import 'extra_item.dart';

class FoodItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final String imageUrl;
  final List<String> ingredients;
  final Map<String, double> sizeOptions;
  final List<ExtraItem> extras;

  FoodItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.imageUrl,
    this.ingredients = const [],
    this.sizeOptions = const {},
    this.extras = const [],
  });
}
