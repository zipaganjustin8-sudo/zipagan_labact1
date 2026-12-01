import 'package:material_ui/material_ui.dart';
import '../constants.dart';
import '../widgets/custom_text.dart';
import '../widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const CustomText(
          text: 'Notifications',
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColors.facebookBlue,
        ),
        backgroundColor: AppColors.white,
        elevation: 1,
      ),
      body: ListView(
        children: const [
          NotificationItem(
            name: 'Charley Marie',
            post: 'Uploaded a new photo',
            description: 'Charley Marie shared a new post on your newsfeed.',
            timeAgo: 'Just now',
          ),
        ],
      ),
    );
  }
}