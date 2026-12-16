import 'package:fauna_dex/providers/animal_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AnimalProvider()..loadAnimals(),
      child: const FaunaDexApp(),
    ),
  );
}

class FaunaDexApp extends StatelessWidget {
  const FaunaDexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FaunaDex Indonesia',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF2E7D32),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}
