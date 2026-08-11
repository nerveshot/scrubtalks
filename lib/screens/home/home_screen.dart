import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../routes/app_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/college_detail_dialog.dart';
import '../../widgets/review_dialog.dart';
import '../../widgets/search_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'All';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  final List<_CollegeCardModel> _allColleges = const [
    _CollegeCardModel(
      name: 'Grant Medical College & Sir JJ Group of Hospitals',
      location: 'Mumbai, Maharashtra',
      university: 'MUHS Nashik',
      state: 'Government',
      rating: 4.9,
      reviews: 142,
      stipend: '₹ 18,000/mo',
    ),
    _CollegeCardModel(
      name: 'B. J. Medical College',
      location: 'Pune, Maharashtra',
      university: 'MUHS Nashik',
      state: 'Government',
      rating: 4.8,
      reviews: 120,
      stipend: '₹ 14,500/mo',
    ),
    _CollegeCardModel(
      name: 'Madras Medical College',
      location: 'Chennai, Tamil Nadu',
      university: 'The Tamil Nadu Dr. M.G.R. Medical University',
      state: 'Government',
      rating: 4.7,
      reviews: 98,
      stipend: '₹ 12,000/mo',
    ),
    _CollegeCardModel(
      name: 'Kasturba Medical College',
      location: 'Mangalore, Karnataka',
      university: 'Manipal Academy of Higher Education',
      state: 'Private',
      rating: 4.6,
      reviews: 76,
      stipend: '₹ 10,000/mo',
    ),
    _CollegeCardModel(
      name: 'Sikkim Manipal Institute of Medical Sciences',
      location: 'Gangtok, Sikkim',
      university: 'Sikkim Manipal University',
      state: 'Private',
      rating: 4.5,
      reviews: 54,
      stipend: '₹ 9,000/mo',
    ),
    _CollegeCardModel(
      name: 'Government Medical College and Hospital',
      location: 'Chandigarh',
      university: 'Baba Farid University',
      state: 'Government',
      rating: 4.6,
      reviews: 68,
      stipend: '₹ 11,500/mo',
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
    final popular = ['Maharashtra', 'Karnataka', 'Delhi', 'Tamil Nadu', 'Kerala'];

    final filteredColleges = _allColleges.where((c) {
      final matchesCategory = _selectedCategory == 'All' ||
          (_selectedCategory == 'Government' && c.state == 'Government') ||
          (_selectedCategory == 'Private' && c.state == 'Private') ||
          (_selectedCategory == 'Top Rated' && c.rating >= 4.7) ||
          (_selectedCategory == 'High Stipends' &&
              c.stipend.contains('18') || c.stipend.contains('14'));

      final matchesQuery = _searchQuery.isEmpty ||
          c.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          c.location.toLowerCase().contains(_searchQuery.toLowerCase());

      return matchesCategory && matchesQuery;
    }).toList();

    return SingleChildScrollView(
      child: Column(
        children: [
          // HERO SECTION
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.4, -0.6),
                radius: 1.2,
                colors: [
                  AppColors.primary.withValues(alpha: 0.12),
                  AppColors.background,
                ],
              ),
            ),
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 52,
              vertical: isMobile ? 32 : 56,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.accent,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Flexible(
                        child: Text(
                          'For MBBS Students, Interns & Residents Across India',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [
                      AppColors.textPrimary,
                      AppColors.primaryLight,
                      AppColors.accent
                    ],
                  ).createShader(bounds),
                  child: Text(
                    'Unfiltered Medical College Reviews & Ratings by Doctors',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isMobile ? 36 : 56,
                      fontWeight: FontWeight.w800,
                      height: 1.08,
                      letterSpacing: isMobile ? -1 : -2,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: Text(
                    'ScrubTalks gives MBBS students, CRMI interns, and resident doctors transparent insights into medical colleges — covering hostels, stipend timeliness, work culture toxicity, and clinical hands-on exposure.',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: isMobile ? 16 : 19,
                      height: 1.6,
                    ),
                  ),
                ),

                const SizedBox(height: 32),
                // SEARCH BAR
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.primary.withValues(alpha: 0.3),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.search, color: AppColors.primary, size: 24),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            onChanged: (val) =>
                                setState(() => _searchQuery = val.trim()),
                            onSubmitted: (_) => SearchDialog.show(context),
                            decoration: const InputDecoration(
                              hintText: 'Search colleges, cities, or states...',
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                        if (_searchQuery.isNotEmpty)
                          IconButton(
                            icon: const Icon(Icons.clear, size: 18),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          ),
                        const SizedBox(width: 8),
                        ElevatedButton.icon(
                          onPressed: () => SearchDialog.show(context),
                          icon: const Icon(Icons.tune, size: 18),
                          label: Text(isMobile ? 'Search' : 'Advanced Search'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [

                    const Text(
                      'Popular:',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                    ...popular.map(
                      (tag) => ActionChip(
                        label: Text(tag),
                        backgroundColor: AppColors.chipBackground,
                        side: const BorderSide(color: AppColors.divider),
                        labelStyle: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                        onPressed: () {
                          _searchController.text = tag;
                          setState(() => _searchQuery = tag);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 48),
                // STATS SHOWCASE CARDS
                GridView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isMobile ? 2 : (width < 900 ? 2 : 4),
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: isMobile ? 0.78 : (width < 900 ? 1.0 : 1.35),
                  ),






                  children: const [
                    _HeroStatTile(
                      value: '305+',
                      label: 'Colleges Indexed',
                      icon: Icons.local_hospital_outlined,
                      accentColor: AppColors.primary,
                    ),
                    _HeroStatTile(
                      value: '1,250+',
                      label: 'Verified Reviews',
                      icon: Icons.verified_user_outlined,
                      accentColor: AppColors.accent,
                    ),
                    _HeroStatTile(
                      value: '₹ 18k/mo',
                      label: 'Highest Stipend',
                      icon: Icons.currency_rupee_outlined,
                      accentColor: AppColors.gold,
                    ),
                    _HeroStatTile(
                      value: '4,500+',
                      label: 'Active Medics',
                      icon: Icons.groups_outlined,
                      accentColor: AppColors.primaryLight,
                    ),

                  ],
                ),
              ],
            ),
          ),

          // HIGHEST RATED COLLEGES SECTION
          Container(
            width: double.infinity,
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
                            'Highest Rated Colleges',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Ranked by hands-on clinical exposure, stipend timeliness, and FMGE feedback.',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (!isMobile)
                      TextButton.icon(
                        onPressed: () => context.go(AppRoutes.colleges),
                        icon: const Icon(Icons.arrow_forward, size: 18),
                        label: const Text('View All Colleges'),
                      ),
                  ],
                ),
                const SizedBox(height: 24),
                // CATEGORY CHIPS
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: ['All', 'Government', 'Private', 'Top Rated', 'High Stipends']
                      .map((cat) {
                    final selected = _selectedCategory == cat;
                    return ChoiceChip(
                      label: Text(cat),
                      selected: selected,
                      onSelected: (_) => setState(() => _selectedCategory = cat),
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
                if (filteredColleges.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(36),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: const Center(
                      child: Text(
                        'No colleges match your current search/filter criteria.',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ),
                  )
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: filteredColleges.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isMobile ? 1 : (width < 1200 ? 2 : 3),
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      childAspectRatio: isMobile ? 0.74 : (width < 1200 ? 0.8 : 0.95),
                    ),


                    itemBuilder: (context, index) {
                      return _CollegeCard(college: filteredColleges[index]);
                    },
                  ),
              ],
            ),
          ),

          // VERIFIED COMMUNITY REVIEWS SECTION
          Container(
            width: double.infinity,
            color: AppColors.surface,
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 52,
              vertical: isMobile ? 32 : 48,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'FMGE Experiences',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Verified Reviews from Doctors',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Unfiltered accounts of duty hours, patient volume, hands-on procedures, and stipend payouts.',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 28),
                GridView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isMobile ? 1 : (width < 900 ? 1 : 3),
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    childAspectRatio: isMobile ? 1.4 : (width < 900 ? 1.6 : 0.92),
                  ),

                  children: const [

                    _ReviewCard(
                      doctorName: 'Dr. Ananya Sharma',
                      batch: 'FMGE Dec 2024 • Grant Medical College',
                      rating: 4.9,
                      stipend: '₹18,000/mo',
                      comment:
                          'Massive OPD volume in General Medicine & OBGYN. You get to manage acute cases under direct PG supervision. Stipend is credited regularly on the 1st of every month.',
                    ),
                    _ReviewCard(
                      doctorName: 'Dr. Rahul Varma',
                      batch: 'FMGE Jun 2024 • BJ Medical College Pune',
                      rating: 4.8,
                      stipend: '₹14,500/mo',
                      comment:
                          'Surgical rotations offer phenomenal procedure exposure (suturing, debridement, IV lines). Night duties can be intense (24h shifts), but clinical growth is unmatched.',
                    ),
                    _ReviewCard(
                      doctorName: 'Dr. Sneha Nair',
                      batch: 'FMGE Dec 2024 • Madras Medical College',
                      rating: 4.7,
                      stipend: '₹12,000/mo',
                      comment:
                          'Department faculty is supportive of FMGE interns. Good work-life balance in Dermatology and Radiology postings. Highly recommend for doctors preparing for NEET-PG.',
                    ),
                  ],
                ),
              ],
            ),
          ),

          // CTA BANNER
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 52,
              vertical: isMobile ? 32 : 48,
            ),
            child: Container(
              padding: const EdgeInsets.all(36),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0F2639), Color(0xFF071724)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.08),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Share your internship experience. Guide the next batch.',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: const Text(
                      'Your structured review helps thousands of FMGE doctors select their internship college with confidence. Takes less than 3 minutes to submit.',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 16,
                        height: 1.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () => ReviewDialog.show(context),
                        icon: const Icon(Icons.edit_note, size: 20),
                        label: const Text('Write a Review'),
                      ),
                      OutlinedButton(
                        onPressed: () => context.go(AppRoutes.colleges),
                        child: const Text('Explore All Colleges'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CollegeCardModel {
  const _CollegeCardModel({
    required this.name,
    required this.location,
    required this.university,
    required this.state,
    required this.rating,
    required this.reviews,
    required this.stipend,
  });

  final String name;
  final String location;
  final String university;
  final String state;
  final double rating;
  final int reviews;
  final String stipend;
}

class _CollegeCard extends StatelessWidget {
  const _CollegeCard({required this.college});

  final _CollegeCardModel college;

  @override
  Widget build(BuildContext context) {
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
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  college.state,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.gold.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star, color: AppColors.gold, size: 15),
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
          const SizedBox(height: 14),
          Text(
            college.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w700,
              height: 1.3,
            ),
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
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.toxicityRed.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: AppColors.toxicityRed.withValues(alpha: 0.3),
              ),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.mood, size: 13, color: AppColors.toxicityRed),
                SizedBox(width: 4),
                Flexible(
                  child: Text(
                    'Work Culture: Low Toxicity',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.toxicityRed,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),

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
                  type: college.state,
                  rating: college.rating,
                  reviews: college.reviews,
                  stipend: college.stipend,
                );
              },
              child: const Text('View Reviews & Details'),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroStatTile extends StatelessWidget {
  const _HeroStatTile({
    required this.value,
    required this.label,
    required this.icon,
    required this.accentColor,
  });

  final String value;
  final String label;
  final IconData icon;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(

        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: accentColor, size: 22),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: accentColor,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({
    required this.doctorName,
    required this.batch,
    required this.rating,
    required this.stipend,
    required this.comment,
  });

  final String doctorName;
  final String batch;
  final double rating;
  final String stipend;
  final String comment;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.chipBackground,
                child: Icon(Icons.person, color: AppColors.primary, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctorName,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      batch,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 16,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star, color: AppColors.gold, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    rating.toStringAsFixed(1),
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.payments_outlined,
                      size: 16, color: AppColors.accent),
                  const SizedBox(width: 4),
                  Text(
                    stipend,
                    style: const TextStyle(
                      color: AppColors.accent,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Flexible(
            child: Text(
              comment,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
