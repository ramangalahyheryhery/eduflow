import 'dart:io';

class ApiService {
  // Simule l'envoi du PDF et l'analyse IA
  Future<String> uploadPDF(File file) async {
    await Future.delayed(const Duration(seconds: 1));
    // JSON simulé renvoyé par l'IA
    return '{"score": 85, "parcours": "Math", "sous_parcours": "Algèbre", "niveau": "Avancé", "recommandation": "Lire Chapitre 3"}';
  }
}
