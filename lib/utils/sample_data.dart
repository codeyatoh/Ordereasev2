class MenuItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String image;
  final String category;
  final bool isFavorite;

  MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.category,
    this.isFavorite = false,
  });

  MenuItem copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? image,
    String? category,
    bool? isFavorite,
  }) {
    return MenuItem(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      image: image ?? this.image,
      category: category ?? this.category,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

final List<String> categories = [
  'All',
  'Coffee',
  'Tea',
  'Pastries',
  'Breakfast',
  'Snacks',
];

final List<MenuItem> menuItems = [
  MenuItem(
    id: '1',
    name: 'Caramel Macchiato',
    description:
        'Espresso combined with vanilla-flavored syrup, milk and caramel drizzle.',
    price: 165.00,
    image: 'assets/images/caramel_macchiato.png',
    category: 'Coffee',
    isFavorite: true,
  ),
  MenuItem(
    id: '2',
    name: 'Iced Americano',
    description:
        'Espresso shots topped with cold water to produce a light layer of crema.',
    price: 140.00,
    image: 'assets/images/iced_americano.png',
    category: 'Coffee',
  ),
  MenuItem(
    id: '3',
    name: 'Matcha Latte',
    description:
        'Smooth and creamy matcha sweetened just right and served with steamed milk.',
    price: 175.00,
    image: 'assets/images/matcha_latte.png',
    category: 'Tea',
    isFavorite: true,
  ),
  MenuItem(
    id: '4',
    name: 'Chocolate Croissant',
    description: 'Buttery, flaky croissant filled with rich chocolate.',
    price: 95.00,
    image: 'assets/images/chocolate_croissant.png',
    category: 'Pastries',
  ),
  MenuItem(
    id: '5',
    name: 'Avocado Toast',
    description:
        'Sourdough bread topped with smashed avocado, cherry tomatoes, and poached egg.',
    price: 220.00,
    image: 'assets/images/avocado_toast.png',
    category: 'Breakfast',
  ),
  MenuItem(
    id: '6',
    name: 'Blueberry Muffin',
    description: 'Soft and moist muffin bursting with fresh blueberries.',
    price: 85.00,
    image: 'assets/images/blueberry_muffin.png',
    category: 'Pastries',
  ),
  MenuItem(
    id: '7',
    name: 'Cappuccino',
    description:
        'Dark, rich espresso lies in wait under a smoothed and stretched layer of thick milk foam.',
    price: 150.00,
    image: 'assets/images/cappuccino.png',
    category: 'Coffee',
  ),
  MenuItem(
    id: '8',
    name: 'Classic Cheeseburger',
    description:
        'Juicy beef patty with cheddar cheese, lettuce, tomato, and house sauce.',
    price: 250.00,
    image:
        'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=800&q=80',
    category: 'Snacks',
  ),
];

final List<MenuItem> popularItems = [
  menuItems[0], // Caramel Macchiato
  menuItems[2], // Matcha Latte
  menuItems[4], // Avocado Toast
];
