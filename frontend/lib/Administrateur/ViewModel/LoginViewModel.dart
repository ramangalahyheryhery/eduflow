import 'package:flutter/cupertino.dart';

import '../Model/LoginModel.dart';

class LoginViewModel extends ChangeNotifier{
  String errorMessage = "";

  bool loginVerif(String email , String password){
    if (email == LoginModel.defaultAdmin.email && password == LoginModel.defaultAdmin.password){
      errorMessage = '';
      notifyListeners();
      return true;
    } else {
      errorMessage = "Identifiants non reconnu";
      notifyListeners();
      return false;
    }
  }
}
