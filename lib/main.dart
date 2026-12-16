import 'package:flutter/material.dart';

void main() {
  runApp(const FaunaDexApp());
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
      home: const Scaffold(
        body: Center(child: Text('FaunaDex Indonesia')),
      ),
    );
  }
}
