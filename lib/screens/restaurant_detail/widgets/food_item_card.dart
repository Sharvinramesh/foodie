import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../constants/app_colors.dart';
import '../../../models/food_item_model.dart';
import '../../../view_models/item_detail_view_model.dart';
import 'item_detail_bottom_sheet.dart';

class FoodItemCard extends StatelessWidget {
  final FoodItem foodItem;

  const FoodItemCard({super.key, required this.foodItem});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    image: DecorationImage(image: NetworkImage(foodItem.imageUrl), fit: BoxFit.cover),
                  ),
                ),
                if (foodItem.offerTag != null)
                  Positioned(
                    top: 8, left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: const Color(0xFFE6F4EA).withOpacity(0.9), borderRadius: BorderRadius.circular(12)),
                      child: Row(children: [const Icon(Icons.percent, size: 12, color: Color(0xFF1E3A8A)), const SizedBox(width: 4), Text(foodItem.offerTag!, style: const TextStyle(color: Color(0xFF1E3A8A), fontSize: 10, fontWeight: FontWeight.w700))]),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(foodItem.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppColors.textDark), maxLines: 1, overflow: TextOverflow.ellipsis)),
                    const SizedBox(width: 4),
                    Container(width: 10, height: 10, decoration: BoxDecoration(color: foodItem.isVeg ? AppColors.vegColor : AppColors.nonVegColor, shape: BoxShape.circle)),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 14),
                    const SizedBox(width: 2),
                    Text(foodItem.rating.toString(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
                    const SizedBox(width: 4),
                    const Text('(10k+ reviews)', style: TextStyle(color: AppColors.textGrey, fontSize: 10)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${foodItem.price.toInt()} MRP', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: AppColors.textDark)),
                        if (foodItem.originalPrice != null)
                          Text('${foodItem.originalPrice!.toInt()} MRP', style: const TextStyle(decoration: TextDecoration.lineThrough, color: AppColors.textGrey, fontSize: 11)),
                      ],
                    ),
                    InkWell(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (context) => ChangeNotifierProvider(
                            create: (_) => ItemDetailViewModel(foodItem: foodItem),
                            child: ItemDetailBottomSheet(foodItem: foodItem),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.borderGrey)),
                        child: const Text('Add', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
