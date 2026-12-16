import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../models/animal.dart';

class AnimalProvider extends ChangeNotifier {
  List<Animal> _animals = [];
  Map<String, int> _numbers = {};
  bool _isLoading = true;

  List<Animal> get animals => _animals;
  bool get isLoading => _isLoading;

  /// Nomor Pokédex = urutan hewan di animals.json (mulai dari 1).
  int numberOf(String id) => _numbers[id] ?? 0;

  Future<void> loadAnimals() async {
    final raw = await rootBundle.loadString('assets/data/animals.json');
    final data = json.decode(raw) as List;
    _animals =
        data.map((e) => Animal.fromJson(e as Map<String, dynamic>)).toList();
    _numbers = {
      for (var i = 0; i < _animals.length; i++) _animals[i].id: i + 1,
    };
    _isLoading = false;
    notifyListeners();
  }
}
