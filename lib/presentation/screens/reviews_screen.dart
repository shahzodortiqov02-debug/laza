import 'package:flutter/material.dart';
import 'package:laza_app/presentation/theme/app_colors.dart';
import 'package:laza_app/domain/entities/product.dart';
import 'package:laza_app/domain/entities/review_entity.dart';
import 'package:laza_app/presentation/controllers/review_controller.dart';
import 'package:laza_app/presentation/widgets/samsung_widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ReviewsScreen extends StatelessWidget {
  const ReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as Product;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: SamsungInteractive(
          onTap: () => Navigator.pop(context),
          child: const Padding(
            padding: EdgeInsets.all(12.0),
            child: Icon(Icons.arrow_back),
          ),
        ),
        title: Text('${product.brand} Reviews'),
      ),
      body: ValueListenableBuilder<Map<String, List<ReviewEntity>>>(
        valueListenable: ReviewController.instance.productReviews,
        builder: (context, allReviews, child) {
          final reviews = ReviewController.instance.getReviewsForProduct(product.name);
          
          if (reviews.isEmpty) {
            return const Center(
              child: Text('No reviews yet. Be the first!'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(24),
            itemCount: reviews.length,
            itemBuilder: (context, index) {
              return _buildReviewItem(theme, reviews[index], index);
            },
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24),
        child: SamsungButton(
          onTap: () => Navigator.pushNamed(context, '/add-review', arguments: product),
          label: 'Add Review',
          color: AppColors.secondary,
        ),
      ),
    );
  }

  Widget _buildReviewItem(ThemeData theme, ReviewEntity review, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                child: Text(review.userName[0], style: const TextStyle(color: AppColors.primary)),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(review.userName, style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(Icons.access_time, color: AppColors.grey, size: 12),
                        const SizedBox(width: 5),
                        Text(
                          '${review.date.day} ${_getMonth(review.date.month)}, ${review.date.year}', 
                          style: theme.textTheme.bodySmall
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('${review.rating} rating', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  Row(
                    children: List.generate(5, (i) => Icon(
                      Icons.star, 
                      color: i < review.rating ? Colors.orange : Colors.grey.withValues(alpha: 0.3), 
                      size: 12
                    )),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            review.comment,
            style: const TextStyle(color: AppColors.grey, fontSize: 13, height: 1.5),
          ),
        ],
      ),
    ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: 0.1);
  }

  String _getMonth(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }
}
