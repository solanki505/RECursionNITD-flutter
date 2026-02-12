import '../models/contest.dart';
import '../models/event.dart';
import '../models/resource_item.dart';

class ApiService {
  const ApiService();

  List<Contest> fetchContests() {
    return const [
      Contest(
        title: 'RECode 28.0',
        level: 'Medium',
        date: 'Feb 20, 2026',
        timeRange: '9:00 PM - 11:00 PM',
        price: 'Rs 5000',
        registered: '250',
        isLiveSoon: true,
      ),
      Contest(
        title: 'Alohomora 2026',
        level: 'Hard',
        date: 'Mar 12, 2026',
        timeRange: '8:00 PM - 10:30 PM',
        price: 'Rs 7500',
        registered: '180',
        isLiveSoon: false,
      ),
      Contest(
        title: 'Freshers Sprint',
        level: 'Easy',
        date: 'Apr 3, 2026',
        timeRange: '6:00 PM - 7:30 PM',
        price: 'Free',
        registered: '410',
        isLiveSoon: false,
      ),
    ];
  }

  List<ClubEvent> fetchEvents() {
    return const [
      ClubEvent(
        title: 'Advanced DSA Workshop',
        type: 'Workshop',
        date: 'Feb 25, 2026',
        duration: '3 hours',
        registered: '150',
      ),
      ClubEvent(
        title: 'Career Guidance Session',
        type: 'Talk',
        date: 'Mar 2, 2026',
        duration: '2 hours',
        registered: '200',
      ),
      ClubEvent(
        title: 'Open Source Night',
        type: 'Meetup',
        date: 'Mar 15, 2026',
        duration: '2.5 hours',
        registered: '90',
      ),
    ];
  }

  List<ResourceItem> fetchResources() {
    return const [
      ResourceItem(
        title: 'Arrays & Strings',
        category: 'Data Structures',
        icon: 'book',
      ),
      ResourceItem(
        title: 'Trees & Graphs',
        category: 'Data Structures',
        icon: 'book',
      ),
      ResourceItem(
        title: 'Dynamic Programming',
        category: 'Data Structures',
        icon: 'book',
      ),
      ResourceItem(
        title: 'Sorting & Searching',
        category: 'Algorithms',
        icon: 'book',
      ),
      ResourceItem(
        title: 'Greedy Patterns',
        category: 'Algorithms',
        icon: 'book',
      ),
    ];
  }
}
