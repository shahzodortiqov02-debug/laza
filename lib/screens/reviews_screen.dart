import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ReviewsScreen extends StatelessWidget {
  const ReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Reviews'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('245 Reviews', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Row(
                    children: [
                      const Text('4.8', style: TextStyle(fontSize: 13)),
                      const SizedBox(width: 5),
                      Row(children: List.generate(5, (index) => const Icon(Icons.star, color: Colors.orange, size: 12))),
                    ],
                  ),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () => Navigator.pushNamed(context, '/add-review'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF7043),
                  minimumSize: const Size(120, 40),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                icon: const Icon(Icons.edit_square, size: 18),
                label: const Text('Add Review', style: TextStyle(fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 30),
          _buildReviewItem(context, 'Jenny Wilson', '13 Sep, 2020'),
          _buildReviewItem(context, 'Ronald Richards', '13 Sep, 2020'),
          _buildReviewItem(context, 'Guy Hawkins', '13 Sep, 2020'),
          _buildReviewItem(context, 'Savannah Nguyen', '13 Sep, 2020'),
        ],
      ),
    );
  }

  Widget _buildReviewItem(BuildContext context, String name, String date) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(radius: 20, backgroundColor: AppColors.grey),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(date, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('4.8 rating', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  Row(children: [Icon(Icons.star, color: Colors.orange, size: 10), Icon(Icons.star, color: Colors.orange, size: 10), Icon(Icons.star, color: Colors.orange, size: 10), Icon(Icons.star, color: Colors.orange, size: 10), Icon(Icons.star_half, color: Colors.orange, size: 10)]),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pellentesque malesuada eget vitae amet...',
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
