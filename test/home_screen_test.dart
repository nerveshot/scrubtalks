import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scrubtalks/screens/home/home_screen.dart';
import 'package:scrubtalks/services/auth_service.dart';
import 'package:scrubtalks/widgets/app_shell.dart';

import 'package:provider/provider.dart';

void main() {
  testWidgets('home screen shows ScrubTalks branding and medical college reviews',
      (tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<AuthService>(create: (_) => AuthService()),
        ],
        child: const MaterialApp(
          home: AppShell(child: HomeScreen()),
        ),
      ),
    );

    expect(find.textContaining('ScrubTalks'), findsWidgets);

    expect(
        find.text('Unfiltered Medical College Reviews & Ratings by Doctors'),
        findsOneWidget);
    expect(find.text('Highest Rated Colleges'), findsOneWidget);
  });
}



