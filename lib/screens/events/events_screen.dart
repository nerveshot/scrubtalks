import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/event_model.dart';
import '../../services/firestore_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/event_card.dart';
import '../../widgets/section_title.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  static final List<EventModel> _sampleEvents = [
    EventModel(
      id: '1',
      title: 'CRMI Rotation Strategy & Stipend Rights Webinar',
      description:
          'Join senior FMGE resident doctors as we breakdown NMC guidelines for compulsory internship, stipend policies across states, and how to select rotations.',
      date: DateTime.now().add(const Duration(days: 5, hours: 3)),
      location: 'Live Zoom & YouTube Stream',
      registrationUrl: 'https://zoom.us/j/kabilafmgs',
    ),
    EventModel(
      id: '2',
      title: 'Hands-on Clinical Skills Workshop: Emergency & ICU Duty',
      description:
          'Interactive session covering ABG analysis, ventilator modes, central lines, and handling code blue calls during night shifts.',
      date: DateTime.now().add(const Duration(days: 12, hours: 5)),
      location: 'Kabila Medical Hub, Delhi & Online',
      registrationUrl: 'https://kabilafmgs.org/rsvp',
    ),
    EventModel(
      id: '3',
      title: 'NEET-PG & INI-CET Preparation Roadmap for Interns',
      description:
          'Balancing 12-hour hospital duties with high-yield study schedules. Subject wise weightage and mock test strategies.',
      date: DateTime.now().subtract(const Duration(days: 14)),
      location: 'Recorded Webinar',
      registrationUrl: 'https://youtube.com/kabilafmgs',
    ),
  ];


  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = Breakpoints.isMobile(width);
    final hPad = isMobile ? 20.0 : 52.0;
    final firestoreService = context.read<FirestoreService>();

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 48),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionTitle(
              title: 'Webinars & Clinical Events',
              subtitle:
                  'Workshops, panel discussions, and meet-ups for the KabilaFMGs community — hosted live every month.',
            ),
            const SizedBox(height: 32),
            StreamBuilder<List<EventModel>>(
              stream: firestoreService.watchEvents(),
              builder: (context, snapshot) {
                final eventsFromStream = snapshot.data ?? [];
                final events = eventsFromStream.isNotEmpty
                    ? eventsFromStream
                    : _sampleEvents;

                final crossAxisCount = isMobile ? 1 : (width < 1200 ? 2 : 3);
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: events.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    childAspectRatio: isMobile ? 0.65 : (width < 1200 ? 0.68 : 0.85),

                  ),


                  itemBuilder: (context, i) => EventCard(event: events[i]),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

