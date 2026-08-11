import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/review_model.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../theme/app_theme.dart';
import 'auth_dialog.dart';


class ReviewDialog extends StatefulWidget {
  const ReviewDialog({super.key, this.collegeName});

  final String? collegeName;

  static Future<void> show(BuildContext context, {String? collegeName}) {
    final auth = context.read<AuthService>();
    if (!auth.isAuthenticated) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please sign in first to submit a college rating.'),
          backgroundColor: AppColors.error,
        ),
      );
      return AuthDialog.show(context);
    }
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => ReviewDialog(collegeName: collegeName),
    );
  }

  @override
  State<ReviewDialog> createState() => _ReviewDialogState();
}

class _ReviewDialogState extends State<ReviewDialog> {
  late final TextEditingController _collegeController;
  final _stipendController = TextEditingController();
  final _commentController = TextEditingController();
  final _prosController = TextEditingController();
  final _consController = TextEditingController();

  double _overallRating = 4.5;
  double _hostelRating = 4.0;
  double _stipendRating = 4.0;
  double _toxicityRating = 3.5; // 1 = Severe Toxicity, 5 = Positive Culture
  double _exposureRating = 4.5;
  double _academicsRating = 4.0;
  String _doctorRole = 'CRMI Intern';

  @override
  void initState() {
    super.initState();
    _collegeController =
        TextEditingController(text: widget.collegeName ?? '');
  }

  @override
  void dispose() {
    _collegeController.dispose();
    _stipendController.dispose();
    _commentController.dispose();
    _prosController.dispose();
    _consController.dispose();
    super.dispose();
  }

  Future<void> _submitReview() async {
    if (_collegeController.text.trim().isEmpty || _commentController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter college name and your review experience.'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final auth = context.read<AuthService>();
    final firestore = context.read<FirestoreService>();
    final user = auth.currentUser;

    final review = ReviewModel(
      id: '',
      collegeId: _collegeController.text.trim().toLowerCase().replaceAll(' ', '_'),
      collegeName: _collegeController.text.trim(),
      userId: user?.uid ?? 'anonymous_user',
      userName: user?.displayName ?? 'Verified Doctor',
      doctorRole: _doctorRole,
      overallRating: _overallRating,
      hostelRating: _hostelRating,
      stipendRating: _stipendRating,
      toxicityRating: _toxicityRating,
      exposureRating: _exposureRating,
      academicsRating: _academicsRating,
      stipendAmount: _stipendController.text.trim().isEmpty ? '₹0/mo' : _stipendController.text.trim(),
      comment: _commentController.text.trim(),
      pros: _prosController.text.trim(),
      cons: _consController.text.trim(),
      isVerified: true,
      createdAt: DateTime.now(),
    );

    await firestore.submitReview(review);

    if (mounted) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Rating & Review submitted successfully to ScrubTalks!'),
          backgroundColor: AppColors.success,
        ),
      );
    }
  }


  Widget _buildSliderRow({
    required String label,
    required IconData icon,
    required double value,
    required ValueChanged<double> onChanged,
    required Color color,
    String? hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(width: 8),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                '${value.toStringAsFixed(1)} / 5.0',
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
        if (hint != null)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              hint,
              style: const TextStyle(color: AppColors.textSecondary, fontSize: 11),
            ),
          ),
        Slider(
          value: value,
          min: 1.0,
          max: 5.0,
          divisions: 8,
          activeColor: color,
          inactiveColor: AppColors.divider,
          onChanged: onChanged,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    return Dialog(
      backgroundColor: AppColors.surface,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 620,
          maxHeight: screenHeight * 0.88,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.star_half_outlined,
                      color: AppColors.primary,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Rate Your Medical College',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: AppColors.textSecondary),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              const Text(
                'Share honest ratings on hostels, stipend, duty hours/toxicity, and clinical exposure to help students & peers.',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _collegeController,
                decoration: const InputDecoration(
                  labelText: 'College / Hospital Name',
                  hintText: 'e.g. AIIMS New Delhi / Grant Medical College',
                ),
              ),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 440;
                  return isWide
                      ? Row(
                          children: [
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                initialValue: _doctorRole,
                                isExpanded: true,
                                decoration: const InputDecoration(
                                  labelText: 'Your Role / Status',
                                ),

                                dropdownColor: AppColors.surface,
                                items: const [
                                  DropdownMenuItem(
                                    value: 'MBBS Student',
                                    child: Text('MBBS Student'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'CRMI Intern',
                                    child: Text('Intern / CRMI'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'Resident Doctor',
                                    child: Text('Resident Doctor (PG)'),
                                  ),
                                ],
                                onChanged: (val) {
                                  if (val != null) setState(() => _doctorRole = val);
                                },
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: TextFormField(
                                controller: _stipendController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  labelText: 'Monthly Stipend (₹)',
                                  hintText: 'e.g. 18000',
                                ),
                              ),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            DropdownButtonFormField<String>(
                              initialValue: _doctorRole,
                              isExpanded: true,
                              decoration: const InputDecoration(
                                labelText: 'Your Role / Status',
                              ),

                              dropdownColor: AppColors.surface,
                              items: const [
                                DropdownMenuItem(
                                  value: 'MBBS Student',
                                  child: Text('MBBS Student'),
                                ),
                                DropdownMenuItem(
                                  value: 'CRMI Intern',
                                  child: Text('Intern / CRMI'),
                                ),
                                DropdownMenuItem(
                                  value: 'Resident Doctor',
                                  child: Text('Resident Doctor (PG)'),
                                ),
                              ],
                              onChanged: (val) {
                                if (val != null) setState(() => _doctorRole = val);
                              },
                            ),
                            const SizedBox(height: 14),
                            TextFormField(
                              controller: _stipendController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Monthly Stipend (₹)',
                                hintText: 'e.g. 18000',
                              ),
                            ),
                          ],
                        );
                },
              ),
              const SizedBox(height: 24),
              const Text(
                'Multi-Criteria Rating Scores',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 16),
              _buildSliderRow(
                label: 'Overall Satisfaction',
                icon: Icons.star,
                value: _overallRating,
                color: AppColors.gold,
                onChanged: (v) => setState(() => _overallRating = v),
              ),
              _buildSliderRow(
                label: 'Hostel & Mess Facilities',
                icon: Icons.hotel_outlined,
                value: _hostelRating,
                color: AppColors.primary,
                hint: 'Cleanliness, room sharing, water/electricity, food quality',
                onChanged: (v) => setState(() => _hostelRating = v),
              ),
              _buildSliderRow(
                label: 'Stipend Payout & Timeliness',
                icon: Icons.currency_rupee,
                value: _stipendRating,
                color: AppColors.accent,
                hint: 'Stipend amount & whether it is credited on time',
                onChanged: (v) => setState(() => _stipendRating = v),
              ),
              _buildSliderRow(
                label: 'Work Culture & Low Toxicity',
                icon: Icons.mood,
                value: _toxicityRating,
                color: AppColors.toxicityRed,
                hint: '5 = Highly Supportive / Healthy, 1 = Severe Workplace Toxicity',
                onChanged: (v) => setState(() => _toxicityRating = v),
              ),
              _buildSliderRow(
                label: 'Clinical Exposure & Procedures',
                icon: Icons.local_hospital_outlined,
                value: _exposureRating,
                color: AppColors.primaryLight,
                hint: 'Patient volume and hands-on clinical procedures',
                onChanged: (v) => setState(() => _exposureRating = v),
              ),
              _buildSliderRow(
                label: 'Academics & Exam Prep Support',
                icon: Icons.school_outlined,
                value: _academicsRating,
                color: AppColors.gold,
                hint: 'Seminars, classes, and leave for NEET-PG / INI-CET',
                onChanged: (v) => setState(() => _academicsRating = v),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _commentController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Detailed Experience',
                  hintText:
                      'Share your experience regarding duty hours, seniors, OPD load, and campus life...',
                ),
              ),
              const SizedBox(height: 14),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 440;
                  return isWide
                      ? Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _prosController,
                                decoration: const InputDecoration(
                                  labelText: 'Key Pros / Highlights',
                                  hintText: 'e.g. Great surgical hands-on, high stipend',
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: TextFormField(
                                controller: _consController,
                                decoration: const InputDecoration(
                                  labelText: 'Key Cons / Drawbacks',
                                  hintText: 'e.g. Mess food below average, 36h night shifts',
                                ),
                              ),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            TextFormField(
                              controller: _prosController,
                              decoration: const InputDecoration(
                                labelText: 'Key Pros / Highlights',
                                hintText: 'e.g. Great surgical hands-on, high stipend',
                              ),
                            ),
                            const SizedBox(height: 14),
                            TextFormField(
                              controller: _consController,
                              decoration: const InputDecoration(
                                labelText: 'Key Cons / Drawbacks',
                                hintText: 'e.g. Mess food below average, 36h night shifts',
                              ),
                            ),
                          ],
                        );
                },
              ),

              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitReview,
                  child: const Text('Submit Verified Rating'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

