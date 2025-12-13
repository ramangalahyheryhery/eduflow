class IAResult {
  final Map<String, dynamic> details; // Contient tous les champs renvoyés par l'IA
  final List<Map<String, String>> history; // Historique des fichiers analysés

  IAResult({
    required this.details,
    this.history = const [],
  });

  /// Crée un IAResult à partir d'un JSON
  factory IAResult.fromJson(Map<String, dynamic> json) {
    return IAResult(
      details: json,
      history: List<Map<String, String>>.from(json["history"] ?? []),
    );
  }

  /// --- GETTERS PRATIQUES POUR L'UI (OPTIONNELS MAIS UTILES) ---

  /// Score général
  int get score => details["score"] ?? 0;

  /// Résumé de l'IA
  String get summary => details["summary"] ?? "";

  /// Alertes renvoyées par l'IA
  List<String> get alerts => List<String>.from(details["alerts"] ?? []);

  /// Suggestions renvoyées par l'IA
  List<String> get suggestions => List<String>.from(details["suggestions"] ?? []);
}
