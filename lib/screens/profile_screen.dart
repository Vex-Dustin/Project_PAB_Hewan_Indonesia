import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/animal_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/profile_header.dart';
import '../widgets/stat_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final animalProvider = context.watch<AnimalProvider>();

    final totalAnimals = animalProvider.animals.length;
    final totalCategories = animalProvider.categories.length - 1;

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
            Row(
              children: [
                StatCard(
                  label: 'Total Satwa',
                  value: '$totalAnimals',
                  icon: Icons.pets,
                  color: Colors.green,
                ),
                const SizedBox(width: 10),
                const StatCard(
                  label: 'Difavoritkan',
                  value: '0',
                  icon: Icons.favorite,
                  color: Colors.redAccent,
                ),
                const SizedBox(width: 10),
                StatCard(
                  label: 'Kategori',
                  value: '$totalCategories',
                  icon: Icons.category,
                  color: Colors.blueAccent,
                ),
              ],
            ),
            const SizedBox(height: 24),
            Card(
              child: SwitchListTile(
                secondary: Icon(
                  themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                ),
                title: const Text('Mode Gelap (Dark Mode)'),
                subtitle: const Text('Ubah tampilan aplikasi menjadi ramah mata'),
                value: themeProvider.isDarkMode,
                onChanged: themeProvider.toggleTheme,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
