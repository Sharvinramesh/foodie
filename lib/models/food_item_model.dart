import 'option_models.dart';

class FoodItem {
  final String id;
  final String name;
  final String imageUrl;
  final double rating;
  final int reviewsCount;
  final double price;
  final double? originalPrice;
  final bool isVeg;
  final String? offerTag;
  final List<FoodOption> portions;
  final List<FoodOption> beverages;

  FoodItem({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.reviewsCount,
    required this.price,
    this.originalPrice,
    required this.isVeg,
    this.offerTag,
    this.portions = const [],
    this.beverages = const [],
  });
}
