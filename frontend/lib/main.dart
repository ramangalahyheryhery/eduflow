import 'package:eduflow/Administrateur/ViewModel/LoginViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'Administrateur/View/UploadView.dart';
import 'Administrateur/View/ViewLogin.dart';
import 'Administrateur/View/result_view.dart';
import 'Administrateur/View/HistoriqueView.dart';

import 'Administrateur/ViewModel/ai_viewmodel.dart';
import 'Administrateur/ViewModel/historiqueViewModel.dart';
import 'Administrateur/ViewModel/nav_viewmodel.dart';
import 'Administrateur/ViewModel/pdf_viewmodel.dart';


void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginViewModel()),
        ChangeNotifierProvider(create: (_) => AIViewModel()),
        ChangeNotifierProvider(create: (_) => PDFViewModel()),
        ChangeNotifierProvider(create: (_) => HistoriqueViewModel()),
        ChangeNotifierProvider(create: (_) => NavViewModel()),

      ],
      child: const EduFlowAdminApp(),
    ),
  );
}

class EduFlowAdminApp extends StatelessWidget {
  const EduFlowAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EduFlow Admin MVP',
      theme: ThemeData(
        fontFamily: null, // system-ui
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
          primary: const Color(0xFF2563EB),
          secondary: const Color(0xFF4F46E5),
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1E293B),
          ),
          titleMedium: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1E293B),
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Color(0xFF475569),
          ),
          bodySmall: TextStyle(
            fontSize: 12,
            color: Color(0xFF64748B),
          ),
        ),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Color(0xFF1E293B),
          centerTitle: false,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          selectedItemColor: Color(0xFF2563EB),
          unselectedItemColor: Color(0xFF94A3B8),
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => LoginView(),
        '/upload': (context) => const MainNavigation(),
      },
    );
  }
}

class MainNavigation extends StatelessWidget {
  const MainNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final navVM = Provider.of<NavViewModel>(context);

    final List<Widget> pages = [
      const UploadView(),
      const ResultView(),
      const HistoriqueView(),
    ];

    return Scaffold(
      body: pages[navVM.index],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Color(0x14020617),
              blurRadius: 18,
              offset: Offset(0, -6),
            ),
          ],
        ),
        padding: const EdgeInsets.only(top: 6, bottom: 6),
        child: BottomNavigationBar(
          currentIndex: navVM.index,
          onTap: (i) => navVM.changeIndex(i),
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedFontSize: 11,
          unselectedFontSize: 11,
          items: [
            _buildItem(
              index: 0,
              current: navVM.index,
              icon: Icons.upload_file,
              label: 'Upload',
            ),
            _buildItem(
              index: 1,
              current: navVM.index,
              icon: Icons.analytics_outlined,
              label: 'Résultat',
            ),
            _buildItem(
              index: 2,
              current: navVM.index,
              icon: Icons.history,
              label: 'Historique',
            ),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildItem({
    required int index,
    required int current,
    required IconData icon,
    required String label,
  }) {
    final bool isActive = index == current;

    Widget iconWidget = Icon(
      icon,
      size: 22,
      color: isActive ? Colors.white : const Color(0xFF94A3B8),
    );

    if (isActive) {
      iconWidget = Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          gradient: const LinearGradient(
            colors: [
              Color(0xFF2563EB),
              Color(0xFF4F46E5),
            ],
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x402563EB),
              blurRadius: 18,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: Colors.white),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
      );
    }

    return BottomNavigationBarItem(
      icon: iconWidget,
      label: isActive ? '' : label,
    );
  }
}
