import 'package:cloud_firestore/cloud_firestore.dart';

/// A message submitted through the Contact Us form, stored in the
/// `contact_messages` collection.
class ContactMessageModel {
  final String name;
  final String email;
  final String phone;
  final String message;
  final DateTime submittedAt;

  const ContactMessageModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.message,
    required this.submittedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'message': message,
      'submittedAt': Timestamp.fromDate(submittedAt),
    };
  }
}
