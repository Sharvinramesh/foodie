import '../models/category_model.dart';
import '../models/food_item_model.dart';
import '../models/option_models.dart';

class MockData {
  static List<FoodCategory> categories = [
    FoodCategory(id: '1', name: 'All', imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd'),
    FoodCategory(id: '2', name: 'Meals', imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c'),
    FoodCategory(id: '3', name: 'Breakfast', imageUrl: 'https://images.unsplash.com/photo-1525351484163-7529414344d8'),
    FoodCategory(id: '4', name: 'Drinks', imageUrl: 'https://images.unsplash.com/photo-1544145945-f90425340c7e'),
    FoodCategory(id: '5', name: 'Desserts', imageUrl: 'https://images.unsplash.com/photo-1563729784474-d77dbb933a9e'),
    FoodCategory(id: '6', name: 'Cafes', imageUrl: 'https://images.unsplash.com/photo-1509042239860-f550ce710b93'),
    FoodCategory(id: '7', name: 'Salads', imageUrl: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd'),
    FoodCategory(id: '8', name: 'Seafoods', imageUrl: 'https://images.unsplash.com/photo-1519708227418-c8fd9a32b7a2'),
  ];

  static List<FoodOption> defaultPortions = [
    FoodOption(id: 'p1', title: 'Full portion', price: 1500),
    FoodOption(id: 'p2', title: 'Half portion', price: 750),
  ];

  static List<FoodOption> defaultBeverages = [
    FoodOption(id: 'b1', title: 'Coca-Cola (330 ml)', price: 75),
    FoodOption(id: 'b2', title: 'Pepsi (330)', price: 75),
    FoodOption(id: 'b3', title: 'Sprite (330)', price: 75),
    FoodOption(id: 'b4', title: 'Fanta (330)', price: 75),
  ];

  static List<FoodItem> foodItems = [
    FoodItem(
      id: '1',
      name: 'Chicken Pasta',
      imageUrl: 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=600&q=80',
      rating: 4.6,
      reviewsCount: 10000,
      price: 750,
      originalPrice: 1500,
      isVeg: false,
      offerTag: 'Upto 50% OFF',
      portions: defaultPortions,
      beverages: defaultBeverages,
    ),
    FoodItem(
      id: '2',
      name: 'Chicken Tagine',
      imageUrl: 'https://images.unsplash.com/photo-1541544741938-0af808871cc0',
      rating: 4.6,
      reviewsCount: 10000,
      price: 1500,
      isVeg: false,
      portions: defaultPortions,
      beverages: defaultBeverages,
    ),
    FoodItem(
      id: '3',
      name: 'Zrig Milk Dessert',
      imageUrl: 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?auto=format&fit=crop&w=600&q=80',
      rating: 4.6,
      reviewsCount: 10000,
      price: 750,
      originalPrice: 1500,
      isVeg: true,
      offerTag: 'Upto 50% OFF',
      portions: defaultPortions,
      beverages: defaultBeverages,
    ),
    FoodItem(
      id: '4',
      name: 'Thieboudienne',
      imageUrl: 'https://images.unsplash.com/photo-1604329760661-e71dc83f8f26?auto=format&fit=crop&w=600&q=80',
      rating: 4.6,
      reviewsCount: 10000,
      price: 1500,
      isVeg: false,
      portions: defaultPortions,
      beverages: defaultBeverages,
    ),
  ];
}
