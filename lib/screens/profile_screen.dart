import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const Color orangeTheme = Color(0xFFEF8933);
  static const Color iconBgColor = Color(0xFFFFF4E9); // Soft orange for icon backgrounds

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Profile",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.black),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            
            // 1. Profile Avatar (Matching the circular illustration in photo)
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: orangeTheme.withOpacity(0.2), width: 2),
              ),
              child: const CircleAvatar(
                radius: 60,
                backgroundColor: Color(0xFFFFDAB9),
                backgroundImage: NetworkImage('https://i.pravatar.cc/300?img=12'), // Substitute with your asset
              ),
            ),
            
            const SizedBox(height: 16),
            const Text(
              'Alex Johnson',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'alex.johnson@foodgo.com',
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const Text(
              '+1 (555) 000-1234',
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),

            const SizedBox(height: 35),

            // 2. Account Settings Section
            _buildSectionHeader("Account Settings"),
            const SizedBox(height: 12),
            _buildProfileTile(Icons.history, "Order History"),
            _buildProfileTile(Icons.location_on_rounded, "Saved Addresses"),
            _buildProfileTile(Icons.payment_rounded, "Payment Methods"),

            const SizedBox(height: 25),

            // 3. Preferences Section
            _buildSectionHeader("Preferences"),
            const SizedBox(height: 12),
            _buildProfileTile(Icons.notifications_rounded, "Notifications"),
            _buildProfileTile(Icons.language_rounded, "Language"),

            const SizedBox(height: 35),

            // 4. Logout Button (Matching the pale red button in photo)
            SizedBox(
              width: double.infinity,
              height: 60,
              child: TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  backgroundColor: const Color(0xFFFFF1F1),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout_rounded, color: Colors.red),
                    SizedBox(width: 10),
                    Text(
                      'Logout',
                      style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
      ),
    );
  }

  Widget _buildProfileTile(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        // Subtle shadow for the card look
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: iconBgColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: orangeTheme, size: 22),
        ),
        title: Text(
          title, 
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
        onTap: () {},
      ),
    );
  }
}