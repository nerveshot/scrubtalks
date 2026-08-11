import 'package:cloud_firestore/cloud_firestore.dart';

/// Represents a single event document stored in the `events` collection.
class EventModel {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String location;
  final String? imageUrl;
  final String? registrationUrl;

  const EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.location,
    this.imageUrl,
    this.registrationUrl,
  });

  bool get isUpcoming => date.isAfter(DateTime.now());

  factory EventModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    return EventModel(
      id: doc.id,
      title: (data['title'] as String?) ?? 'Untitled event',
      description: (data['description'] as String?) ?? '',
      date: (data['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
      location: (data['location'] as String?) ?? 'TBA',
      imageUrl: data['imageUrl'] as String?,
      registrationUrl: data['registrationUrl'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'date': Timestamp.fromDate(date),
      'location': location,
      'imageUrl': imageUrl,
      'registrationUrl': registrationUrl,
    };
  }
}
