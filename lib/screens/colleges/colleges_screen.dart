import 'package:provider/provider.dart';

import '../../models/college_model.dart';
import '../../services/firestore_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/college_detail_dialog.dart';
import '../../widgets/review_dialog.dart';


class CollegesScreen extends StatefulWidget {
  const CollegesScreen({super.key});

  @override
  State<CollegesScreen> createState() => _CollegesScreenState();
}

class _CollegesScreenState extends State<CollegesScreen> {
  String _selectedType = 'All';
  String _query = '';
  String _sortBy = 'Highest Rated';
  final _searchController = TextEditingController();

  final _colleges = const [
    _College(
      name: 'Grant Medical College & Sir JJ Group of Hospitals',
      location: 'Mumbai, Maharashtra',
      type: 'Government',
      rating: 4.9,
      reviews: 142,
      stipend: '₹ 18,000/mo',
    ),
    _College(
      name: 'B. J. Medical College',
      location: 'Pune, Maharashtra',
      type: 'Government',
      rating: 4.8,
      reviews: 120,
      stipend: '₹ 14,500/mo',
    ),
    _College(
      name: 'Madras Medical College',
      location: 'Chennai, Tamil Nadu',
      type: 'Government',
      rating: 4.7,
      reviews: 98,
      stipend: '₹ 12,000/mo',
    ),
    _College(
      name: 'Kasturba Medical College',
      location: 'Mangalore, Karnataka',
      type: 'Private',
      rating: 4.6,
      reviews: 76,
      stipend: '₹ 10,000/mo',
    ),
    _College(
      name: 'Government Medical College and Hospital',
      location: 'Chandigarh',
      type: 'Government',
      rating: 4.6,
      reviews: 68,
      stipend: '₹ 11,500/mo',
    ),
    _College(
      name: 'Sikkim Manipal Institute of Medical Sciences',
      location: 'Gangtok, Sikkim',
      type: 'Private',
      rating: 4.5,
      reviews: 54,
      stipend: '₹ 9,000/mo',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Breakpoints.isMobile(width);
    final firestore = context.watch<FirestoreService>();

    return StreamBuilder<List<CollegeModel>>(
      stream: firestore.watchColleges(),
      builder: (context, snapshot) {
        final liveColleges = (snapshot.hasData && snapshot.data!.isNotEmpty)
            ? snapshot.data!
                .map((c) => _College(
                      name: c.name,
                      location: c.location,
                      type: c.type,
                      rating: c.rating,
                      reviews: c.reviewsCount,
                      stipend: c.stipend,
                    ))
                .toList()
            : _colleges;

        final filtered = liveColleges.where((college) {
          final matchesType =
              _selectedType == 'All' || college.type == _selectedType;
          final matchesQuery = _query.isEmpty ||
              college.name.toLowerCase().contains(_query.toLowerCase()) ||
              college.location.toLowerCase().contains(_query.toLowerCase());
          return matchesType && matchesQuery;
        }).toList();

        if (_sortBy == 'Highest Rated') {
          filtered.sort((a, b) => b.rating.compareTo(a.rating));
        } else if (_sortBy == 'Most Reviewed') {
          filtered.sort((a, b) => b.reviews.compareTo(a.reviews));
        }

        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 52,
              vertical: isMobile ? 32 : 48,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

            Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Browse Medical Colleges',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 40,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -1,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Compare real internship experiences, duty workloads, and stipend payouts from FMG doctors.',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                if (!isMobile)
                  ElevatedButton.icon(
                    onPressed: () => ReviewDialog.show(context),
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Add Review'),
                  ),
              ],
            ),

            const SizedBox(height: 28),

            // SEARCH & FILTERS TOOLBAR
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.divider),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.search, color: AppColors.primary),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          onChanged: (val) => setState(() => _query = val.trim()),
                          decoration: const InputDecoration(
                            hintText: 'Filter by college name, city, or state...',
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                      if (_query.isNotEmpty)
                        IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                        ),
                    ],
                  ),
                  const Divider(color: AppColors.divider, height: 24),
                  if (isMobile)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: ['All', 'Government', 'Private']
                              .map(
                                (type) => ChoiceChip(
                                  label: Text(type),
                                  selected: _selectedType == type,
                                  onSelected: (_) =>
                                      setState(() => _selectedType = type),
                                  selectedColor: AppColors.primary,
                                  labelStyle: TextStyle(
                                    color: _selectedType == type
                                        ? const Color(0xFF02090F)
                                        : AppColors.textPrimary,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                  ),
                                  backgroundColor: AppColors.chipBackground,
                                  side: const BorderSide(color: AppColors.divider),
                                ),
                              )
                              .toList(),
                        ),
                        const SizedBox(height: 12),
                        DropdownButton<String>(
                          value: _sortBy,
                          isExpanded: true,
                          dropdownColor: AppColors.surface,
                          underline: const SizedBox.shrink(),
                          icon: const Icon(Icons.sort, color: AppColors.primary),
                          items: const [
                            DropdownMenuItem(
                              value: 'Highest Rated',
                              child: Text(
                                'Sort: Highest Rated',
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            DropdownMenuItem(
                              value: 'Highest Stipend',
                              child: Text(
                                'Sort: Highest Stipend',
                                style: TextStyle(
                                  color: AppColors.accent,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            DropdownMenuItem(
                              value: 'Lowest Toxicity',
                              child: Text(
                                'Sort: Lowest Toxicity',
                                style: TextStyle(
                                  color: AppColors.toxicityRed,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            DropdownMenuItem(
                              value: 'Most Reviewed',
                              child: Text(
                                'Sort: Most Reviewed',
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                          onChanged: (val) {
                            if (val != null) setState(() => _sortBy = val);
                          },
                        ),
                      ],
                    )
                  else
                    Row(
                      children: [
                        Expanded(
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: ['All', 'Government', 'Private']
                                .map(
                                  (type) => ChoiceChip(
                                    label: Text(type),
                                    selected: _selectedType == type,
                                    onSelected: (_) =>
                                        setState(() => _selectedType = type),
                                    selectedColor: AppColors.primary,
                                    labelStyle: TextStyle(
                                      color: _selectedType == type
                                          ? const Color(0xFF02090F)
                                          : AppColors.textPrimary,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13,
                                    ),
                                    backgroundColor: AppColors.chipBackground,
                                    side: const BorderSide(color: AppColors.divider),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                        const SizedBox(width: 12),
                        DropdownButton<String>(
                          value: _sortBy,
                          dropdownColor: AppColors.surface,
                          underline: const SizedBox.shrink(),
                          icon: const Icon(Icons.sort, color: AppColors.primary),
                          items: const [
                            DropdownMenuItem(
                              value: 'Highest Rated',
                              child: Text(
                                'Sort: Highest Rated',
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            DropdownMenuItem(
                              value: 'Highest Stipend',
                              child: Text(
                                'Sort: Highest Stipend',
                                style: TextStyle(
                                  color: AppColors.accent,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            DropdownMenuItem(
                              value: 'Lowest Toxicity',
                              child: Text(
                                'Sort: Lowest Toxicity',
                                style: TextStyle(
                                  color: AppColors.toxicityRed,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            DropdownMenuItem(
                              value: 'Most Reviewed',
                              child: Text(
                                'Sort: Most Reviewed',
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                          onChanged: (val) {
                            if (val != null) setState(() => _sortBy = val);
                          },
                        ),
                      ],
                    ),

                ],
              ),
            ),
            const SizedBox(height: 28),

            // GRID
            if (filtered.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(40),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.divider),
                ),
                child: const Center(
                  child: Text(
                    'No medical colleges found matching your criteria.',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ),
              )
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filtered.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isMobile ? 1 : (width < 1200 ? 2 : 3),
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: isMobile ? 0.76 : (width < 1200 ? 0.82 : 1.1),
                ),

                itemBuilder: (context, index) {
                  final college = filtered[index];
                  return Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                college.type,
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.gold.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.star,
                                      color: AppColors.gold, size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    college.rating.toStringAsFixed(1),
                                    style: const TextStyle(
                                      color: AppColors.textPrimary,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          college.name,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            height: 1.3,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined,
                                size: 16, color: AppColors.textSecondary),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                college.location,
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        const Divider(color: AppColors.divider, height: 20),
                        Wrap(
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.currency_rupee,
                                    size: 16, color: AppColors.accent),
                                const SizedBox(width: 4),
                                Text(
                                  college.stipend,
                                  style: const TextStyle(
                                    color: AppColors.accent,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              '${college.reviews} Reviews',
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 14),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: () {
                              CollegeDetailDialog.show(
                                context,
                                name: college.name,
                                location: college.location,
                                type: college.type,
                                rating: college.rating,
                                reviews: college.reviews,
                                stipend: college.stipend,
                              );
                            },
                            child: const Text('View Breakdown & Reviews'),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _College {
  const _College({
    required this.name,
    required this.location,
    required this.type,
    required this.rating,
    required this.reviews,
    required this.stipend,
  });

  final String name;
  final String location;
  final String type;
  final double rating;
  final int reviews;
  final String stipend;
}

