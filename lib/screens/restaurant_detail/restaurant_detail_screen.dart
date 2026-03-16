import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../view_models/restaurant_detail_view_model.dart';
import '../../view_models/category_items_view_model.dart';
import 'category_items_screen.dart';
import '../../models/category_model.dart';
import 'widgets/restaurant_banner_card.dart';

class RestaurantDetailScreen extends StatelessWidget {
  const RestaurantDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<RestaurantDetailViewModel>(context);
    final categories = viewModel.categories;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const RestaurantBannerCard(),
              _buildSearchBar(),
              const SizedBox(height: 20),
              _buildHeader(),
              _buildCategoryGrid(context, categories),
            ],
          ),
        ),
      ),
    );
  }



  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      height: 48,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.borderGrey)),
      child: const Row(children: [Icon(Icons.search, color: AppColors.textGrey), SizedBox(width: 12), Text('Search Categories', style: TextStyle(color: AppColors.textGrey, fontSize: 14))]),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        const Text(
          'Pick your favourites and start your feast!',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.textDark),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 6),
        CustomPaint(
          size: const Size(190, 8),
          painter: CurvedUnderlinePainter(),
        ),
      ],
    );
  }

  Widget _buildCategoryGrid(BuildContext context, List<FoodCategory> categories) {
    return GridView.builder(
      shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, crossAxisSpacing: 12, mainAxisSpacing: 16, childAspectRatio: 0.75),
      itemCount: categories.length * 2,
      itemBuilder: (context, index) {
        final category = categories[index % categories.length];
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChangeNotifierProvider(
                  create: (_) => CategoryItemsViewModel(),
                  child: CategoryItemsScreen(category: category),
                ),
              ),
            );
          },
          child: Column(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: DecorationImage(image: NetworkImage(category.imageUrl), fit: BoxFit.cover),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(category.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: AppColors.textDark)),
            ],
          ),
        );
      },
    );
  }
}

class CurvedUnderlinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(0, size.height)
      ..quadraticBezierTo(size.width / 2, 0, size.width, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
