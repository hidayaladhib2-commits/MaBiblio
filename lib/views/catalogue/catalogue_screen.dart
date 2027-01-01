import 'package:flutter/material.dart';
import '../../controllers/livre_controller.dart';
import '../../widgets/livre_card.dart';
import 'detail_screen.dart';

class CatalogueScreen extends StatefulWidget {
  const CatalogueScreen({super.key});

  @override
  State<CatalogueScreen> createState() => _CatalogueScreenState();
}

class _CatalogueScreenState extends State<CatalogueScreen> {
  final controller = LivreController();
  String query = '';
  String genre = 'All';

  @override
  Widget build(BuildContext context) {
    final results = controller.search(query, genre);
    return Scaffold(
      appBar: AppBar(title: const Text('Catalogue')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (value) => setState(() => query = value),
              decoration: const InputDecoration(
                hintText: 'Search by title or author',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final g in controller.genres)
                ChoiceChip(
                  label: Text(g),
                  selected: genre == g,
                  onSelected: (_) => setState(() => genre = g),
                ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: results.length,
              itemBuilder: (context, index) => LivreCard(
                livre: results[index],
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailScreen(livre: results[index]),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}