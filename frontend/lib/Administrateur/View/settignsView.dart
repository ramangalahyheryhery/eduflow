import 'package:flutter/material.dart';

import '../widget/eduflow_appbar.dart';


class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: const EduFlowAppBar(
        title: 'EduFlow Admin',
        subtitle: 'Paramètres du compte',
        showBack: true,
      ),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16),
            Text(
              'Paramètres',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1E293B),
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Gérez les informations de votre profil et les préférences de l’application.',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF64748B),
              ),
            ),
            // Tu pourras ajouter ici des ListTile pour langue, thème, etc.
          ],
        ),
      ),
    );
  }
}
