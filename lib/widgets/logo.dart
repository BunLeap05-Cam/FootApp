import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double size;

  const AppLogo({super.key, this.size = 200});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: const Color(0xFFEF8933), // Brand Orange
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Image.network(
            // Use the specific 3D burger box illustration from your assets
            'https://i.ibb.co/3Y8p8mX/foodgo-logo-illustration.png', 
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => 
                const Icon(Icons.fastfood, size: 80, color: Colors.white),
          ),
        ),
      ),
    );
  }
}