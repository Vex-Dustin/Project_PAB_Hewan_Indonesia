import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/animal_provider.dart';
import '../utils/constants.dart';
import '../widgets/animal_card.dart';
import '../widgets/app_logo.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const AppLogo(height: 44),
      ),
      // Data sekarang diambil dari AnimalProvider, bukan dibaca di halaman ini.
      body: Consumer<AnimalProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final list = provider.animals;

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: animalGridDelegate,
            itemCount: list.length,
            itemBuilder: (context, index) {
              return AnimalCard(animal: list[index]);
            },
          );
        },
      ),
    );
  }
}
