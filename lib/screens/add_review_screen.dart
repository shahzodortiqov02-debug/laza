import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AddReviewScreen extends StatefulWidget {
  const AddReviewScreen({super.key});

  @override
  State<AddReviewScreen> createState() => _AddReviewScreenState();
}

class _AddReviewScreenState extends State<AddReviewScreen> {
  double _rating = 4.0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon:   Icon(Icons.arrow_back),
        ),
        title:  Text('Add Review'),
      ),
      body: SingleChildScrollView(
        padding:  EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Text('Name', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
             SizedBox(height: 15),
            Container(
              padding:  EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(15),
              ),
              child:  TextField(
                decoration: InputDecoration(
                  hintText: 'Type your name',
                  border: InputBorder.none,
                ),
              ),
            ),
             SizedBox(height: 30),
             Text('How was your experience ?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
             SizedBox(height: 15),
            Container(
              padding:  EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(15),
              ),
              child:  TextField(
                maxLines: 8,
                decoration: InputDecoration(
                  hintText: 'Describe your experience?',
                  border: InputBorder.none,
                ),
              ),
            ),
             SizedBox(height: 30),
             Text('Star', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
             SizedBox(height: 15),
            Row(
              children: [
                 Text('0.0', style: TextStyle(fontWeight: FontWeight.bold)),
                Expanded(
                  child: Slider(
                    value: _rating,
                    min: 0,
                    max: 5,
                    divisions: 10,
                    activeColor: AppColors.primary,
                    onChanged: (value) {
                      setState(() {
                        _rating = value;
                      });
                    },
                  ),
                ),
                const Text('5.0', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const Center(child: Text('4.8', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24.0),
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Submit Review'),
        ),
      ),
    );
  }
}
