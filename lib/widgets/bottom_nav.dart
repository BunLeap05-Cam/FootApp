import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNav({super.key, required this.currentIndex, required this.onTap});

  // Theme color from the design
  static const Color orangeTheme = Color(0xFFEF8933);

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      // This creates the curved cutout for the FloatingActionButton
      shape: const CircularNotchedRectangle(),
      notchMargin: 10,
      color: Colors.white,
      elevation: 10,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // Left Side Icons
            _buildNavItem(icon: Icons.home_filled, label: 'Home', index: 0),
            _buildNavItem(icon: Icons.explore_outlined, label: 'Explore', index: 1),
            
            // This empty space is crucial to allow room for the FAB notch
            const SizedBox(width: 40), 

            // Right Side Icons
            _buildNavItem(icon: Icons.receipt_long_outlined, label: 'Orders', index: 2),
            _buildNavItem(icon: Icons.person_outline, index: 3, label: 'Profile'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({required IconData icon, required String label, required int index}) {
    final isSelected = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? orangeTheme : Colors.grey.shade400,
            size: 26,
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? orangeTheme : Colors.grey.shade400,
            ),
          ),
        ],
      ),
    );
  }
}