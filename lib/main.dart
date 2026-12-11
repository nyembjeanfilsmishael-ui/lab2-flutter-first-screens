import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Overflow Fixed'),
        ),
        body: const Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(Icons.warning, size: 32),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Ceci est un texte volontairement tres long dans un Row avec Expanded pour eviter toute erreur de debordement horizontal RenderFlex overflowed.',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}