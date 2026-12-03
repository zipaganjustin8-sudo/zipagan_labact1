import 'package:material_ui/material_ui.dart';
import '../constants.dart';
import '../widgets/notification.dart';

class _NotificationEntry {
  const _NotificationEntry({
    required this.name,
    required this.post,
    required this.description,
    required this.timeAgo,
    this.avatarAsset,
  });

  final String name;
  final String post;
  final String description;
  final String timeAgo;
  final String? avatarAsset;
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static final List<_NotificationEntry> _notifications = [
    const _NotificationEntry(
      name: 'Charley Marie',
      post: 'Birthday Post (September 29)',
      description:
          'Charley Marie commented: "Happy birthday Justin!! Deserve mag-celebrate!"',
      timeAgo: 'Just now',
      avatarAsset: 'assets/icons/charley_marie.jpg',
    ),
    const _NotificationEntry(
      name: 'Riane',
      post: 'Birthday Post (September 29)',
      description:
          'Riane commented: "Happiest birthday!! Libre naman dyan!"',
      timeAgo: '3m ago',
      avatarAsset: 'assets/icons/riane.jpg',
    ),
    const _NotificationEntry(
      name: 'Alex Santos',
      post: 'Birthday Post (September 29)',
      description:
          'Alex Santos commented: "HBD Justin! More blessings and smooth sem ahead!"',
      timeAgo: '8m ago',
      avatarAsset: 'assets/icons/alex.jpg',
    ),
    const _NotificationEntry(
      name: 'Bea Villanueva',
      post: 'Birthday Post (September 29)',
      description:
          'Bea Villanueva commented: "Happy birthday girl! Coffee date soon!"',
      timeAgo: '14m ago',
      avatarAsset: 'assets/icons/bea.jpg',
    ),
    const _NotificationEntry(
      name: 'Marco Reyes',
      post: 'Birthday Post (September 29)',
      description:
          'Marco Reyes commented: "HBD! Tara kape pang-celebrate!"',
      timeAgo: '21m ago',
      avatarAsset: 'assets/icons/marco.jpg',
    ),
    const _NotificationEntry(
      name: 'Trisha Mendoza',
      post: 'Birthday Post (September 29)',
      description:
          'Trisha Mendoza commented: "Happy birthday Justin! Wishing you all the best!"',
      timeAgo: '30m ago',
      avatarAsset: 'assets/icons/trisha.jpg',
    ),
    const _NotificationEntry(
      name: 'Daniel Cruz',
      post: 'Birthday Post (September 29)',
      description:
          'Daniel Cruz commented: "Happy birthday! Solid ng fresh goals!"',
      timeAgo: '42m ago',
      avatarAsset: 'assets/icons/daniel.jpg',
    ),
    const _NotificationEntry(
      name: 'Camille Navarro',
      post: 'Birthday Post (September 29)',
      description:
          'Camille Navarro commented: "Happy birthday bff! Love you always!"',
      timeAgo: '55m ago',
      avatarAsset: 'assets/icons/camille.jpg',
    ),
    const _NotificationEntry(
      name: 'Paolo Bautista',
      post: 'Birthday Post (September 29)',
      description:
          'Paolo Bautista commented: "HBD Justin! Good luck din sa finals!"',
      timeAgo: '1h ago',
      avatarAsset: 'assets/icons/paolo.jpg',
    ),
    const _NotificationEntry(
      name: 'Sofia Lim',
      post: 'Birthday Post (September 29)',
      description:
          'Sofia Lim commented: "Happiest birthday!! Enjoy your special day!"',
      timeAgo: '2h ago',
      avatarAsset: 'assets/icons/sofia.jpg',
    ),
    const _NotificationEntry(
      name: 'Charley Marie',
      post: 'Holiday Season Lights & Coffee',
      description:
          'Charley Marie shared a new photo on your newsfeed.',
      timeAgo: '3h ago',
      avatarAsset: 'assets/icons/charley_marie.jpg',
    ),
    const _NotificationEntry(
      name: 'Riane',
      post: 'Birthday Post (September 29)',
      description:
          'Riane reacted ❤️ to your birthday post.',
      timeAgo: '4h ago',
      avatarAsset: 'assets/icons/riane.jpg',
    ),
    const _NotificationEntry(
      name: 'Alex Santos',
      post: 'sana bakasyon naaaa.',
      description:
          'Alex Santos posted a new status update on JustInFeed.',
      timeAgo: '5h ago',
      avatarAsset: 'assets/icons/alex.jpg',
    ),
    const _NotificationEntry(
      name: 'Bea Villanueva',
      post: 'love it here',
      description:
          'Bea Villanueva uploaded a new cafe photo.',
      timeAgo: '6h ago',
      avatarAsset: 'assets/icons/bea.jpg',
    ),
    const _NotificationEntry(
      name: 'Marco Reyes',
      post: 'cofee?.',
      description:
          'Marco Reyes invited friends to grab coffee.',
      timeAgo: '8h ago',
      avatarAsset: 'assets/icons/marco.jpg',
    ),
    const _NotificationEntry(
      name: 'Trisha Mendoza',
      post: 'What a view!',
      description:
          'Trisha Mendoza shared a scenic photo on JustInFeed.',
      timeAgo: '10h ago',
      avatarAsset: 'assets/icons/trisha.jpg',
    ),
    const _NotificationEntry(
      name: 'Daniel Cruz',
      post: 'Weekend study setup',
      description:
          'Daniel Cruz shared his study session update.',
      timeAgo: '12h ago',
      avatarAsset: 'assets/icons/daniel.jpg',
    ),
    const _NotificationEntry(
      name: 'Camille Navarro',
      post: 'with bff',
      description:
          'Camille Navarro tagged you in a photo update.',
      timeAgo: '1d ago',
      avatarAsset: 'assets/icons/camille.jpg',
    ),
    const _NotificationEntry(
      name: 'Paolo Bautista',
      post: 'pasadong midterms sanaa.',
      description:
          'Paolo Bautista posted a new update on JustInFeed.',
      timeAgo: '1d ago',
      avatarAsset: 'assets/icons/paolo.jpg',
    ),
    const _NotificationEntry(
      name: 'Sofia Lim',
      post: 'LF Iphone 18 Pro Max',
      description:
          'Sofia Lim posted a new listing on JustInFeed.',
      timeAgo: '2d ago',
      avatarAsset: 'assets/icons/sofia.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      child: ListView.builder(
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return NotificationItem(
            name: item.name,
            post: item.post,
            description: item.description,
            timeAgo: item.timeAgo,
            avatarAsset: item.avatarAsset,
          );
        },
      ),
    );
  }
}