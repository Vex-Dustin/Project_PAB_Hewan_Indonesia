import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../models/animal.dart';
import '../utils/constants.dart';
import '../widgets/animal_card.dart';
import '../widgets/app_logo.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Animal> _animals = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAnimals();
  }

  // Membaca file JSON dari assets, lalu mengubahnya menjadi List<Animal>.
  Future<void> _loadAnimals() async {
    final raw = await rootBundle.loadString('assets/data/animals.json');
    final data = json.decode(raw) as List;
    setState(() {
      _animals = data
          .map((e) => Animal.fromJson(e as Map<String, dynamic>))
          .toList();
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const AppLogo(height: 44),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: animalGridDelegate,
        itemCount: _animals.length,
        itemBuilder: (context, index) {
          return AnimalCard(animal: _animals[index]);
        },
      ),
    );
  }
}
