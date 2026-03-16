import 'package:flutter/foundation.dart';
import '../data/mock_data.dart';
import '../models/category_model.dart';

class RestaurantDetailViewModel extends ChangeNotifier {
  List<FoodCategory> get categories => MockData.categories;
}
