import 'package:flutter/material.dart';

class ProductDetailScreen extends StatelessWidget {
  static const routeName = '/product-detail';
  final Map<String, dynamic>? product;

  const ProductDetailScreen({super.key, this.product});

  static const _orange = Color(0xFFEF8933);
  static const _bgWhite = Color(0xFFF9F9F9);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Food Detail",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const CircleAvatar(
              backgroundColor: _bgWhite,
              child: Icon(Icons.favorite, color: Colors.black, size: 20),
            ),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Large Product Image
                  Center(
                    child: Image.network(
                      "data:image/jpeg;base64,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",
                      height: 280,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 2. Title and Price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Text(
                          "Double Truffle Burger",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        "\$18.50",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: _orange,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // 3. Rating and Time
                  Row(
                    children: [
                      const Icon(Icons.star, color: _orange, size: 20),
                      const SizedBox(width: 4),
                      const Text(
                        "4.9",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "(120+ Reviews)",
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                      const SizedBox(width: 16),
                      const Icon(
                        Icons.access_time,
                        color: Colors.grey,
                        size: 20,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "20-30 min",
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // 4. Description
                  const Text(
                    "Description",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Premium Wagyu beef patty double-stacked with melted aged swiss cheese, sautéed wild mushrooms, and our signature black truffle aioli on a toasted artisan brioche bun. Served with a side of hand-cut fries.",
                    style: TextStyle(color: Colors.grey.shade600, height: 1.5),
                  ),
                  const SizedBox(height: 24),

                  // 5. Nutritional Tags
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildInfoTag(Icons.eco, "ORGANIC"),
                      _buildInfoTag(Icons.restaurant, "650 CAL"),
                      _buildInfoTag(Icons.egg, "PROTEIN"),
                      _buildInfoTag(Icons.local_fire_department, "SPICY"),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // 6. Reviews Section
                  const Text(
                    "Reviews",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),
                  _buildReviewStats(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          // 7. Bottom Action Bar
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildInfoTag(IconData icon, String label) {
    return Container(
      width: 75,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: _bgWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        children: [
          Icon(icon, color: _orange, size: 20),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewStats() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            const Text(
              "4.9",
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            Row(
              children: List.generate(
                5,
                (i) => const Icon(Icons.star, color: _orange, size: 16),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              "120 reviews",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
        const SizedBox(width: 40),
        Expanded(
          child: Column(
            children: [
              _buildRatingLine("5", 0.9),
              _buildRatingLine("4", 0.08),
              _buildRatingLine("3", 0.02),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRatingLine(String label, double progress) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          const SizedBox(width: 8),
          Expanded(
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey.shade200,
              color: _orange,
              minHeight: 6,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            "${(progress * 100).toInt()}%",
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: _bgWhite,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Icon(Icons.remove, size: 20),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    "1",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                Icon(Icons.add, size: 20),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(
                Icons.shopping_basket_outlined,
                color: Colors.white,
              ),
              label: const Text(
                "Add to Cart",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _orange,
                minimumSize: Size(0, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
