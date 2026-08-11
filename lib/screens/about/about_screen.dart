import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import '../../widgets/section_title.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Breakpoints.isMobile(width);
    final hPad = isMobile ? 20.0 : 52.0;

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 48),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionTitle(
              title: 'About ScrubTalks',
              subtitle:
                  'Empowering MBBS students, CRMI interns, and resident doctors with transparent college ratings, stipend data, and work culture insights.',
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.divider),
              ),
              child: const Text(
                'ScrubTalks is an unfiltered, community-verified review platform built for doctors across India. We empower MBBS students selecting internship colleges or PG seats by providing authentic data on hostel conditions, stipend payouts, workplace toxicity, clinical hands-on exposure, and faculty support.',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 17,
                  height: 1.6,
                ),
              ),
            ),

            const SizedBox(height: 40),
            _MissionVisionRow(isMobile: isMobile),
            const SizedBox(height: 48),
            const SectionTitle(title: 'Our Core Values'),
            const SizedBox(height: 24),
            _ValuesList(isMobile: isMobile),
          ],
        ),
      ),
    );
  }
}

class _MissionVisionRow extends StatelessWidget {
  const _MissionVisionRow({required this.isMobile});
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    const card1 = _InfoCard(
      icon: Icons.flag_outlined,
      title: 'Our Mission',
      body:
          'To empower every FMG doctor with transparent clinical rotation data, stipend clarity, and mentorship needed to build confident medical careers in India.',
      accentColor: AppColors.primary,
    );

    const card2 = _InfoCard(
      icon: Icons.visibility_outlined,
      title: 'Our Vision',
      body:
          'A medical healthcare ecosystem where every Foreign Medical Graduate enjoys equitable opportunities, transparent training environments, and peer guidance.',
      accentColor: AppColors.accent,
    );

    return isMobile
        ? const Column(
            children: [
              card1,
              SizedBox(height: 20),
              card2,
            ],
          )
        : const IntrinsicHeight(
            child: Row(
              children: [
                Expanded(child: card1),
                SizedBox(width: 20),
                Expanded(child: card2),
              ],
            ),
          );
  }

}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.title,
    required this.body,
    required this.accentColor,
  });

  final IconData icon;
  final String title;
  final String body;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: accentColor, size: 28),
          ),
          const SizedBox(height: 18),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            body,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 15,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _ValuesList extends StatelessWidget {
  const _ValuesList({required this.isMobile});
  final bool isMobile;

  static const _values = [
    (
      'Integrity & Transparency',
      'We verify hospital reviews and stipend figures to deliver honest insights.',
      Icons.verified_outlined,
      AppColors.primary,
    ),
    (
      'Community Inclusion',
      'Every FMG doctor, regardless of university or batch, has equal access and voice.',
      Icons.groups_outlined,
      AppColors.accent,
    ),
    (
      'Clinical Excellence',
      'We promote continuous medical education, observerships, and PG exam preparation.',
      Icons.school_outlined,
      AppColors.gold,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isTabletOrMobile = width < 900;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _values.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isTabletOrMobile ? 1 : 3,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: Breakpoints.isMobile(width) ? 1.0 : (isTabletOrMobile ? 1.8 : 1.2),
      ),




      itemBuilder: (context, i) {
        final (title, body, icon, color) = _values[i];
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.divider),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color, size: 26),
              const SizedBox(height: 14),
              Text(
                title,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                body,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

