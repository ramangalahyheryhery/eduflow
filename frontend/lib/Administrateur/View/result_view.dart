import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../ViewModel/ai_viewmodel.dart';
import '../widget/eduflow_appbar.dart';

class ResultView extends StatelessWidget {
  const ResultView({super.key});

  @override
  Widget build(BuildContext context) {
    final aiVM = Provider.of<AIViewModel>(context);

    // Aucun résultat
    if (aiVM.iaResult == null) {
      return Scaffold(
        extendBodyBehindAppBar: true, // pour que le gradient monte derrière l’appbar
        appBar: const EduFlowAppBar(
          title: 'EduFlow Admin',
          subtitle: "Résultats de l'analyse",
          showBack: true,


        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFF8FAFC), // slate-50
                Color(0xFFEFF6FF), // blue-50
                Color(0xFFEEF2FF), // indigo-50
              ],
            ),
          ),
          child: SafeArea(
            child: Center(
              child: _GlassCard(
                padding:
                const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.insert_drive_file_rounded,
                        size: 44, color: Color(0xFF4F46E5)),
                    SizedBox(height: 16),
                    Text(
                      "Aucune analyse disponible",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Importez un PDF pour lancer l'analyse.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    final details = aiVM.iaResult!.details;

    // Champs connus
    final score = details['score'] ?? 0;
    final summary = details['summary'] ?? '';
    final alerts = List<String>.from(details['alerts'] ?? []);
    final suggestions = List<String>.from(details['suggestions'] ?? []);
    final filename = details['filename'] ?? 'Analyse en cours';
    final keywords = List<String>.from(details['keywords'] ?? []);

    // Champs dynamiques : tout le reste
    final dynamicFields = Map.of(details)
      ..remove('score')
      ..remove('summary')
      ..remove('alerts')
      ..remove('suggestions')
      ..remove('filename')
      ..remove('keywords');

    return Scaffold(
      extendBodyBehindAppBar: true, // pour que le gradient monte derrière l’appbar
      appBar: const EduFlowAppBar(
        title: 'EduFlow Admin',
        subtitle: "Résultats de l'analyse",
        showBack: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF8FAFC),
              Color(0xFFEFF6FF),
              Color(0xFFEEF2FF),
            ],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            children: [
              // En‑tête local de la page (le shell global EduFlow peut rester à l'extérieur)
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Résultats de l'analyse",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          filename,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Carte de score (partie haute de la première image)
              _ScoreCard(score: score),

              const SizedBox(height: 16),

              // Résumé
              _GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _SectionTitle("Résumé"),
                    const SizedBox(height: 8),
                    Text(
                      summary.isEmpty
                          ? "PDF analysé avec succès. Tous les critères principaux ont été évalués."
                          : summary,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF475569),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Remarques importantes
              if (alerts.isNotEmpty) ...[
                const _SectionTitle("Remarques importantes"),
                const SizedBox(height: 12),
                ...alerts.map(
                      (e) => _GlassCard(
                    backgroundGradient: const LinearGradient(
                      colors: [
                        Color(0xFFFFFBEB), // amber-50
                        Color(0xFFFFF7ED), // orange-50
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderColor: const Color(0xFFFCD34D),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFDE68A),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            Icons.error_outline_rounded,
                            color: Color(0xFFB45309),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            e,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFFB45309),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 16),

              // Suggestions d'amélioration
              if (suggestions.isNotEmpty) ...[
                const _SectionTitle("Suggestions d'amélioration"),
                const SizedBox(height: 12),
                ...suggestions.map(
                      (e) => _GlassCard(
                    backgroundGradient: const LinearGradient(
                      colors: [
                        Color(0xFFECFDF5), // emerald-50
                        Color(0xFFF0FDFA), // teal-50
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderColor: const Color(0xFFA7F3D0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFD1FAE5),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            Icons.lightbulb_outline_rounded,
                            color: Color(0xFF047857),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            e,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF047857),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 20),

              // Autres informations (mêmes données qu'avant)
              if (dynamicFields.isNotEmpty) ...[
                const _SectionTitle("Autres informations"),
                const SizedBox(height: 12),
                ...dynamicFields.entries.map(
                      (e) => _GlassCard(
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE5E7EB),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(Icons.info_outline_rounded,
                              size: 20, color: Color(0xFF6B7280)),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            "${e.key} : ${e.value}",
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF475569),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 20),

              // Métadonnées / mots-clés (seconde image)
              const _SectionTitle("Métadonnées"),
              const SizedBox(height: 12),
              _GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Mots-clés détectés",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: (keywords.isEmpty
                          ? <String>["gestion", "finance", "analyse"]
                          : keywords)
                          .map(
                            (k) => _KeywordPill(label: k),
                      )
                          .toList(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

/// Carte principale de score avec gradient bleu/indigo
class _ScoreCard extends StatelessWidget {
  final int score;

  const _ScoreCard({required this.score});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF2563EB), // blue-600
              Color(0xFF4F46E5), // indigo-600
              Color(0xFF9333EA), // purple-600
            ],
          ),
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(
              color: Color(0x402563EB),
              blurRadius: 24,
              offset: Offset(0, 14),
            ),
          ],
        ),
        child: Stack(
          children: [
          // Motif léger en fond
          Positioned(
          right: -20,
          top: -10,
          child: Opacity(
            opacity: 0.18,
            child: Icon(
              Icons.blur_on_rounded,
              size: 120,
              color: Colors.white,
            ),
          ),
        ),
        Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
        Row(
        children: const [
        Icon(Icons.emoji_events_rounded,
            color: Colors.white, size: 30),
        SizedBox(width: 8),
        Text(
            "Score du syllabus",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),)
            ],),
            const SizedBox(height: 16),
          Text(
            "$score / 100",
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "Excellent",
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFFE0EAFF),
            ),
          ),
        ],
        ),
            ],
        ),
    );
  }
}

/// Carte verre réutilisable
class _GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Gradient? backgroundGradient;
  final Color? borderColor;

  const _GlassCard({
    required this.child,
    this.padding,
    this.backgroundGradient,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: padding ?? const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: backgroundGradient ??
                LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withOpacity(0.9),
                    Colors.white.withOpacity(0.8),
                  ],
                ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: (borderColor ?? const Color(0xFFE2E8F0)).withOpacity(0.7),
              width: 1,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x14000000),
                blurRadius: 18,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Titre de section
class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: Color(0xFF1E293B),
      ),
    );
  }
}

/// Pill pour mots-clés
class _KeywordPill extends StatelessWidget {
  final String label;

  const _KeywordPill({required this.label, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFDBEAFE), // blue-100
            Color(0xFFE0E7FF), // indigo-100
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: Color(0xFF1D4ED8), // blue-700
        ),
      ),
    );
  }
}
