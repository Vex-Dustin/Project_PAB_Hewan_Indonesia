import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/animal_provider.dart';
import '../providers/favorite_provider.dart';
import '../screens/detail_screen.dart';
import '../widgets/animal_circle.dart';
import '../widgets/empty_state.dart';
import '../widgets/favorite_button.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final animalProvider = context.watch<AnimalProvider>();
    final favProvider = context.watch<FavoriteProvider>();

    // Ambil semua satwa, lalu sisakan yang ada di daftar favorit.
    final favAnimals = animalProvider.animals
        .where((a) => favProvider.isFavorite(a.id))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Satwa Favorit (${favAnimals.length})',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: favAnimals.isEmpty
          ? const EmptyState(
              icon: Icons.favorite_border_rounded,
              title: 'Belum Ada Satwa Favorit',
              subtitle:
                  'Ketuk ikon hati pada kartu atau halaman detail satwa untuk menyimpannya di sini.',
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: favAnimals.length,
              itemBuilder: (context, index) {
                final animal = favAnimals[index];
                return Card(
                  child: ListTile(
                    leading: AnimalCircle(animal: animal, size: 52),
                    title: Text(
                      animal.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(animal.scientificName),
                    trailing: FavoriteButton(animalId: animal.id),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(animal: animal),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
