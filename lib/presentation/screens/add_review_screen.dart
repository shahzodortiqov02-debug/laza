import 'package:flutter/material.dart';
import 'package:laza_app/presentation/theme/app_colors.dart';
import 'package:laza_app/domain/entities/product.dart';
import 'package:laza_app/domain/entities/review_entity.dart';
import 'package:laza_app/presentation/controllers/review_controller.dart';
import 'package:laza_app/presentation/widgets/samsung_widgets.dart';

class AddReviewScreen extends StatefulWidget {
  const AddReviewScreen({super.key});

  @override
  State<AddReviewScreen> createState() => _AddReviewScreenState();
}

class _AddReviewScreenState extends State<AddReviewScreen> {
  double _rating = 4.0;
  final _nameController = TextEditingController(text: 'John Doe');
  final _commentController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _submitReview(Product product) async {
    if (_commentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your comment')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    final review = ReviewEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userName: _nameController.text,
      comment: _commentController.text,
      rating: _rating,
      date: DateTime.now(),
    );

    await ReviewController.instance.addReview(product.name, review);

    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Review submitted successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as Product;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        leading: SamsungInteractive(
          onTap: () => Navigator.pop(context),
          child: const Padding(
            padding: EdgeInsets.all(12.0),
            child: Icon(Icons.arrow_back),
          ),
        ),
        title: const Text('Add Review'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Name', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(15),
              ),
              child: TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  hintText: 'Type your name',
                  hintStyle: TextStyle(color: AppColors.grey),
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 32),
            const Text('How was your experience?', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(15),
              ),
              child: TextField(
                controller: _commentController,
                maxLines: 6,
                decoration: const InputDecoration(
                  hintText: 'Describe your experience',
                  hintStyle: TextStyle(color: AppColors.grey),
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Star Rating', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text(_rating.toStringAsFixed(1), style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.primary, fontSize: 20)),
              ],
            ),
            const SizedBox(height: 8),
            Slider(
              value: _rating,
              min: 0,
              max: 5,
              divisions: 5,
              activeColor: AppColors.primary,
              onChanged: (v) => setState(() => _rating = v),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24),
        child: SamsungButton(
          onTap: () => _submitReview(product),
          label: 'Submit Review',
          isLoading: _isSubmitting,
        ),
      ),
    );
  }
}
