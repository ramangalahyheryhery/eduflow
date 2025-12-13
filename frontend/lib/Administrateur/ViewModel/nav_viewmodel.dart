import 'package:flutter/foundation.dart';

class NavViewModel extends ChangeNotifier {
  // Index de l’onglet courant : 0 = Upload, 1 = Résultat, 2 = Historique
  int _index = 0;

  int get index => _index;

  // Change l’onglet et notifie la vue
  void changeIndex(int newIndex) {
    if (newIndex == _index) return;
    _index = newIndex;
    notifyListeners();
  }
}
