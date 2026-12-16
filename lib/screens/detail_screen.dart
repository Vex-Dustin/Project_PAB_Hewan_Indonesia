import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/animal.dart';
import '../providers/favorite_provider.dart';
import '../utils/category_style.dart';
import '../widgets/animal_circle.dart';
import '../widgets/conservation_badge.dart';
import '../widgets/favorite_button.dart';
import '../widgets/info_tile.dart';
import '../widgets/note_section.dart';

class DetailScreen extends StatelessWidget {
  final Animal animal;

  const DetailScreen({super.key, required this.animal});

  @override
  Widget build(BuildContext context) {
    final style = categoryStyle(animal.category);

    return Scaffold(
      appBar: AppBar(
        title: Text(animal.name),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FavoriteButton(animalId: animal.id, size: 26),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AnimalCircle(
              animal: animal,
              size: 180,
              isHighlighted: true,
            ),
            const SizedBox(height: 16),
            Column(
              children: [
                Text(
                  animal.name,
                  style: const TextStyle(
                      fontSize: 26, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  animal.scientificName,
                  style: TextStyle(
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 12),
                ConservationBadge(status: animal.conservationStatus),
              ],
            ),
            const SizedBox(height: 24),
            Column(
              children: [
                InfoTile(
                  icon: Icons.category_outlined,
                  label: 'Kategori Satwa',
                  value: '${style.emoji} ${animal.category}',
                ),
                const SizedBox(height: 10),
                InfoTile(
                  icon: Icons.place_outlined,
                  label: 'Wilayah Endemik / Asal',
                  value: animal.origin,
                ),
                const SizedBox(height: 10),
                InfoTile(
                  icon: Icons.park_outlined,
                  label: 'Habitat Alami',
                  value: animal.habitat,
                ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Deskripsi',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    animal.description,
                    style: const TextStyle(fontSize: 15, height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: style.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: style.color.withValues(alpha: 0.4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.lightbulb_outline, color: style.color),
                      const SizedBox(width: 8),
                      Text(
                        'Tahukah Kamu? (Fun Fact)',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: style.color,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    animal.funFact,
                    style: const TextStyle(fontSize: 14, height: 1.4),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _NoteArea(animal: animal),
          ],
        ),
      ),
    );
  }
}

/// Catatan hanya bisa ditulis untuk satwa yang sudah difavoritkan.
class _NoteArea extends StatelessWidget {
  final Animal animal;

  const _NoteArea({required this.animal});

  @override
  Widget build(BuildContext context) {
    final isFav = context.select<FavoriteProvider, bool>(
      (f) => f.isFavorite(animal.id),
    );

    if (isFav) {
      return SizedBox(
        width: double.infinity,
        child: NoteSection(animal: animal),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(Icons.lock_outline, color: Colors.grey.shade600),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Favoritkan satwa ini (ikon hati di kanan atas) untuk menulis kesanmu saat menemukannya.',
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ),
        ],
      ),
    );
  }
}
