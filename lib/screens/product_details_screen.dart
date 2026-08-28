import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_image.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  String _selectedSize = 'L';
  late String _selectedImage;

  final List<String> thumbnails = [
    AppImages.nike1,
    AppImages.nike2,
    AppImages.nike3,
    AppImages.nike4,
  ];

  @override
  void initState() {
    super.initState();
    _selectedImage = AppImages.nike1;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: theme.scaffoldBackgroundColor,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, size: 20),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  backgroundColor: theme.scaffoldBackgroundColor,
                  child: IconButton(
                    onPressed: () => Navigator.pushNamed(context, '/cart'),
                    icon: const Icon(Icons.shopping_bag_outlined, size: 20),
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: colorScheme.surface,
                child: Hero(
                  tag: 'product_image',
                  child: Image.asset(
                    _selectedImage,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Men's Printed Pullover Hoodie",
                              style: theme.textTheme.bodySmall),
                          const SizedBox(height: 5),
                          Text("Nike Club Fleece",
                              style: theme.textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text("Price",
                              style: TextStyle(
                                  color: AppColors.grey, fontSize: 12)),
                          Text("\$120",
                              style: TextStyle(
                                  fontSize: 22, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Thumbnails
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: thumbnails.map((img) {
                      bool isSelected = _selectedImage == img;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedImage = img),
                        child: Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: colorScheme.surface,
                            borderRadius: BorderRadius.circular(10),
                            border: isSelected
                                ? Border.all(color: AppColors.primary, width: 2)
                                : null,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(img, fit: BoxFit.cover),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 25),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Size',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      Text('Size Guide', style: TextStyle(color: AppColors.grey)),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: ['S', 'M', 'L', 'XL', '2XL'].map((size) {
                      bool isSelected = _selectedSize == size;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedSize = size),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 15),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primary
                                : colorScheme.surface,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            size,
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : colorScheme.onSurface,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 25),
                  const Text('Description',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  RichText(
                    text: TextSpan(
                      style: theme.textTheme.bodyMedium,
                      children: const [
                        TextSpan(
                            text:
                                'The Nike Throwback Pullover Hoodie is made from premium French terry fabric that blends a performance feel with '),
                        TextSpan(
                            text: 'Read More..',
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Reviews',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/reviews'),
                        child: const Text('View All',
                            style: TextStyle(color: AppColors.grey)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      const CircleAvatar(
                          radius: 20, backgroundColor: AppColors.grey),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Ronald Richards',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            Text('13 Sep, 2020', style: theme.textTheme.bodySmall),
                          ],
                        ),
                      ),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('4.8 rating',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Row(children: [
                            Icon(Icons.star, color: Colors.orange, size: 12),
                            Icon(Icons.star, color: Colors.orange, size: 12),
                            Icon(Icons.star, color: Colors.orange, size: 12),
                            Icon(Icons.star, color: Colors.orange, size: 12),
                            Icon(Icons.star_half, color: Colors.orange, size: 12)
                          ]),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Total Price',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                          Text('with VAT,SD',
                              style: TextStyle(
                                  color: AppColors.grey, fontSize: 12)),
                        ],
                      ),
                      Text('\$125',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(20),
        color: theme.scaffoldBackgroundColor,
        child: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Added to Cart!')),
            );
          },
          child: const Text('Add to Cart'),
        ),
      ),
    );
  }
}
