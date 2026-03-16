import 'package:flutter/foundation.dart';
import '../data/mock_data.dart';
import '../models/food_item_model.dart';

class CategoryItemsViewModel extends ChangeNotifier {
  List<FoodItem> get foodItems => MockData.foodItems;
}
