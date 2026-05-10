import '../models/event_model.dart';
import '../models/timetable_model.dart';

class DummyData {
  static final Map<String, List<ClassSlot>> weeklyTimetable = {
    'Monday': [
      ClassSlot(subject: 'Mathematics', time: '09:00 - 10:00', room: 'A-101', teacher: 'Dr. Sharma'),
      ClassSlot(subject: 'Data Structures', time: '10:15 - 11:15', room: 'B-202', teacher: 'Prof. Iyer'),
      ClassSlot(subject: 'DBMS', time: '11:30 - 12:30', room: 'C-301', teacher: 'Dr. Kapoor'),
    ],
    'Tuesday': [
      ClassSlot(subject: 'Operating Systems', time: '09:00 - 10:00', room: 'A-105', teacher: 'Dr. Mehta'),
      ClassSlot(subject: 'English', time: '10:15 - 11:15', room: 'D-101', teacher: 'Ms. Rao'),
      ClassSlot(subject: 'Lab - DSA', time: '02:00 - 04:00', room: 'Lab-1', teacher: 'Prof. Iyer'),
    ],
    'Wednesday': [
      ClassSlot(subject: 'Computer Networks', time: '09:00 - 10:00', room: 'A-101', teacher: 'Dr. Khan'),
      ClassSlot(subject: 'Mathematics', time: '10:15 - 11:15', room: 'A-101', teacher: 'Dr. Sharma'),
      ClassSlot(subject: 'Lab - DBMS', time: '02:00 - 04:00', room: 'Lab-2', teacher: 'Dr. Kapoor'),
    ],
    'Thursday': [
      ClassSlot(subject: 'Software Engineering', time: '09:00 - 10:00', room: 'B-201', teacher: 'Dr. Verma'),
      ClassSlot(subject: 'DBMS', time: '10:15 - 11:15', room: 'C-301', teacher: 'Dr. Kapoor'),
      ClassSlot(subject: 'OS', time: '11:30 - 12:30', room: 'A-105', teacher: 'Dr. Mehta'),
    ],
    'Friday': [
      ClassSlot(subject: 'AI Basics', time: '09:00 - 10:00', room: 'B-204', teacher: 'Dr. Singh'),
      ClassSlot(subject: 'Computer Networks', time: '10:15 - 11:15', room: 'A-101', teacher: 'Dr. Khan'),
      ClassSlot(subject: 'Project Work', time: '02:00 - 04:00', room: 'Lab-3', teacher: 'Dr. Verma'),
    ],
    'Saturday': [
      ClassSlot(subject: 'Seminar', time: '10:00 - 11:00', room: 'Auditorium', teacher: 'Guest'),
    ],
  };

  static final List<EventModel> events = [
    EventModel(
      title: 'TechFest 2026',
      description: 'Annual technical festival with hackathons, workshops and prizes worth ₹2L.',
      location: 'Main Auditorium',
      date: DateTime.now().add(const Duration(days: 3)),
      category: 'Tech',
    ),
    EventModel(
      title: 'Cultural Night',
      description: 'Music, dance and drama performances by students.',
      location: 'Open Air Theatre',
      date: DateTime.now().add(const Duration(days: 7)),
      category: 'Cultural',
    ),
    EventModel(
      title: 'Career Fair',
      description: 'Top companies visiting for placements and internships.',
      location: 'Sports Complex',
      date: DateTime.now().add(const Duration(days: 12)),
      category: 'Career',
    ),
    EventModel(
      title: 'Sports Meet',
      description: 'Inter-department sports tournament — register your team.',
      location: 'Stadium',
      date: DateTime.now().add(const Duration(days: 18)),
      category: 'Sports',
    ),
  ];
}
