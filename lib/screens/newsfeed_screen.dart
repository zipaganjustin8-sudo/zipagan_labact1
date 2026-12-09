import 'package:material_ui/material_ui.dart';
import '../widgets/post_card.dart';

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.avatarAsset,
    this.imageAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String? avatarAsset;
  final String? imageAsset;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: 'Justin Mae Zipagan',
      date: 'September 29',
      text: 'HBD to me! Celebration post and fresh goals ahead.',
      likes: 168,
      avatarAsset: 'assets/icons/justin_maee.png',
      imageAsset: null,
    ),
    Post(
      authorName: 'Charley Marie',
      date: 'December 2',
      text: 'Kicking off the holiday season with lights and coffee!',
      likes: 900,
      avatarAsset: 'assets/icons/charley_marie.jpg',
      imageAsset: 'assets/images/holiday.webp',
    ),
    Post(
      authorName: 'Alex Santos',
      date: 'December 1',
      text: 'sana bakasyon naaaa.',
      likes: 84,
      avatarAsset: 'assets/icons/alex.jpg',
      imageAsset: null,
    ),
    Post(
      authorName: 'Bea Villanueva',
      date: 'November 30',
      text: 'love it here',
      likes: 112,
      avatarAsset: 'assets/icons/bea.jpg',
      imageAsset: 'assets/images/cafe.jpg',
    ),
    Post(
      authorName: 'Marco Reyes',
      date: 'November 28',
      text: 'cofee?.',
      likes: 65,
      avatarAsset: 'assets/icons/marco.jpg',
      imageAsset: 'assets/images/cofee.jpg',
    ),
    Post(
      authorName: 'Trisha Mendoza',
      date: 'November 26',
      text: 'What a view!',
      likes: 143,
      avatarAsset: 'assets/icons/trisha.jpg',
      imageAsset: 'assets/images/view.jpg',
    ),
    Post(
      authorName: 'Daniel Cruz',
      date: 'November 24',
      text: 'Weekend study setup with iced matcha and notes.',
      likes: 205,
      avatarAsset: 'assets/icons/daniel.jpg',
      imageAsset: null,
    ),
    Post(
      authorName: 'Camille Navarro',
      date: 'November 21',
      text: 'with bff',
      likes: 57,
      avatarAsset: 'assets/icons/camille.jpg',
      imageAsset: 'assets/images/bff.jpg',
    ),
    Post(
      authorName: 'Paolo Bautista',
      date: 'November 18',
      text: 'pasadong midterms sanaa.',
      likes: 98,
      avatarAsset: 'assets/icons/paolo.jpg',
      imageAsset: null,
    ),
    Post(
      authorName: 'Sofia Lim',
      date: 'November 15',
      text: 'LF Iphone 18 Pro Max',
      likes: 176,
      avatarAsset: 'assets/icons/sofia.jpg',
      imageAsset: null,
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return PostCard(
          userName: post.authorName,
          date: post.date,
          postContent: post.text,
          numOfLikes: post.likes,
          profileImageUrl: post.avatarAsset,
          imageUrl: post.imageAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}