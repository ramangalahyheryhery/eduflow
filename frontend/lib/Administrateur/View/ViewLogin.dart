import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../ViewModel/LoginViewModel.dart';


class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isLoading = false;

  // Palette EduFlow
  static const Color kPrimaryBlue = Color(0xFF2563EB);
  static const Color kPrimaryIndigo = Color(0xFF4F46E5);
  static const Color kBgTop = Color(0xFFF8FAFC);
  static const Color kBgMiddle = Color(0x4DEFF6FF);
  static const Color kBgBottom = Color(0x66EEF2FF);
  static const Color kTextTitle = Color(0xFF1E293B);
  static const Color kTextBody = Color(0xFF475569);
  static const Color kTextMuted = Color(0xFF64748B);
  static const Color kErrorRed = Color(0xFFEF4444);

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    setState(() => isLoading = true);

    final viewModel = Provider.of<LoginViewModel>(context, listen: false);
    final email = emailController.text.trim().toLowerCase();
    final password = passwordController.text.trim();

    final isValid = viewModel.loginVerif(email, password);

    await Future.delayed(const Duration(milliseconds: 500));

    if (isValid && mounted) {
      Navigator.pushReplacementNamed(context, '/upload');
    }

    if (mounted) setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LoginViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [kBgTop, kBgMiddle, kBgBottom],
              ),
            ),
            child: Center(
              child: SingleChildScrollView(
                child: Container(
                  width: 380,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x0D020617),
                        blurRadius: 26,
                        offset: Offset(0, 18),
                      ),
                    ],
                    border: Border.all(color: const Color(0x99E2E8F0)),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Logo + cercle gradient
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [kPrimaryBlue, kPrimaryIndigo],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x402563EB),
                              blurRadius: 22,
                              offset: Offset(0, 12),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.school_rounded,
                          size: 40,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'EduFlow Admin',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: kTextTitle,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Connectez-vous à votre espace',
                        style: TextStyle(
                          fontSize: 14,
                          color: kTextBody,
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Email
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Email',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: kTextTitle,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          hintText: 'admin@gmail.com',
                          hintStyle: TextStyle(fontSize: 13, color: kTextMuted),
                          prefixIcon: Icon(Icons.email_outlined, color: kTextMuted),
                          filled: true,
                          fillColor: const Color(0xFFF1F5F9),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 14),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Mot de passe
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Mot de passe',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: kTextTitle,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: '••••••',
                          hintStyle: TextStyle(fontSize: 13, color: kTextMuted),
                          prefixIcon: Icon(Icons.lock_outline, color: kTextMuted),
                          filled: true,
                          fillColor: const Color(0xFFF1F5F9),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 14),
                        ),
                      ),

                      // Message d'erreur
                      if (viewModel.errorMessage.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: kErrorRed.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: kErrorRed.withOpacity(0.3)),
                          ),
                          child: Text(
                            viewModel.errorMessage,
                            style: TextStyle(
                              fontSize: 12,
                              color: kErrorRed,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],

                      const SizedBox(height: 12),

                      // Mot de passe oublié
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          child: Text(
                            'Mot de passe oublié ?',
                            style: TextStyle(fontSize: 12, color: kTextMuted),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Bouton connexion
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: isLoading ? null : _handleLogin,
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(22),
                            ),
                            elevation: 0,
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                          ),
                          child: Ink(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: isLoading
                                    ? [kTextMuted, kTextMuted]
                                    : [kPrimaryBlue, kPrimaryIndigo],
                              ),
                              borderRadius: BorderRadius.all(Radius.circular(22)),
                            ),
                            child: Container(
                              alignment: Alignment.center,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              child: isLoading
                                  ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              )
                                  : Text(
                                'Se connecter',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),
                      Text(
                        'Accès réservé aux administrateurs EduFlow.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 11, color: kTextMuted),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
