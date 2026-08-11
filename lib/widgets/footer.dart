import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../routes/app_router.dart';
import '../theme/app_theme.dart';
import 'review_dialog.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Breakpoints.isMobile(width);

    final col1 = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.accent],
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.medical_services_outlined,
                color: Color(0xFF02090F),
                size: 18,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(
                      text: 'ScrubTalks ',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    TextSpan(
                      text: 'by KABILA',
                      style: TextStyle(
                        color: AppColors.accent.withValues(alpha: 0.9),
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),


          ],
        ),
        const SizedBox(height: 14),
        const Text(
          'The unfiltered medical college review & rating platform built exclusively for MBBS students, interns, and resident doctors across India.',
          style: TextStyle(
            color: AppColors.textSecondary,
            height: 1.6,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            _SocialIcon(
              icon: Icons.camera_alt_outlined,
              onTap: () => _open('https://www.instagram.com/scrubtalks'),
              tooltip: 'Instagram',
            ),
            const SizedBox(width: 12),
            _SocialIcon(
              icon: Icons.email_outlined,
              onTap: () => _open('mailto:contact@scrubtalks.com'),
              tooltip: 'Email',
            ),
            const SizedBox(width: 12),
            _SocialIcon(
              icon: Icons.telegram_outlined,
              onTap: () => _open('https://t.me/scrubtalks'),
              tooltip: 'Telegram Group',
            ),
          ],
        ),
      ],
    );

    const col2 = _FooterColumn(
      title: 'Explore',
      items: [
        _FooterLink('Home', AppRoutes.home),
        _FooterLink('Browse Colleges', AppRoutes.colleges),
        _FooterLink('Join Community', AppRoutes.community),
        _FooterLink('Internships', AppRoutes.internships),
      ],
    );

    final col3 = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'For Doctors',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 12),
        InkWell(
          onTap: () => ReviewDialog.show(context),
          child: const Padding(
            padding: EdgeInsets.only(bottom: 10),
            child: Text(
              'Rate College',
              style: TextStyle(
                color: AppColors.accent,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
        InkWell(
          onTap: () => context.go(AppRoutes.events),
          child: const Padding(
            padding: EdgeInsets.only(bottom: 10),
            child: Text(
              'Webinars & Events',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
          ),
        ),
        InkWell(
          onTap: () => context.go(AppRoutes.contact),
          child: const Padding(
            padding: EdgeInsets.only(bottom: 10),
            child: Text(
              'Submit Query',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ],
    );

    if (isMobile) {
      return Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Color(0xFF02080E),
          border: Border(top: BorderSide(color: AppColors.divider)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            col1,
            const SizedBox(height: 32),
            col2,
            const SizedBox(height: 32),
            col3,
            const SizedBox(height: 36),
            const Divider(color: AppColors.divider),
            const SizedBox(height: 24),
            const Text(
              '© 2026 ScrubTalks. Dedicated to transparent medical education across India.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF02080E),
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 52, vertical: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 2, child: col1),
              const SizedBox(width: 48),
              const Expanded(child: col2),

              const SizedBox(width: 24),
              Expanded(child: col3),
            ],
          ),
          const SizedBox(height: 36),
          const Divider(color: AppColors.divider),
          const SizedBox(height: 24),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  '© 2026 ScrubTalks. Dedicated to transparent medical education across India.',
                  overflow: TextOverflow.ellipsis,
                  style:
                      TextStyle(color: AppColors.textSecondary, fontSize: 13),
                ),
              ),
              SizedBox(width: 16),
              Flexible(
                child: Text(
                  'Made with ❤️ for MBBS Students, Interns & Residents',
                  overflow: TextOverflow.ellipsis,
                  style:
                      TextStyle(color: AppColors.textSecondary, fontSize: 13),
                ),
              ),
            ],
          ),

        ],
      ),
    );
  }
}

class _FooterColumn extends StatelessWidget {
  const _FooterColumn({required this.title, required this.items});

  final String title;
  final List<_FooterLink> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 12),
        ...items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              onTap: () => context.go(item.path),
              child: Text(
                item.label,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FooterLink {
  const _FooterLink(this.label, this.path);

  final String label;
  final String path;
}

class _SocialIcon extends StatelessWidget {
  const _SocialIcon({
    required this.icon,
    required this.onTap,
    required this.tooltip,
  });

  final IconData icon;
  final VoidCallback onTap;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: AppColors.chipBackground,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.divider),
          ),
          child: Icon(icon, color: AppColors.textPrimary, size: 18),
        ),
      ),
    );
  }
}
