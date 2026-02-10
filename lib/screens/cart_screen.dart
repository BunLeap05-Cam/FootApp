import 'package:flutter/material.dart';
import '../services/cart_service.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: [
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: cartService.items,
              builder: (context, List items, _) {
                if (items.isEmpty) {
                  return const Center(child: Text('Cart is empty'));
                }
                return ListView.separated(
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (context, index) {
                    final p = items[index];
                    return ListTile(
                      leading: SizedBox(
                        width: 56,
                        child: Image.network(p.imageUrl, fit: BoxFit.cover),
                      ),
                      title: Text(p.title),
                      subtitle: Text('\$${p.price.toStringAsFixed(2)}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => cartService.remove(p),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          ValueListenableBuilder(
            valueListenable: cartService.items,
            builder: (context, List items, _) {
              final total = cartService.total;
              return Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '\$${total.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: items.isEmpty
                          ? null
                          : () {
                              // placeholder checkout
                              cartService.clear();
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Order placed')),
                              );
                            },
                      child: const Text('Checkout'),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
