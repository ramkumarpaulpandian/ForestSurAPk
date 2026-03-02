import 'package:flutter/material.dart';
import '../data/forests.dart';
import '../models/forest.dart';
import 'map_screen.dart';

class ForestListScreen extends StatelessWidget {
  const ForestListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Forest')),
      body: ListView.builder(
        itemCount: forests.length,
        itemBuilder: (context, index) {
          final Forest forest = forests[index];

          return Card(
            margin: const EdgeInsets.all(12),
            child: ListTile(
              leading: const Icon(Icons.park),
              title: Text(forest.name),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MapScreen(forest: forest),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
