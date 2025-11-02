import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class IngredientsSection extends StatelessWidget {
  final List<String> ingredients;

  const IngredientsSection({super.key, required this.ingredients});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ingredients',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 12),
          ingredients.isNotEmpty
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: ingredients.take(4).map((ingredient) {
                    return Expanded(
                      child: Column(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.green[50],
                              shape: BoxShape.circle,
                            ),
                            child: SvgPicture.asset(
                              _getIngredientIconPath(ingredient),
                              placeholderBuilder: (context) => Icon(
                                Icons.restaurant,
                                color: Colors.green[600],
                                size: 24,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            ingredient,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                )
              : const Text(
                  'No ingredients available',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  String _getIngredientIconPath(String ingredient) {
    switch (ingredient.toLowerCase()) {
      case 'beef':
        return 'assets/icons/beef.svg';
      case 'lettuce':
        return 'assets/icons/lettuce.svg';
      case 'tomato':
        return 'assets/icons/tomato.svg';
      case 'cheese':
        return 'assets/icons/cheese.svg';
      case 'mozzarella':
        return 'assets/icons/cheese.svg';
      case 'tomato sauce':
        return 'assets/icons/tomato.svg';
      case 'basil':
        return 'assets/icons/lettuce.svg';
      case 'chicken':
        return 'assets/icons/chicken.svg';
      case 'flour':
        return 'assets/icons/flour.svg';
      case 'herbs':
        return 'assets/icons/herbs.svg';
      case 'parmesan':
        return 'assets/icons/cheese.svg';
      case 'croutons':
        return 'assets/icons/croutons.svg';
      case 'pasta':
        return 'assets/icons/pasta.svg';
      case 'shrimp':
        return 'assets/icons/shrimp.svg';
      case 'squid':
        return 'assets/icons/squid.svg';
      case 'salmon':
        return 'assets/icons/salmon.svg';
      case 'lemon':
        return 'assets/icons/lemon.svg';
      case 'olive oil':
        return 'assets/icons/oliveoil.svg';
      case 'spices':
        return 'assets/icons/spices.svg';
      default:
        return 'assets/icons/default.svg';
    }
  }
}
