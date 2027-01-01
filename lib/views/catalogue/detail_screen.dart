import 'package:flutter/material.dart';
import '../../models/livre.dart';

class DetailScreen extends StatelessWidget {
  final Livre livre;

  const DetailScreen({super.key, required this.livre});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(livre.titre)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 140,
              height: 200,
              color: livre.couleur,
              child: const Icon(Icons.menu_book, size: 70, color: Colors.white),
            ),
            const SizedBox(height: 20),
            Text(livre.titre, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text('${livre.auteur} (${livre.annee})'),
            Text('${livre.genre} - ${livre.note} / 5'),
          ],
        ),
      ),
    );
  }
}