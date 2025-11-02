import '../models/extra_item.dart';
import '../models/food_item.dart';

class MockData {
  static List<FoodItem> getFoodItems() {
    return [
      FoodItem(
        id: '1',
        name: 'Classic Beef Burger',
        description:
            'Burger sapi premium dengan selada segar, tomat, bawang, dan saus spesial kami.',
        price: 45000,
        rating: 4.8,
        imageUrl: 'assets/images/burger.png',
        ingredients: ['Beef', 'Lettuce', 'Tomato', 'Cheese'],
        sizeOptions: {'Small': 0, 'Medium': 5000, 'Large': 10000},
        extras: [
          ExtraItem(id: 'e1', name: 'Extra Cheese', price: 3000),
          ExtraItem(id: 'e2', name: 'Bacon', price: 5000),
          ExtraItem(id: 'e3', name: 'Avocado', price: 4000),
        ],
      ),
      FoodItem(
        id: '2',
        name: 'Margherita Pizza',
        description:
            'Pizza Italia klasik dengan mozzarella segar, saus tomat, dan daun basil.',
        price: 85000,
        rating: 4.5,
        imageUrl: 'assets/images/pizza.png',
        ingredients: ['Mozzarella', 'Tomato', 'Basil', 'Flour'],
        sizeOptions: {'Medium': 0, 'Large': 15000, 'Extra Large': 25000},
        extras: [
          ExtraItem(id: 'e4', name: 'Extra Mozzarella', price: 7000),
          ExtraItem(id: 'e5', name: 'Mushrooms', price: 5000),
          ExtraItem(id: 'e6', name: 'Olives', price: 4000),
        ],
      ),
      FoodItem(
        id: '3',
        name: 'Crispy Chicken',
        description:
            'Potongan ayam goreng renyah dibumbui dengan rempah rahasia.',
        price: 35000,
        rating: 4.6,
        imageUrl: 'assets/images/chicken.png',
        ingredients: ['Chicken', 'Flour', 'Spices', 'Herbs'],
        sizeOptions: {'3 pcs': 0, '5 pcs': 12000, '8 pcs': 20000},
        extras: [
          ExtraItem(id: 'e7', name: 'French Fries', price: 10000),
          ExtraItem(id: 'e8', name: 'Coleslaw', price: 5000),
          ExtraItem(id: 'e9', name: 'Spicy Sauce', price: 2000),
        ],
      ),
      FoodItem(
        id: '4',
        name: 'Caesar Salad',
        description:
            'Salad segar dengan selada romaine, crouton, keju parmesan, dan saus caesar.',
        price: 42000,
        rating: 4.3,
        imageUrl: 'assets/images/salad.png',
        ingredients: ['Lettuce', 'Parmesan', 'Croutons', 'Chicken'],
        sizeOptions: {'Regular': 0, 'Large': 8000},
        extras: [
          ExtraItem(id: 'e10', name: 'Extra Chicken', price: 10000),
          ExtraItem(id: 'e11', name: 'Boiled Egg', price: 5000),
          ExtraItem(id: 'e12', name: 'Anchovies', price: 4000),
        ],
      ),
      FoodItem(
        id: '5',
        name: 'Seafood Pasta',
        description: 'Pasta dengan campuran udang, cumi, dan kerang segar.',
        price: 75000,
        rating: 4.7,
        imageUrl: 'assets/images/pasta.png',
        ingredients: ['Pasta', 'Shrimp', 'Squid', 'Tomato'],
        sizeOptions: {'Regular': 0, 'Large': 15000},
        extras: [
          ExtraItem(id: 'e13', name: 'Extra Garlic', price: 2000),
          ExtraItem(id: 'e14', name: 'Chili Flakes', price: 1000),
          ExtraItem(id: 'e15', name: 'Parmesan', price: 5000),
        ],
      ),
      FoodItem(
        id: '6',
        name: 'Grilled Salmon',
        description:
            'Ikan salmon panggang disajikan dengan lemon dan bumbu herbs.',
        price: 120000,
        rating: 4.9,
        imageUrl: 'assets/images/salmon.png',
        ingredients: ['Salmon', 'Lemon', 'Herbs', 'Olive Oil'],
        sizeOptions: {'150g': 0, '200g': 20000, '250g': 35000},
        extras: [
          ExtraItem(id: 'e16', name: 'Mashed Potato', price: 15000),
          ExtraItem(id: 'e17', name: 'Asparagus', price: 12000),
          ExtraItem(id: 'e18', name: 'Lemon Butter', price: 5000),
        ],
      ),
    ];
  }
}
