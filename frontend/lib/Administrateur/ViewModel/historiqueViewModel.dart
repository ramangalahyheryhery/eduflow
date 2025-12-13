import 'package:flutter/material.dart';

class HistoriqueViewModel extends ChangeNotifier {
  // Historique initial (statique)
  final List<Map<String, dynamic>> _historique = [
    {
      "filename": "syllabus_2025.pdf",
      "date": "2025-12-01",
      "status": "Analysé",
      "result": {
        "score": 85,
        "summary": "Résumé du syllabus 2025",
        "alerts": ["Chapitre 2 à revoir"],
        "suggestions": ["Exercices pratiques supplémentaires"]
      }
    },
    {
      "filename": "syllabus_2024.pdf",
      "date": "2024-12-01",
      "status": "Analysé",
      "result": {
        "score": 78,
        "summary": "Résumé du syllabus 2024",
        "alerts": ["Chapitre 3 faible"],
        "suggestions": ["Revoir Module 2"]
      }
    },
    {
      "filename": "syllabus_2023.pdf",
      "date": "2023-12-01",
      "status": "Analysé",
      "result": {
        "score": 82,
        "summary": "Résumé du syllabus 2023",
        "alerts": ["Chapitre 1 faible"],
        "suggestions": ["Faire plus d'exercices"]
      }
    }
  ];

  List<Map<String, dynamic>> get historique => _historique;

  // ➕ Ajouter un fichier unique (analyse IA)
  void addFile(Map<String, dynamic> newFile) {
    _historique.insert(0, newFile);
    notifyListeners();
  }

  // ➕ Ajouter plusieurs fichiers (rare mais possible)
  void addAIHistory(List<Map<String, dynamic>> newFiles) {
    for (var file in newFiles.reversed) {
      _historique.insert(0, file);
    }
    notifyListeners();
  }

  // 🔁 Mettre à jour le statut d’un fichier
  void updateStatus(String filename, String newStatus) {
    int index = _historique.indexWhere((f) => f["filename"] == filename);
    if (index != -1) {
      _historique[index]["status"] = newStatus;
      notifyListeners();
    }
  }

  // 🔍 Récupérer les détails d’un fichier pour ResultView
  Map<String, dynamic>? getFileDetails(String filename) {
    final file = _historique.firstWhere(
          (f) => f['filename'] == filename,
      orElse: () => {},
    );

    return file.isNotEmpty ? file : null;
  }

  // 🔵 Renvoie la dernière analyse effectuée
  Map<String, dynamic>? get lastFile =>
      _historique.isNotEmpty ? _historique.first : null;
}
