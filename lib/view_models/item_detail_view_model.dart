import 'package:flutter/foundation.dart';
import '../models/food_item_model.dart';
import '../models/option_models.dart';

class ItemDetailViewModel extends ChangeNotifier {
  final FoodItem foodItem;
  FoodOption? selectedPortion;
  List<FoodOption> selectedBeverages = [];
  int quantity = 1;

  ItemDetailViewModel({required this.foodItem}) {
    if (foodItem.portions.isNotEmpty) {
      selectedPortion = foodItem.portions.first;
    }
  }

  double get totalPrice {
    double total = selectedPortion != null ? selectedPortion!.price : foodItem.price;
    for (var beverage in selectedBeverages) {
      total += beverage.price;
    }
    return total * quantity;
  }

  void updatePortion(FoodOption portion) {
    selectedPortion = portion;
    notifyListeners();
  }

  void toggleBeverage(FoodOption beverage) {
    if (selectedBeverages.contains(beverage)) {
      selectedBeverages.remove(beverage);
    } else {
      selectedBeverages.add(beverage);
    }
    notifyListeners();
  }

  void incrementQuantity() {
    quantity++;
    notifyListeners();
  }

  void decrementQuantity() {
    if (quantity > 1) {
      quantity--;
      notifyListeners();
    }
  }
}
