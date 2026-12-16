import 'package:flutter/material.dart';
import '../widgets/profile_header.dart';
import '../widgets/stat_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profil Penjelajah',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ProfileHeader(
              name: 'Penjelajah',
              bio: 'Pecinta satwa liar dan kelestarian alam Indonesia.',
              avatarEmoji: '🦅',
              onEdit: () {},
            ),
            const SizedBox(height: 24),
            const Row(
              children: [
                StatCard(
                  label: 'Total Satwa',
                  value: '5',
                  icon: Icons.pets,
                  color: Colors.green,
                ),
                SizedBox(width: 10),
                StatCard(
                  label: 'Difavoritkan',
                  value: '0',
                  icon: Icons.favorite,
                  color: Colors.redAccent,
                ),
                SizedBox(width: 10),
                StatCard(
                  label: 'Kategori',
                  value: '3',
                  icon: Icons.category,
                  color: Colors.blueAccent,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
