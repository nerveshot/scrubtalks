import 'package:cloud_firestore/cloud_firestore.dart';

/// Represents an internship / training program document stored in the
/// `internships` collection. This powers the internship listing section
/// (cards + category filter + apply link) shown on the Internships page.
class InternshipModel {
  final String id;
  final String title;
  final String category; // e.g. "Clinical", "Research", "Observership"
  final String description;
  final String duration; // e.g. "4 weeks"
  final String mode; // "Online" | "In-person" | "Hybrid"
  final String? applyUrl;
  final bool isOpen;
  final DateTime? postedAt;

  const InternshipModel({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.duration,
    required this.mode,
    this.applyUrl,
    this.isOpen = true,
    this.postedAt,
  });

  factory InternshipModel.fromFirestore(
      DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    return InternshipModel(
      id: doc.id,
      title: (data['title'] as String?) ?? 'Untitled program',
      category: (data['category'] as String?) ?? 'General',
      description: (data['description'] as String?) ?? '',
      duration: (data['duration'] as String?) ?? '—',
      mode: (data['mode'] as String?) ?? 'Online',
      applyUrl: data['applyUrl'] as String?,
      isOpen: (data['isOpen'] as bool?) ?? true,
      postedAt: (data['postedAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'description': description,
      'duration': duration,
      'mode': mode,
      'applyUrl': applyUrl,
      'isOpen': isOpen,
      'postedAt':
          postedAt != null ? Timestamp.fromDate(postedAt!) : FieldValue.serverTimestamp(),
    };
  }
}
