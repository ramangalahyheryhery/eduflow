import 'dart:io';
import 'package:flutter/material.dart';

class PDFViewModel extends ChangeNotifier {
  File? selectedPDF;   // Le PDF sélectionné
  String status = "Aucun fichier sélectionné";

  // Fonction pour choisir un fichier PDF
  void setPDF(File file) {
    selectedPDF = file;
    status = "Fichier prêt à analyser : ${file.path.split('/').last}";
    notifyListeners();
  }

  // Optionnel : réinitialiser le PDF
  void clearPDF() {
    selectedPDF = null;
    status = "Aucun fichier sélectionné";
    notifyListeners();
  }
}
