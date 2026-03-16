import 'package:flutter/material.dart';
import 'dart:math';
import '../../../constants/app_colors.dart';

class RestaurantBannerCard extends StatelessWidget {
  const RestaurantBannerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Al Fantasia Restaurant',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.ratingBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 16),
                    SizedBox(width: 4),
                    Text(
                      '4.6',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.access_time_rounded, size: 18, color: AppColors.primary),
              const SizedBox(width: 4),
              const Text('40-45 Mins', style: TextStyle(color: AppColors.textGrey, fontWeight: FontWeight.w500)),
              const SizedBox(width: 12),
              Container(width: 1.5, height: 14, color: AppColors.borderGrey),
              const SizedBox(width: 12),
              const Icon(Icons.location_on_outlined, size: 18, color: AppColors.primary),
              const SizedBox(width: 4),
              const Text('10 Km', style: TextStyle(color: AppColors.textGrey, fontWeight: FontWeight.w500)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              CustomPaint(
                painter: ScallopPainter(),
                child: Container(
                  padding: const EdgeInsets.all(5),
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('%', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w900, height: 1)),
                      Text('OFF', style: TextStyle(color: Colors.white, fontSize: 7, fontWeight: FontWeight.w900, height: 1)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Upto 50% OFF',
                style: TextStyle(
                  color: AppColors.textDark,
                  fontWeight: FontWeight.w600,
                  fontSize:15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: CustomPaint(
                size: const Size(20, 20),
                painter: OvalChatPainter(dotColor: AppColors.primary),
              ),
              label: const Text(
                'Chat now',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OvalChatPainter extends CustomPainter {
  final Color dotColor;
  OvalChatPainter({required this.dotColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final path = Path();
    final bubbleRadius = size.width * 0.45;
    final center = Offset(size.width / 2, size.width * 0.45);

    path.addOval(Rect.fromCircle(center: center, radius: bubbleRadius));

    final startAngle = 3.141592653589793 * 0.65;
    final startX = center.dx + bubbleRadius * cos(startAngle);
    final startY = center.dy + bubbleRadius * sin(startAngle);

    path.moveTo(startX, startY);
    path.quadraticBezierTo(
      size.width * 0.1, size.height * 0.9,
      size.width * 0.12, size.height,
    );
    path.quadraticBezierTo(
      size.width * 0.35, size.height * 0.9,
      center.dx + bubbleRadius * cos(3.141592653589793 * 0.4), center.dy + bubbleRadius * sin(3.141592653589793 * 0.4),
    );
    path.close();

    canvas.drawPath(path, paint);

    final dotPaint = Paint()
      ..color = dotColor
      ..style = PaintingStyle.fill;

    const dotRadius = 1.6;
    const gap = 4.2;
    final centerY = center.dy;

    canvas.drawCircle(Offset(center.dx - gap, centerY), dotRadius, dotPaint);
    canvas.drawCircle(Offset(center.dx, centerY), dotRadius, dotPaint);
    canvas.drawCircle(Offset(center.dx + gap, centerY), dotRadius, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ScallopPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color.fromARGB(255, 25, 28, 80) // Exact layout dark shade
      ..style = PaintingStyle.fill;

    final path = Path();
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    const pointsCount = 16;
    const angleStep = 2 * 3.141592653589793 / pointsCount;

    for (int i = 0; i < pointsCount; i++) {
      final angle = i * angleStep;
      final x = center.dx + radius * cos(angle);
      final y = center.dy + radius * sin(angle);

      final nextAngle = (i + 1) * angleStep;
      final nextX = center.dx + radius * cos(nextAngle);
      final nextY = center.dy + radius * sin(nextAngle);

      final controlAngle = angle + angleStep / 2;
      final controlX = center.dx + (radius * 1.14) * cos(controlAngle);
      final controlY = center.dy + (radius * 1.14) * sin(controlAngle);

      if (i == 0) {
        path.moveTo(x, y);
      }
      path.quadraticBezierTo(controlX, controlY, nextX, nextY);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
