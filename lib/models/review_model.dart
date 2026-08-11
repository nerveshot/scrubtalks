import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewModel {
  final String id;
  final String collegeId;
  final String collegeName;
  final String userId;
  final String userName;
  final String doctorRole; // 'MBBS Student', 'CRMI Intern', 'Resident Doctor'
  final double overallRating;
  final double hostelRating;
  final double stipendRating;
  final double toxicityRating; // 1 = Severe Toxicity, 5 = Supportive Culture
  final double exposureRating;
  final double academicsRating;
  final String stipendAmount;
  final String comment;
  final String pros;
  final String cons;
  final bool isVerified;
  final DateTime createdAt;

  const ReviewModel({
    required this.id,
    required this.collegeId,
    required this.collegeName,
    required this.userId,
    required this.userName,
    required this.doctorRole,
    required this.overallRating,
    required this.hostelRating,
    required this.stipendRating,
    required this.toxicityRating,
    required this.exposureRating,
    required this.academicsRating,
    required this.stipendAmount,
    required this.comment,
    required this.pros,
    required this.cons,
    this.isVerified = true,
    required this.createdAt,
  });

  factory ReviewModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    return ReviewModel(
      id: doc.id,
      collegeId: (data['collegeId'] as String?) ?? '',
      collegeName: (data['collegeName'] as String?) ?? '',
      userId: (data['userId'] as String?) ?? '',
      userName: (data['userName'] as String?) ?? 'Verified Doctor',
      doctorRole: (data['doctorRole'] as String?) ?? 'CRMI Intern',
      overallRating: (data['overallRating'] as num?)?.toDouble() ?? 4.0,
      hostelRating: (data['hostelRating'] as num?)?.toDouble() ?? 4.0,
      stipendRating: (data['stipendRating'] as num?)?.toDouble() ?? 4.0,
      toxicityRating: (data['toxicityRating'] as num?)?.toDouble() ?? 3.5,
      exposureRating: (data['exposureRating'] as num?)?.toDouble() ?? 4.5,
      academicsRating: (data['academicsRating'] as num?)?.toDouble() ?? 4.0,
      stipendAmount: (data['stipendAmount'] as String?) ?? '₹0/mo',
      comment: (data['comment'] as String?) ?? '',
      pros: (data['pros'] as String?) ?? '',
      cons: (data['cons'] as String?) ?? '',
      isVerified: (data['isVerified'] as bool?) ?? true,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'collegeId': collegeId,
      'collegeName': collegeName,
      'userId': userId,
      'userName': userName,
      'doctorRole': doctorRole,
      'overallRating': overallRating,
      'hostelRating': hostelRating,
      'stipendRating': stipendRating,
      'toxicityRating': toxicityRating,
      'exposureRating': exposureRating,
      'academicsRating': academicsRating,
      'stipendAmount': stipendAmount,
      'comment': comment,
      'pros': pros,
      'cons': cons,
      'isVerified': isVerified,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}
