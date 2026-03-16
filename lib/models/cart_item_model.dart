import 'food_item_model.dart';
import 'option_models.dart';

class CartItem {
  final FoodItem item;
  int quantity;
  FoodOption? selectedPortion;
  List<FoodOption> selectedBeverages;

  CartItem({
    required this.item,
    this.quantity = 1,
    this.selectedPortion,
    this.selectedBeverages = const [],
  });

  double get totalPrice {
    double total = selectedPortion != null ? selectedPortion!.price : item.price;
    for (var beverage in selectedBeverages) {
      total += beverage.price;
    }
    return total * quantity;
  }
}
