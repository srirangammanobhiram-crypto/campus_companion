import 'package:flutter/material.dart';
import '../services/dummy_data.dart';
import '../widgets/event_card.dart';

class EventsScreen extends StatelessWidget {
  final bool embedded;
  const EventsScreen({super.key, this.embedded = false});

  @override
  Widget build(BuildContext context) {
    final events = DummyData.events;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upcoming Events'),
        automaticallyImplyLeading: !embedded,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: events.length,
        itemBuilder: (_, i) => EventCard(event: events[i]),
      ),
    );
  }
}
