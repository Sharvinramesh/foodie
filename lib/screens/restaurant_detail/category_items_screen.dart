import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../data/mock_data.dart';
import '../../models/category_model.dart';
import 'widgets/food_item_card.dart';

import 'widgets/restaurant_banner_card.dart';

class CategoryItemsScreen extends StatelessWidget {
  final FoodCategory category;

  const CategoryItemsScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const RestaurantBannerCard(),
              _buildSearchBar(),
              _buildFilters(),
              const SizedBox(height: 16),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'All Items from This Restaurant',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: AppColors.textDark),
                ),
              ),
              const SizedBox(height: 12),
              _buildFoodGrid(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      height: 46,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        children: [
          Icon(Icons.search, color: AppColors.textGrey, size: 20),
          SizedBox(width: 12),
          Text(
            'Find something from this restaurant',
            style: TextStyle(color: AppColors.textGrey, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _buildFilterChip(icon: Icons.tune, label: 'Filter'),
          const SizedBox(width: 8),
          _buildFilterChip(label: 'Non Veg', color: AppColors.nonVegColor),
          const SizedBox(width: 8),
          _buildFilterChip(label: 'Veg', color: AppColors.vegColor),
          const SizedBox(width: 8),
          _buildFilterChip(label: 'Offers'),
        ],
      ),
    );
  }

  Widget _buildFilterChip({IconData? icon, required String label, Color? color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderGrey),
      ),
      child: Row(
        children: [
          if (icon != null) Icon(icon, size: 16, color: AppColors.textDark),
          if (color != null) Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          if (icon != null || color != null) const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: AppColors.textDark)),
        ],
      ),
    );
  }

  Widget _buildFoodGrid(BuildContext context) {
    final foodItems = MockData.foodItems;
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.72,
      ),
      itemCount: foodItems.length,
      itemBuilder: (context, index) {
        return FoodItemCard(foodItem: foodItems[index]);
      },
    );
  }
}
