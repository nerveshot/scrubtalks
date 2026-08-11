import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../routes/app_router.dart';
import '../theme/app_theme.dart';

class SearchDialog extends StatefulWidget {
  const SearchDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => const SearchDialog(),
    );
  }

  @override
  State<SearchDialog> createState() => _SearchDialogState();
}

class _SearchDialogState extends State<SearchDialog> {
  final _searchController = TextEditingController();
  String _query = '';

  final List<Map<String, String>> _allColleges = const [
    {
      'name': 'Grant Medical College & Sir JJ Group of Hospitals',
      'location': 'Mumbai, Maharashtra',
      'type': 'Government',
      'rating': '4.9',
      'stipend': '₹18,000/mo',
    },
    {
      'name': 'B. J. Medical College',
      'location': 'Pune, Maharashtra',
      'type': 'Government',
      'rating': '4.8',
      'stipend': '₹14,500/mo',
    },
    {
      'name': 'Madras Medical College',
      'location': 'Chennai, Tamil Nadu',
      'type': 'Government',
      'rating': '4.7',
      'stipend': '₹12,000/mo',
    },
    {
      'name': 'Kasturba Medical College',
      'location': 'Mangalore, Karnataka',
      'type': 'Private',
      'rating': '4.6',
      'stipend': '₹10,000/mo',
    },
    {
      'name': 'Government Medical College and Hospital',
      'location': 'Chandigarh',
      'type': 'Government',
      'rating': '4.6',
      'stipend': '₹11,500/mo',
    },
    {
      'name': 'Sikkim Manipal Institute of Medical Sciences',
      'location': 'Gangtok, Sikkim',
      'type': 'Private',
      'rating': '4.5',
      'stipend': '₹9,000/mo',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _query.isEmpty
        ? _allColleges
        : _allColleges.where((c) {
            final name = c['name']!.toLowerCase();
            final loc = c['location']!.toLowerCase();
            final q = _query.toLowerCase();
            return name.contains(q) || loc.contains(q);
          }).toList();

    return Dialog(
      backgroundColor: AppColors.surface,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680, maxHeight: 600),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.search, color: AppColors.primary, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      autofocus: true,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                      ),
                      decoration: const InputDecoration(
                        hintText: 'Search by college, city, or state...',
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                      onChanged: (val) => setState(() => _query = val.trim()),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: AppColors.textSecondary),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const Divider(color: AppColors.divider, height: 24),
              if (_query.isEmpty) ...[
                const Text(
                  'Popular Queries',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    'Maharashtra',
                    'Karnataka',
                    'Government',
                    'Highest Stipend',
                    'Delhi',
                    'Tamil Nadu',
                  ].map((tag) {
                    return ActionChip(
                      label: Text(tag),
                      backgroundColor: AppColors.chipBackground,
                      side: const BorderSide(color: AppColors.divider),
                      labelStyle: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 13,
                      ),
                      onPressed: () {
                        _searchController.text = tag;
                        setState(() => _query = tag);
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
              ],
              const Text(
                'Colleges & Institutions',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: filtered.isEmpty
                    ? const Center(
                        child: Text(
                          'No matching colleges found.',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      )
                    : ListView.separated(
                        itemCount: filtered.length,
                        separatorBuilder: (_, __) =>
                            const Divider(color: AppColors.divider, height: 1),
                        itemBuilder: (context, i) {
                          final item = filtered[i];
                          return ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            leading: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.local_hospital_outlined,
                                color: AppColors.primary,
                                size: 20,
                              ),
                            ),
                            title: Text(
                              item['name']!,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                              ),
                            ),
                            subtitle: Text(
                              '${item['location']} • ${item['type']}',
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                            trailing: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      color: AppColors.gold,
                                      size: 15,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      item['rating']!,
                                      style: const TextStyle(
                                        color: AppColors.textPrimary,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  item['stipend']!,
                                  style: const TextStyle(
                                    color: AppColors.accent,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            onTap: () {
                              Navigator.of(context).pop();
                              context.go(AppRoutes.colleges);
                            },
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
