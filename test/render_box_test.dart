import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scrubtalks/screens/about/about_screen.dart';
import 'package:scrubtalks/screens/colleges/colleges_screen.dart';
import 'package:scrubtalks/screens/community/community_screen.dart';
import 'package:scrubtalks/screens/contact/contact_screen.dart';
import 'package:scrubtalks/screens/events/events_screen.dart';
import 'package:scrubtalks/screens/home/home_screen.dart';
import 'package:scrubtalks/screens/internships/internships_screen.dart';
import 'package:scrubtalks/services/auth_service.dart';
import 'package:scrubtalks/services/firestore_service.dart';
import 'package:scrubtalks/widgets/app_shell.dart';
import 'package:scrubtalks/widgets/auth_dialog.dart';
import 'package:scrubtalks/widgets/college_detail_dialog.dart';
import 'package:scrubtalks/widgets/review_dialog.dart';
import 'package:scrubtalks/models/contact_message_model.dart';
import 'package:scrubtalks/models/event_model.dart';
import 'package:scrubtalks/models/internship_model.dart';

import 'package:provider/provider.dart';


import 'package:scrubtalks/models/college_model.dart';
import 'package:scrubtalks/models/review_model.dart';

class FakeFirestoreService implements FirestoreService {
  @override
  Stream<List<CollegeModel>> watchColleges() => Stream.value([]);

  @override
  Stream<List<ReviewModel>> watchCollegeReviews(String collegeId) => Stream.value([]);

  @override
  Stream<List<ReviewModel>> watchRecentReviews() => Stream.value([]);

  @override
  Future<void> submitReview(ReviewModel review) async {}

  @override
  Stream<List<EventModel>> watchEvents() => Stream.value([]);

  @override
  Stream<List<InternshipModel>> watchInternships() => Stream.value([]);

  @override
  Future<void> submitContactMessage(ContactMessageModel message) async {}
}


void main() {
  Widget buildApp(Widget child, Size size) {
    return MultiProvider(
      providers: [
        Provider<FirestoreService>(create: (_) => FakeFirestoreService()),
        ChangeNotifierProvider<AuthService>(create: (_) => AuthService()),
      ],
      child: MaterialApp(


        home: MediaQuery(
          data: MediaQueryData(size: size),
          child: SizedBox(
            width: size.width,
            height: size.height,
            child: AppShell(child: child),
          ),
        ),
      ),
    );
  }

  group('RenderBox & Overflow Checks', () {
    final viewports = [
      const Size(360, 640), // Mobile
      const Size(768, 1024), // Tablet
      const Size(1440, 900), // Desktop
    ];

    for (final size in viewports) {
      testWidgets('HomeScreen at ${size.width}x${size.height}', (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(buildApp(const HomeScreen(), size));



        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });

      testWidgets('CollegesScreen at ${size.width}x${size.height}', (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(buildApp(const CollegesScreen(), size));

        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });


      testWidgets('CommunityScreen at ${size.width}x${size.height}', (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(buildApp(const CommunityScreen(), size));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });

      testWidgets('EventsScreen at ${size.width}x${size.height}', (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(buildApp(const EventsScreen(), size));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });

      testWidgets('InternshipsScreen at ${size.width}x${size.height}', (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(buildApp(const InternshipsScreen(), size));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });

      testWidgets('AboutScreen at ${size.width}x${size.height}', (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(buildApp(const AboutScreen(), size));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });

      testWidgets('ContactScreen at ${size.width}x${size.height}', (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(buildApp(const ContactScreen(), size));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });

      testWidgets('AuthDialog at ${size.width}x${size.height}', (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(buildApp(const SizedBox(), size));

        final BuildContext context = tester.element(find.byType(AppShell));
        AuthDialog.show(context);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });

      testWidgets('ReviewDialog at ${size.width}x${size.height}', (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(buildApp(const ReviewDialog(), size));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });

      testWidgets('CollegeDetailDialog at ${size.width}x${size.height}', (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(buildApp(
          const CollegeDetailDialog(
            name: 'Grant Medical College',
            location: 'Mumbai, Maharashtra',
            type: 'Government',
            rating: 4.8,
            reviews: 142,
            stipend: '₹ 18,000/mo',
          ),
          size,
        ));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  });
}
