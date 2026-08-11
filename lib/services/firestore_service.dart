import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/college_model.dart';
import '../models/contact_message_model.dart';
import '../models/event_model.dart';
import '../models/internship_model.dart';
import '../models/review_model.dart';

import 'package:firebase_core/firebase_core.dart';

/// Wraps all Firestore reads/writes used by the app so screens never talk
/// to `cloud_firestore` directly. Makes it trivial to unit test screens
/// with a fake implementation later.
class FirestoreService {
  FirestoreService({FirebaseFirestore? firestore})
      : _customDb = firestore;

  final FirebaseFirestore? _customDb;

  FirebaseFirestore? get _db {
    if (_customDb != null) return _customDb;
    try {
      return Firebase.apps.isNotEmpty ? FirebaseFirestore.instance : null;
    } catch (_) {
      return null;
    }
  }

  CollectionReference<Map<String, dynamic>>? get _colleges =>
      _db?.collection('colleges');

  CollectionReference<Map<String, dynamic>>? get _reviews =>
      _db?.collection('reviews');

  CollectionReference<Map<String, dynamic>>? get _events =>
      _db?.collection('events');

  CollectionReference<Map<String, dynamic>>? get _internships =>
      _db?.collection('internships');

  CollectionReference<Map<String, dynamic>>? get _contactMessages =>
      _db?.collection('contact_messages');


  // ---------------------------------------------------------------------
  // Colleges
  // ---------------------------------------------------------------------

  /// Live stream of medical colleges sorted by average rating.
  Stream<List<CollegeModel>> watchColleges() {
    try {
      final col = _colleges;
      if (col == null) return Stream.value(<CollegeModel>[]);
      return col.orderBy('rating', descending: true).snapshots().map(
            (snap) => snap.docs.map(CollegeModel.fromFirestore).toList(),
          ).handleError((_) => <CollegeModel>[]);
    } catch (_) {
      return Stream.value(<CollegeModel>[]);
    }
  }

  // ---------------------------------------------------------------------
  // Reviews & Ratings
  // ---------------------------------------------------------------------

  /// Live stream of reviews for a specific college.
  Stream<List<ReviewModel>> watchCollegeReviews(String collegeId) {
    try {
      final rev = _reviews;
      if (rev == null) return Stream.value(<ReviewModel>[]);
      return rev
          .where('collegeId', isEqualTo: collegeId)
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map((snap) => snap.docs.map(ReviewModel.fromFirestore).toList())
          .handleError((_) => <ReviewModel>[]);
    } catch (_) {
      return Stream.value(<ReviewModel>[]);
    }
  }

  /// Live stream of recent reviews across all medical colleges.
  Stream<List<ReviewModel>> watchRecentReviews() {
    try {
      final rev = _reviews;
      if (rev == null) return Stream.value(<ReviewModel>[]);
      return rev
          .orderBy('createdAt', descending: true)
          .limit(10)
          .snapshots()
          .map((snap) => snap.docs.map(ReviewModel.fromFirestore).toList())
          .handleError((_) => <ReviewModel>[]);
    } catch (_) {
      return Stream.value(<ReviewModel>[]);
    }
  }

  /// Submits a new college review and updates college aggregate ratings using a transaction.
  Future<void> submitReview(ReviewModel review) async {
    try {
      final rev = _reviews;
      final col = _colleges;
      final db = _db;
      if (rev == null || col == null || db == null) return;

      final reviewRef = rev.doc();
      final collegeQuery = await col
          .where('name', isEqualTo: review.collegeName)
          .limit(1)
          .get();

      if (collegeQuery.docs.isNotEmpty) {
        final collegeDoc = collegeQuery.docs.first;
        final collegeRef = col.doc(collegeDoc.id);

        await db.runTransaction((transaction) async {
          final snap = await transaction.get(collegeRef);
          if (snap.exists) {
            final data = snap.data() ?? {};
            final oldCount = (data['reviewsCount'] as num?)?.toInt() ?? 0;
            final newCount = oldCount + 1;

            final oldOverall = (data['rating'] as num?)?.toDouble() ?? 4.0;
            final newOverall = ((oldOverall * oldCount) + review.overallRating) / newCount;

            final oldHostel = (data['hostelRating'] as num?)?.toDouble() ?? 4.0;
            final newHostel = ((oldHostel * oldCount) + review.hostelRating) / newCount;

            final oldStipend = (data['stipendRating'] as num?)?.toDouble() ?? 4.0;
            final newStipend = ((oldStipend * oldCount) + review.stipendRating) / newCount;

            final oldToxicity = (data['toxicityRating'] as num?)?.toDouble() ?? 3.5;
            final newToxicity = ((oldToxicity * oldCount) + review.toxicityRating) / newCount;

            final oldExposure = (data['exposureRating'] as num?)?.toDouble() ?? 4.0;
            final newExposure = ((oldExposure * oldCount) + review.exposureRating) / newCount;

            final oldAcademics = (data['academicsRating'] as num?)?.toDouble() ?? 4.0;
            final newAcademics = ((oldAcademics * oldCount) + review.academicsRating) / newCount;

            transaction.set(reviewRef, review.toMap());
            transaction.update(collegeRef, {
              'reviewsCount': newCount,
              'rating': double.parse(newOverall.toStringAsFixed(1)),
              'hostelRating': double.parse(newHostel.toStringAsFixed(1)),
              'stipendRating': double.parse(newStipend.toStringAsFixed(1)),
              'toxicityRating': double.parse(newToxicity.toStringAsFixed(1)),
              'exposureRating': double.parse(newExposure.toStringAsFixed(1)),
              'academicsRating': double.parse(newAcademics.toStringAsFixed(1)),
            });
          }
        });
      } else {
        await reviewRef.set(review.toMap());
      }
    } catch (_) {}
  }

  // ---------------------------------------------------------------------
  // Events
  // ---------------------------------------------------------------------

  /// Live stream of events, soonest first.
  Stream<List<EventModel>> watchEvents() {
    try {
      final ev = _events;
      if (ev == null) return Stream.value(<EventModel>[]);
      return ev.orderBy('date', descending: false).snapshots().map(
            (snap) => snap.docs.map(EventModel.fromFirestore).toList(),
          ).handleError((_) => <EventModel>[]);
    } catch (_) {
      return Stream.value(<EventModel>[]);
    }
  }

  // ---------------------------------------------------------------------
  // Internships / Programs (the "InternsHub-style" listing section)
  // ---------------------------------------------------------------------

  /// Live stream of internship/training programs, newest first.
  Stream<List<InternshipModel>> watchInternships() {
    try {
      final intern = _internships;
      if (intern == null) return Stream.value(<InternshipModel>[]);
      return intern
          .orderBy('postedAt', descending: true)
          .snapshots()
          .map((snap) => snap.docs.map(InternshipModel.fromFirestore).toList())
          .handleError((_) => <InternshipModel>[]);
    } catch (_) {
      return Stream.value(<InternshipModel>[]);
    }
  }

  // ---------------------------------------------------------------------
  // Contact form
  // ---------------------------------------------------------------------

  Future<void> submitContactMessage(ContactMessageModel message) async {
    try {
      final msg = _contactMessages;
      if (msg != null) {
        await msg.add(message.toMap());
      }
    } catch (_) {}
  }
}



