import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../ViewModel/historiqueViewModel.dart';
import '../ViewModel/ai_viewmodel.dart';
import '../View/result_view.dart';
import '../widget/eduflow_appbar.dart';

class HistoriqueView extends StatelessWidget {
  const HistoriqueView({super.key});

  @override
  Widget build(BuildContext context) {
    final historiqueVM = Provider.of<HistoriqueViewModel>(context);
    final historique = historiqueVM.historique;

    int nbComplets = historique
        .where((f) => (f['status'] ?? '').toString().toLowerCase() == 'analysé')
        .length;
    double scoreMoyen = 0;
    if (historique.isNotEmpty) {
      final scores = historique
          .where((f) => f['score'] != null)
          .map<double>((f) => (f['score'] as num).toDouble())
          .toList();
      if (scores.isNotEmpty) {
        scoreMoyen =
            scores.reduce((a, b) => a + b) / scores.length;
      }
    }

    return Scaffold(
      extendBodyBehindAppBar: true, // pour que le gradient monte derrière l’appbar
      appBar: const EduFlowAppBar(
        title: 'EduFlow Admin',
        subtitle: 'Historique des analyses',
        showBack: false,
      ),
      body: Container(
        // fond gradient de base
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF8FAFC), // from-slate-50
              Color(0x4DEFF6FF), // via-blue-50/30
              Color(0x66EEF2FF), // to-indigo-50/40
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // HEADER type appbar figma





              // TITRE SECTION
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 8),
                      Text(
                        'Historique',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Tous vos documents analysés',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // CARTE STATS (gradient violet/bleu)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF2563EB),
                          Color(0xFF4F46E5),
                          Color(0xFF9333EA),
                        ],
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x332563EB),
                          blurRadius: 28,
                          offset: Offset(0, 16),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Total
                        _StatChip(
                          icon: Icons.leaderboard_rounded,
                          label: 'Total',
                          value: historique.length.toString(),
                        ),
                        const SizedBox(width: 14),
                        // Score moyen
                        _StatChip(
                          icon: Icons.show_chart_rounded,
                          label: 'Score moyen',
                          value: scoreMoyen == 0
                              ? '-'
                              : scoreMoyen.round().toString(),
                        ),
                        const SizedBox(width: 14),
                        // Complétés
                        _StatChip(
                          icon: Icons.check_circle_outline_rounded,
                          label: 'Complétés',
                          value: nbComplets.toString(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 22),

              // TITRE LISTE
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Documents analysés',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // LISTE
              Expanded(
                child: ListView.builder(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                  itemCount: historique.length,
                  itemBuilder: (context, index) {
                    final file = historique[index];

                    final date = DateTime.tryParse(file['date'] ?? '');
                    final dateFormatted = date != null
                        ? DateFormat('dd/MM/yyyy').format(date)
                        : 'Date invalide';

                    final status = file['status'] ?? 'Inconnu';
                    final isAnalyzed =
                        status.toString().toLowerCase() == 'analysé';

                    final score = file['score'];
                    final String scoreText =
                    score != null ? score.toString() : '--';

                    return GestureDetector(
                      onTap: () {
                        final aiVM =
                        Provider.of<AIViewModel>(context, listen: false);
                        aiVM.loadFromHistory(file);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ResultView(),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(22),
                          child: BackdropFilter(
                            filter:
                            ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 12),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.92),
                                borderRadius: BorderRadius.circular(22),
                                border: Border.all(
                                  color: const Color(0x80E2E8F0),
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x0D020617),
                                    blurRadius: 18,
                                    offset: Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  // Icône PDF (rouge dégradé)
                                  Container(
                                    width: 46,
                                    height: 46,
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Color(0xFFFEE2E2),
                                          Color(0xFFFFE4E6),
                                        ],
                                      ),
                                      borderRadius:
                                      BorderRadius.circular(18),
                                    ),
                                    child: const Icon(
                                      Icons.picture_as_pdf_rounded,
                                      color: Color(0xFFDC2626),
                                    ),
                                  ),
                                  const SizedBox(width: 12),

                                  // Infos document
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          file['filename'] ??
                                              'Fichier inconnu',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF1E293B),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.calendar_today_outlined,
                                              size: 13,
                                              color: date != null
                                                  ? const Color(0xFF94A3B8)
                                                  : const Color(0xFFDC2626),
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              dateFormatted,
                                              style: TextStyle(
                                                fontSize: 11,
                                                color: date != null
                                                    ? const Color(
                                                    0xFF94A3B8)
                                                    : const Color(
                                                    0xFFDC2626),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(width: 10),

                                  // Score pill
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 8),
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Color(0xFFDBEAFE),
                                          Color(0xFFE0E7FF),
                                        ],
                                      ),
                                      borderRadius:
                                      BorderRadius.circular(18),
                                    ),
                                    child: Text(
                                      scoreText,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF1D4ED8),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 10),

                                  // Badge statut
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 6),
                                    decoration: BoxDecoration(
                                      borderRadius:
                                      BorderRadius.circular(999),
                                      color: isAnalyzed
                                          ? const Color(0xFFD1FAE5)
                                          : const Color(0xFFFEEFC3),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          isAnalyzed
                                              ? Icons.check_circle
                                              : Icons.info_outline_rounded,
                                          size: 14,
                                          color: isAnalyzed
                                              ? const Color(0xFF059669)
                                              : const Color(0xFFD97706),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          status,
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: isAnalyzed
                                                ? const Color(0xFF047857)
                                                : const Color(0xFFB45309),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// petit widget pour les 3 stats de la carte violette
class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatChip({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.16),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              size: 18,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFFE5E7EB),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
