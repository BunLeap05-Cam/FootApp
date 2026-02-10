import 'package:flutter/material.dart';
import 'home_tab.dart'; // Correct your import path
import 'cart_screen.dart';
import 'product_screen.dart';
import 'profile_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;
  static const _orange = Color(0xFFEF8933);

  // Define the screens in a list for cleaner access
  final List<Widget> _screens = [
    const HomeTab(),        // Index 0
    const ProductScreen(),  // Index 1 (Explore)
    const CartScreen(),     // Index 2 (Orders/Cart)
    const ProfileScreen(),  // Index 3 (Profile)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      // Use the _screens list here
      body: IndexedStack(
        index: _index,
        children: _screens, 
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Action for the central button (e.g., Quick Add)
        },
        backgroundColor: _orange,
        shape: const CircleBorder(),
        elevation: 4,
        child: const Icon(Icons.add, size: 35, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 10,
        color: Colors.white,
        padding: EdgeInsets.zero, // Important for layout alignment
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home_filled, "Home", 0),
              _buildNavItem(Icons.explore_outlined, "Explore", 1),
              const SizedBox(width: 40), // Empty space for FAB notch
              _buildNavItem(Icons.receipt_long_outlined, "Cart", 2),
              _buildNavItem(Icons.person_outline, "Profile", 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int i) {
    bool active = _index == i;
    return InkWell( // Using InkWell for a better tap ripple effect
      onTap: () => setState(() => _index = i),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: active ? _orange : Colors.grey),
          Text(
            label, 
            style: TextStyle(
              color: active ? _orange : Colors.grey, 
              fontSize: 10,
              fontWeight: active ? FontWeight.bold : FontWeight.normal,
            )
          ),
        ],
      ),
    );
  }
}