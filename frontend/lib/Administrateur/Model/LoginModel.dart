class LoginModel {
 final String email;
 final String password;

 LoginModel({required this.email, required this.password});
 // Notre admin fixe
 static LoginModel defaultAdmin = LoginModel(
   email: "admin1@gmail.com",
   password: "1234",
 );

}


