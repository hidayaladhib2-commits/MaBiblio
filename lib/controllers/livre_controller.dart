import '../data/livres_data.dart';
import '../models/livre.dart';

/// Recherche et filtrage du catalogue.
class LivreController {
  List<String> get genres => ['All', ...livres.map((l) => l.genre).toSet()];

  List<Livre> search(String query, String genre) {
    final q = query.trim().toLowerCase();
    return livres.where((l) {
      final matchText = l.titre.toLowerCase().contains(q) ||
          l.auteur.toLowerCase().contains(q);
      return matchText && (genre == 'All' || l.genre == genre);
    }).toList();
  }
}