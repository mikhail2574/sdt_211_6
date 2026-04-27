import 'package:flutter/material.dart';

import 'models/library_item.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Library OOP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const LibraryScreen(),
    );
  }
}

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final List<LibraryItem> items = [
    Book(title: 'Clean Code', author: 'Robert Martin', pages: 464),
    Book(title: 'Dart Basics', author: 'Anna Smith', pages: 180),
    Magazine(title: 'Science Weekly', publisher: 'Science Press', issue: 7),
  ];

  void toggleItem(int index) {
    setState(() {
      items[index].isBorrowed = !items[index].isBorrowed;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Library OOP')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];

          return ListTile(
            title: Text(item.title),
            subtitle: Text(item.info()),
            trailing: TextButton(
              onPressed: () => toggleItem(index),
              child: Text(item.isBorrowed ? 'Return' : 'Borrow'),
            ),
          );
        },
      ),
    );
  }
}
