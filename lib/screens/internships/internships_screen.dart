import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/internship_model.dart';
import '../../services/firestore_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/internship_card.dart';
import '../../widgets/section_title.dart';

class InternshipsScreen extends StatefulWidget {
  const InternshipsScreen({super.key});

  @override
  State<InternshipsScreen> createState() => _InternshipsScreenState();
}

class _InternshipsScreenState extends State<InternshipsScreen> {
  String _selectedCategory = 'All';

  static const List<InternshipModel> _samplePrograms = [

    InternshipModel(
      id: '1',
      title: 'Compulsory Rotational Medical Internship (CRMI)',
      category: 'Clinical Rotation',
      description:
          '12-month mandatory internship covering Internal Medicine, General Surgery, OBGYN, Pediatrics, Orthopedics, and Community Medicine under NMC regulations.',
      duration: '12 Months',
      mode: 'On-site / Hospital',
      isOpen: true,
      applyUrl: 'https://kabilafmgs.org/apply/crmi',
    ),
    InternshipModel(
      id: '2',
      title: 'Emergency Medicine & Trauma Observership',
      category: 'Observership',
      description:
          '3-month intensive clinical observership program focusing on triaging, acute trauma resuscitation, ventilator management, and bedside ultrasonography.',
      duration: '3 Months',
      mode: 'On-site Hospital',
      isOpen: true,
      applyUrl: 'https://kabilafmgs.org/apply/emergency',
    ),
    InternshipModel(
      id: '3',
      title: 'Clinical Research & Systematic Review Fellowship',
      category: 'Research',
      description:
          'Learn medical manuscript drafting, biostatistics, systematic review methodologies, and PubMed indexing under senior medical researchers.',
      duration: '6 Months',
      mode: 'Hybrid / Remote',
      isOpen: true,
      applyUrl: 'https://kabilafmgs.org/apply/research',
    ),
    InternshipModel(
      id: '4',
      title: 'Post-FMGE Clinical Observership in Cardiology',
      category: 'Observership',
      description:
          'Comprehensive exposure to non-invasive cardiac diagnostics (ECHO, ECG, TMT) and Cath Lab procedures for FMGE doctors awaiting internship allocation.',
      duration: '2 Months',
      mode: 'On-site Hospital',
      isOpen: true,
      applyUrl: 'https://kabilafmgs.org/apply/cardiology',
    ),
  ];


  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Breakpoints.isMobile(width);
    final hPad = isMobile ? 20.0 : 52.0;
    final firestoreService = context.read<FirestoreService>();

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 48),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionTitle(
              title: 'Internships & Training Programs',
              subtitle:
                  'Browse verified clinical rotations, observerships, and research fellowships for FMG doctors across top hospitals in India.',
            ),
            const SizedBox(height: 28),
            StreamBuilder<List<InternshipModel>>(
              stream: firestoreService.watchInternships(),
              builder: (context, snapshot) {
                final streamData = snapshot.data ?? [];
                final all = streamData.isNotEmpty ? streamData : _samplePrograms;

                final categories = <String>{
                  'All',
                  ...all.map((e) => e.category),
                }.toList();

                final filtered = _selectedCategory == 'All'
                    ? all
                    : all
                        .where((e) => e.category == _selectedCategory)
                        .toList();

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: categories.map((cat) {
                        final selected = cat == _selectedCategory;
                        return ChoiceChip(
                          label: Text(cat),
                          selected: selected,
                          onSelected: (_) =>
                              setState(() => _selectedCategory = cat),
                          selectedColor: AppColors.primary,
                          labelStyle: TextStyle(
                            color: selected
                                ? const Color(0xFF02090F)
                                : AppColors.textPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                          backgroundColor: AppColors.chipBackground,
                          side: const BorderSide(color: AppColors.divider),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 28),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filtered.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: isMobile ? 1 : (width < 1200 ? 2 : 3),
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 20,
                        childAspectRatio: isMobile ? 0.65 : (width < 1200 ? 0.68 : 0.85),

                      ),


                      itemBuilder: (context, i) =>
                          InternshipCard(internship: filtered[i]),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

