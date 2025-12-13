import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:file_picker/file_picker.dart';
import '../ViewModel/historiqueViewModel.dart';
import '../ViewModel/nav_viewmodel.dart';
import '../ViewModel/pdf_viewmodel.dart';
import '../ViewModel/ai_viewmodel.dart';

import '../widget/eduflow_appbar.dart';

class UploadView extends StatelessWidget {
  const UploadView({super.key});

  @override
  Widget build(BuildContext context) {
    final pdfVM = Provider.of<PDFViewModel>(context);
    final theme = Theme.of(context);

    final selectedFileName =
        pdfVM.selectedPDF?.path.split('/').last ?? 'Aucun fichier sélectionné';
    final bool hasFile = pdfVM.selectedPDF != null;

    Future<void> pickFile() async {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );
      if (result != null && result.files.isNotEmpty) {
        final file = File(result.files.single.path!);
        pdfVM.setPDF(file);
      }
    }

    return Scaffold(
      extendBodyBehindAppBar: true, // pour que le gradient monte derrière l’appbar
      appBar: const EduFlowAppBar(
        title: 'EduFlow Admin',
        subtitle: 'Analyse de syllabus IA',
        showBack: false,
      ),
      body: Container(
        // fond gradient app
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF8FAFC), // slate-50
              Color(0x4DEFF6FF), // blue-50/30
              Color(0x66EEF2FF), // indigo-50/40
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 4),
                    // Titre + sous-titre avec hiérarchie typographique claire
                    const Text(
                      'Analyse de syllabus IA',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22, // h1 ~ 2xl
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.1,
                        color: Color(0xFF1E293B), // slate-800
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Téléchargez un syllabus au format PDF pour obtenir une analyse détaillée par l’IA.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13, // text-sm
                        fontWeight: FontWeight.w400,
                        height: 1.4,
                        color: Color(0xFF475569), // slate-600
                      ),
                    ),
                    const SizedBox(height: 26),

                    // CARTE UPLOAD
                    ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 22, horizontal: 20),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.86),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: const Color(0x99E2E8F0), // slate-200/60
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x0D020617), // slate-900/5
                                blurRadius: 26,
                                offset: Offset(0, 18),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // Icône top
                              Align(
                                alignment: Alignment.center,
                                child: Container(
                                  width: 64,
                                  height: 64,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Color(0xFF2563EB),
                                        Color(0xFF4F46E5),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(22),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Color(0x402563EB),
                                        blurRadius: 22,
                                        offset: Offset(0, 12),
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.upload_rounded,
                                    color: Colors.white,
                                    size: 30,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'Sélectionner un fichier PDF',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF1E293B),
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Glissez-déposez votre fichier ou utilisez le bouton ci-dessous (PDF • 10 Mo max).',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  height: 1.4,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                              const SizedBox(height: 20),

                              // Zone clickable type "dropzone"
                              InkWell(
                                borderRadius: BorderRadius.circular(24),
                                onTap: pickFile,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 20, horizontal: 16),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(24),
                                    border: Border.all(
                                      color: const Color(0x992563EB),
                                      width: 1.4,
                                      style: BorderStyle.solid,
                                    ),
                                    gradient: const LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Color(0x1A3B82F6),
                                        Color(0x1A4F46E5),
                                      ],
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(6),
                                            decoration: BoxDecoration(
                                              color: Colors.white
                                                  .withOpacity(0.9),
                                              borderRadius:
                                              BorderRadius.circular(999),
                                            ),
                                            child: const Icon(
                                              Icons.cloud_upload_outlined,
                                              size: 18,
                                              color: Color(0xFF2563EB),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          const Text(
                                            'Déposer le fichier ici',
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500,
                                              color: Color(0xFF1E293B),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        selectedFileName,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xFF64748B),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              const SizedBox(height: 16),

                              // Bouton secondaire pleine largeur
                              SizedBox(
                                height: 48,
                                child: ElevatedButton(
                                  onPressed: pickFile,
                                  style: ElevatedButton.styleFrom(
                                    elevation: 10,
                                    padding: EdgeInsets.zero,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    backgroundColor:
                                    const Color(0xFF020617), // slate-900
                                  ),
                                  child: const Text(
                                    'Choisir un fichier',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 0.1,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    // CARTE FICHIER + STATUT avec item cliquable
                    ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 16, horizontal: 18),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.92),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: const Color(0x80E2E8F0),
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x0D020617),
                                blurRadius: 20,
                                offset: Offset(0, 12),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Fichier sélectionné',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF1E293B),
                                ),
                              ),
                              const SizedBox(height: 10),

                              // Ligne fichier cliquable (comme sur ton design)
                              InkWell(
                                borderRadius: BorderRadius.circular(16),
                                onTap: hasFile ? pickFile : pickFile,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 10, horizontal: 10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    color: hasFile
                                        ? const Color(0xFFFEE2E2)
                                        : const Color(0xFFF1F5F9),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                          BorderRadius.circular(14),
                                          color: hasFile
                                              ? const Color(0xFFFECACA)
                                              : const Color(0xFFE2E8F0),
                                        ),
                                        child: const Icon(
                                          Icons.picture_as_pdf_rounded,
                                          size: 18,
                                          color: Color(0xFFB91C1C),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              selectedFileName,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500,
                                                color: Color(0xFF1E293B),
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              hasFile
                                                  ? 'PDF prêt pour analyse'
                                                  : 'Aucun fichier sélectionné',
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w400,
                                                color: hasFile
                                                    ? const Color(0xFF64748B)
                                                    : const Color(0xFF94A3B8),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      const Icon(
                                        Icons.chevron_right_rounded,
                                        size: 20,
                                        color: Color(0xFF94A3B8),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              const SizedBox(height: 14),
                              const Text(
                                'Statut',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF1E293B),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 6),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(999),
                                      color: pdfVM.status
                                          .toLowerCase()
                                          .contains('erreur')
                                          ? const Color(0xFFFEE2E2)
                                          : const Color(0xFFECFDF5),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          pdfVM.status
                                              .toLowerCase()
                                              .contains('erreur')
                                              ? Icons.error_outline
                                              : Icons.check_circle_rounded,
                                          size: 14,
                                          color: pdfVM.status
                                              .toLowerCase()
                                              .contains('erreur')
                                              ? const Color(0xFFDC2626)
                                              : const Color(0xFF059669),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          pdfVM.status,
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w500,
                                            color: pdfVM.status
                                                .toLowerCase()
                                                .contains('erreur')
                                                ? theme.colorScheme.error
                                                : const Color(0xFF047857),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 26),

                    // BOUTON PRINCIPAL PLEINE LARGEUR
                    SizedBox(
                      height: 54,
                      child: ElevatedButton(
                        onPressed: hasFile
                            ? () async {
                          final aiVM = Provider.of<AIViewModel>(context,
                              listen: false);
                          final historiqueVM =
                          Provider.of<HistoriqueViewModel>(context,
                              listen: false);

                          await aiVM.analyzePDF(
                              pdfVM.selectedPDF!.path, historiqueVM);
                          Provider.of<NavViewModel>(context,
                              listen: false)
                              .changeIndex(2);
                        }
                            : null,
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          elevation: hasFile ? 16 : 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(22),
                          ),
                          backgroundColor:
                          hasFile ? Colors.transparent : const Color(0xFFE2E8F0),
                          foregroundColor: hasFile
                              ? Colors.white
                              : const Color(0xFF94A3B8),
                        ),
                        child: Ink(
                          decoration: hasFile
                              ? const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Color(0xFF2563EB),
                                Color(0xFF4F46E5),
                              ],
                            ),
                            borderRadius:
                            BorderRadius.all(Radius.circular(22)),
                          )
                              : const BoxDecoration(
                            borderRadius:
                            BorderRadius.all(Radius.circular(22)),
                          ),
                          child: Container(
                            alignment: Alignment.center,
                            child: Text(
                              'Analyser avec IA',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.2,
                                color: hasFile
                                    ? Colors.white
                                    : const Color(0xFF94A3B8),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'L’analyse dure généralement moins de 30 secondes.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
