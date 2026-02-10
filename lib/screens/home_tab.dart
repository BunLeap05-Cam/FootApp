import 'package:flutter/material.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 25,
                      backgroundColor: Color(0xFFFDE7D2),
                      child: Icon(Icons.person, color: Colors.orange),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Deliver to", style: TextStyle(color: Colors.grey, fontSize: 12)),
                        Row(
                          children: const [ // Keep const here OR remove and add to children
                            Text("Hi, Alex", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                            Icon(Icons.keyboard_arrow_down, color: Color(0xFFEF8933)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.shopping_bag_outlined, color: Colors.white, size: 24),
                )
              ],
            ),
            const SizedBox(height: 25),
            TextField(
              decoration: InputDecoration(
                hintText: "Search for pizza, burgers, or sushi",
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Featured Deals", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                TextButton(onPressed: () {}, child: const Text("See all", style: TextStyle(color: Color(0xFFEF8933)))),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 180,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  // Using NetworkImage temporarily to avoid Asset Errors while you test
                  _buildDealCard("50% Off Pizza", "FLASH SALE", Colors.orange, 'https://images.unsplash.com/photo-1513104890138-7c749659a591?q=80&w=400'),
                  const SizedBox(width: 15),
                  _buildDealCard("Free Burger", "POPULAR", Colors.green, 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?q=80&w=400'),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text("Categories", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 2.2,
              mainAxisSpacing: 15,
              crossAxisSpacing: 15,
              children: [
                _categoryItem("Pizza", "24 Places", Icons.local_pizza_outlined),
                _categoryItem("Burgers", "18 Places", Icons.lunch_dining_outlined),
                _categoryItem("Sushi", "12 Places", Icons.set_meal_outlined),
                _categoryItem("Desserts", "30 Places", Icons.icecream_outlined),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDealCard(String title, String badge, Color badgeColor, String imgUrl) {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(imgUrl), // Swapped to NetworkImage for immediate testing
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: Colors.black26)),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: badgeColor, borderRadius: BorderRadius.circular(8)),
                  child: Text(badge, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                ),
                const Spacer(),
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                const Text("Limited time offer", style: TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _categoryItem(String name, String count, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white, 
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))
        ]
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: const Color(0xFFFDE7D2), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: Colors.orange),
          ),
          const SizedBox(width: 10),
          Flexible( // Prevents text overflow
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis),
                Text(count, style: const TextStyle(color: Colors.grey, fontSize: 10)),
              ],
            ),
          )
        ],
      ),
    );
  }
}