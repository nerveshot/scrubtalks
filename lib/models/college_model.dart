import 'package:cloud_firestore/cloud_firestore.dart';

class CollegeModel {
  final String id;
  final String name;
  final String location;
  final String state;
  final String type; // 'Government', 'Private'
  final double rating;
  final double hostelRating;
  final double stipendRating;
  final double toxicityRating; // 1 = Severe Toxicity, 5 = Low Toxicity
  final double exposureRating;
  final double academicsRating;
  final int reviewsCount;
  final String stipend;

  const CollegeModel({
    required this.id,
    required this.name,
    required this.location,
    required this.state,
    required this.type,
    required this.rating,
    required this.hostelRating,
    required this.stipendRating,
    required this.toxicityRating,
    required this.exposureRating,
    required this.academicsRating,
    required this.reviewsCount,
    required this.stipend,
  });

  factory CollegeModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    return CollegeModel(
      id: doc.id,
      name: (data['name'] as String?) ?? 'Medical College',
      location: (data['location'] as String?) ?? '',
      state: (data['state'] as String?) ?? 'India',
      type: (data['type'] as String?) ?? 'Government',
      rating: (data['rating'] as num?)?.toDouble() ?? 4.5,
      hostelRating: (data['hostelRating'] as num?)?.toDouble() ?? 4.0,
      stipendRating: (data['stipendRating'] as num?)?.toDouble() ?? 4.2,
      toxicityRating: (data['toxicityRating'] as num?)?.toDouble() ?? 3.8,
      exposureRating: (data['exposureRating'] as num?)?.toDouble() ?? 4.7,
      academicsRating: (data['academicsRating'] as num?)?.toDouble() ?? 4.1,
      reviewsCount: (data['reviewsCount'] as num?)?.toInt() ?? 0,
      stipend: (data['stipend'] as String?) ?? '₹0/mo',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'location': location,
      'state': state,
      'type': type,
      'rating': rating,
      'hostelRating': hostelRating,
      'stipendRating': stipendRating,
      'toxicityRating': toxicityRating,
      'exposureRating': exposureRating,
      'academicsRating': academicsRating,
      'reviewsCount': reviewsCount,
      'stipend': stipend,
    };
  }
}
