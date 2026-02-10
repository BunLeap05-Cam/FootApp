class Product {
  final String id;
  final String title;
  final String description;
  final double price;
  final String imageUrl;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
  });
}

// Sample products with network images (Unsplash).
final List<Product> sampleProducts = [
  Product(
    id: '1',
    title: 'Margherita Pizza',
    description: 'Classic cheese & tomato pizza with fresh basil.',
    price: 8.99,
    imageUrl:
        "https://images.unsplash.com/photo-1548365328-9f6b2b8a4b9f?auto=format&fit=crop&w=800&q=80",
  ),
  Product(
    id: '2',
    title: 'Avocado Salad',
    description: 'Fresh greens with avocado, cherry tomatoes, and lime.',
    price: 6.50,
    imageUrl:
        "https://images.unsplash.com/photo-1559628233-ef5c90f3c1f9?auto=format&fit=crop&w=800&q=80",
  ),
  Product(
    id: '3',
    title: 'Sushi Platter',
    description: 'Assorted sushi made with fresh fish and rice.',
    price: 14.25,
    imageUrl:
        "https://images.unsplash.com/photo-1546069901-eacef0df6022?auto=format&fit=crop&w=800&q=80",
  ),
  Product(
    id: '4',
    title: 'Chocolate Cake',
    description: 'Rich chocolate cake slice with berries.',
    price: 4.75,
    imageUrl:
        "https://images.unsplash.com/photo-1543332164-7e1b3b9b6b5f?auto=format&fit=crop&w=800&q=80",
  ),
  Product(
    id: '5',
    title: 'Burger Deluxe',
    description: 'Juicy beef patty with cheese and special sauce.',
    price: 9.50,
    imageUrl:
        "https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=800&q=80",
  ),
];
