import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/food_item.dart';
import '../widgets/food_card_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<FoodItem> foodItems = MockData.getFoodItems();

    return Scaffold(
      appBar: AppBar(
        title: const Text('FoodApp Menu'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),

        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 kolom
            crossAxisSpacing: 12, // Jarak horizontal
            mainAxisSpacing: 12, // Jarak vertikal
            childAspectRatio: 0.75, // Rasio card (lebar : tinggi)
          ),
          itemCount: foodItems.length,
          itemBuilder: (context, index) {
            final item = foodItems[index];

            return FoodCardWidget(foodItem: item);
          },
        ),
      ),
    );
  }
}
