import 'package:flutter/material.dart';
import '../models/livre.dart';

class LivreCard extends StatelessWidget {
  final Livre livre;
  final VoidCallback onTap;

  const LivreCard({super.key, required this.livre, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: Container(
          width: 45,
          color: livre.couleur,
          child: const Icon(Icons.menu_book, color: Colors.white),
        ),
        title: Text(livre.titre),
        subtitle: Text('${livre.auteur} - ${livre.genre}'),
        trailing: Text('${livre.note} / 5'),
      ),
    );
  }
}