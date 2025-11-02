import 'package:flutter/material.dart';
import 'package:foodapp/models/food_item.dart';
import 'package:foodapp/widgets/food_image_section.dart';
import 'package:foodapp/widgets/ingredients_section.dart';
import 'package:foodapp/widgets/size_selection_section.dart';
import 'package:foodapp/widgets/extras_section.dart';
import 'package:foodapp/widgets/add_to_cart_section.dart';
import 'package:foodapp/models/extra_item.dart';

class FoodDetailPage extends StatefulWidget {
  final FoodItem foodItem;

  const FoodDetailPage({super.key, required this.foodItem});

  @override
  State<FoodDetailPage> createState() => _FoodDetailPageState();
}

class _FoodDetailPageState extends State<FoodDetailPage> {
  // State untuk menyimpan pilihan user
  String? selectedSize;
  Set<String> selectedExtras = {};
  int quantity = 1;

  @override
  void initState() {
    super.initState();
    // Atur ukuran default
    if (widget.foodItem.sizeOptions.isNotEmpty) {
      selectedSize = widget.foodItem.sizeOptions.keys.first;
    }
  }

  // Helper untuk update harga
  double _calculateTotalPrice() {
    double basePrice = widget.foodItem.price;
    // Tambah harga ukuran
    if (selectedSize != null) {
      basePrice += widget.foodItem.sizeOptions[selectedSize] ?? 0;
    }
    // Tambah harga extras
    for (var extraId in selectedExtras) {
      // Cari harga extra berdasarkan ID
      final extra = widget.foodItem.extras.firstWhere(
        (e) => e.id == extraId,
        orElse: () => ExtraItem(id: '', name: '', price: 0),
      );
      basePrice += extra.price;
    }
    return basePrice * quantity;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.foodItem.name),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FoodImageSection(
                    imageUrl: widget.foodItem.imageUrl,
                    rating: widget.foodItem.rating,
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.foodItem.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.foodItem.description,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[700],
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Divider(height: 24),

                  IngredientsSection(ingredients: widget.foodItem.ingredients),

                  const Divider(height: 24),

                  if (selectedSize != null)
                    SizeSelectionSection(
                      sizeOptions: widget.foodItem.sizeOptions,
                      selectedSize: selectedSize!,
                      onSizeSelected: (size) {
                        setState(() {
                          selectedSize = size;
                        });
                      },
                    ),

                  if (selectedSize != null) const Divider(height: 24),

                  ExtrasSection(
                    extras: widget.foodItem.extras,
                    selectedExtras: selectedExtras,
                    onExtraChanged: (extraId, isSelected) {
                      setState(() {
                        if (isSelected) {
                          selectedExtras.add(extraId);
                        } else {
                          selectedExtras.remove(extraId);
                        }
                      });
                    },
                  ),
                  const SizedBox(height: 24), // Spacer
                ],
              ),
            ),
          ),

          AddToCartSection(
            quantity: quantity,
            totalPrice: _calculateTotalPrice(),
            onQuantityDecrease: () {
              if (quantity > 1) {
                setState(() => quantity--);
              }
            },
            onQuantityIncrease: () {
              setState(() => quantity++);
            },
            onAddToCart: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '${widget.foodItem.name} (${quantity}x) ditambahkan ke keranjang!',
                  ),
                  backgroundColor: Colors.green,
                ),
              );
              Navigator.pop(context); // Kembali ke HomePage
            },
          ),
        ],
      ),
    );
  }
}
