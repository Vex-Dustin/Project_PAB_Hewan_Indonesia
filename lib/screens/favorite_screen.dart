import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/animal_provider.dart';
import '../providers/favorite_provider.dart';
import '../widgets/empty_state.dart';
import '../widgets/favorite_note_card.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final animalProvider = context.watch<AnimalProvider>();
    final favProvider = context.watch<FavoriteProvider>();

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
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
              itemCount: favAnimals.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: FavoriteNoteCard(animal: favAnimals[index]),
                );
              },
            ),
    );
  }
}
