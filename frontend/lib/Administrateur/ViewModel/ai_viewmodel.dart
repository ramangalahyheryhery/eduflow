import 'package:flutter/cupertino.dart';
import '../Model/ai_result_model.dart';
import 'historiqueViewModel.dart';

class AIViewModel extends ChangeNotifier {
  IAResult? iaResult; // Résultat actuel (nouveau ou historique)
  bool isLoading = false;

  /// Analyse un PDF et enregistre l'analyse + historique
  Future<void> analyzePDF(String filePath, HistoriqueViewModel historiqueVM) async {
    isLoading = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 1)); // simulation IA

      // 🔹 Résultat simulé de l'IA
      final resultMap = {
        "filename": filePath.split('/').last,
        "score": 90,
        "summary": "PDF analysé avec succès.",
        "alerts": ["Chapitre 3 incomplet"],
        "suggestions": ["Ajouter une section sur les objectifs pédagogiques"],
        "motClef": ["gestion", "finance"] // Champ supplémentaire
      };

      // 🔹 Mettre le résultat dans iaResult
      iaResult = IAResult(details: resultMap);

      // 🔹 Ajouter à l'historique
      historiqueVM.addAIHistory([resultMap]);

    } catch (e) {
      print("Erreur analyse PDF : $e");
      iaResult = null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /// Charger un résultat depuis l'historique (pour ResultView)
  void loadFromHistory(Map<String, dynamic> file) {
    iaResult = IAResult(details: file);
    notifyListeners();
  }
}
