import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _followers = 1250;
  final int _following = 340;
  bool _isFollowing = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _toggleFollow() {
    setState(() {
      _isFollowing = !_isFollowing;
      _followers += _isFollowing ? 1 : -1;
    });
  }

  Widget _buildPostsTab() {
    return ListView(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      children: const [
        PostCard(
          userName: 'Justin Mae Zipagan',
          date: 'December 7',
          postContent:
              'Review review!',
          numOfLikes: 48,
          profileImageUrl: 'assets/icons/justin_maee.png',
          imageUrl: 'assets/images/cafe.jpg',
        ),
        PostCard(
          userName: 'Justin Mae Zipagan',
          date: 'September 29',
          postContent: 'HBD to me! Celebration post and fresh goals ahead.',
          numOfLikes: 168,
          profileImageUrl: 'assets/icons/justin_maee.png',
          imageUrl: null,
        ),
      ],
    );
  }

  Widget _buildAboutTab() {
    return ListView(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      children: [
        const CustomInformation(
          name: 'Education',
          post: 'National University',
          description: 'BSIT — MWA',
          imageUrl: 'assets/icons/justin_maee.png',
        ),
        const CustomInformation(
          name: 'Location',
          post: 'Tabi Lang',
          description: 'Sampaloc',
          imageUrl: '',
        ),
        CustomInformation(
          name: 'Interests',
          post: 'Playing ML',
          description: '',
          imageUrl: '',
          trailingIcon: Icon(
            Icons.favorite,
            color: AppColors.burgundy,
            size: 22.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildPhotosTab() {
    final List<String> photoAssets = [
      'assets/images/cafe.jpg',
      'assets/images/cofee.jpg',
      'assets/images/view.jpg',
      'assets/images/bff.jpg',
    ];

    return GridView.count(
      crossAxisCount: 2,
      padding: EdgeInsets.all(12.w),
      crossAxisSpacing: 10.w,
      mainAxisSpacing: 10.h,
      children: photoAssets.map((assetPath) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: Image.asset(
            assetPath,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              color: AppColors.lightGrey,
              alignment: Alignment.center,
              child: const Icon(
                Icons.image_not_supported,
                color: AppColors.burgundy,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Localizations(
      locale: const Locale('en', 'US'),
      delegates: const <LocalizationsDelegate<dynamic>>[
        DefaultMaterialLocalizations.delegate,
        DefaultWidgetsLocalizations.delegate,
      ],
      child: Container(
        color: AppColors.background,
        child: Column(
          children: [
            Container(
              color: AppColors.white,
              padding: EdgeInsets.all(14.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 150.h,
                    width: double.infinity,
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10.r),
                          child: Image.asset(
                            'assets/images/view.jpg',
                            width: double.infinity,
                            height: 115.h,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => Container(
                              height: 115.h,
                              color: AppColors.burgundy.withValues(alpha: 0.2),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 12.w,
                          bottom: 0,
                          child: CircleAvatar(
                            radius: 36.r,
                            backgroundColor: AppColors.white,
                            child: CircleAvatar(
                              radius: 33.r,
                              backgroundImage: const AssetImage(
                                'assets/icons/justin_maee.png',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 8.h),
                  CustomText(
                    text: 'Justin Mae Zipagan',
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      CustomText(
                        text: '$_followers ',
                        fontSize: 13.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      CustomText(
                        text: 'followers',
                        fontSize: 13.sp,
                        color: AppColors.grey,
                      ),
                      SizedBox(width: 8.w),
                      Icon(Icons.circle, size: 5.sp, color: AppColors.grey),
                      SizedBox(width: 8.w),
                      CustomText(
                        text: '$_following ',
                        fontSize: 13.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      CustomText(
                        text: 'following',
                        fontSize: 13.sp,
                        color: AppColors.grey,
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          buttonType: _isFollowing ? 'outlined' : 'elevated',
                          buttonName: _isFollowing ? 'Following' : 'Follow',
                          fontColor: _isFollowing
                              ? AppColors.burgundy
                              : AppColors.white,
                          onPressed: _toggleFollow,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: CustomButton(
                          buttonType: 'outlined',
                          buttonName: 'Message',
                          fontColor: AppColors.burgundy,
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content:
                                    Text('Profile message action triggered'),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              color: AppColors.white,
              child: TabBar(
                controller: _tabController,
                labelColor: AppColors.burgundy,
                unselectedLabelColor: AppColors.grey,
                indicatorColor: AppColors.burgundy,
                tabs: const [
                  Tab(text: 'Posts'),
                  Tab(text: 'About'),
                  Tab(text: 'Photos'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildPostsTab(),
                  _buildAboutTab(),
                  _buildPhotosTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}