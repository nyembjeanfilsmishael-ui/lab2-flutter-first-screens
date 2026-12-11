import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> personalItems = [
      'Mishael — Computer Science Student',
      'Contact : +237 600 000 000',
      'Objectif : Mobile & Software Development',
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My Personal List'),
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: personalItems.length,
          itemBuilder: (context, index) {
            return Card(
              child: ListTile(
                leading: const Icon(Icons.person),
                title: Text(personalItems[index]),
              ),
            );
          },
        ),
      ),
    );
  }
}