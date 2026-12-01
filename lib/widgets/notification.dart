import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class NotificationItem extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? avatarAsset;
  final String? timeAgo;

  const NotificationItem({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarAsset,
    this.timeAgo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          bottom: BorderSide(
            color: AppColors.lightGrey,
            width: 1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 22.r,
            backgroundColor: AppColors.facebookBlue.withOpacity(0.15),
            backgroundImage: (avatarAsset != null && avatarAsset!.trim().isNotEmpty)
                ? AssetImage(avatarAsset!)
                : null,
            child: (avatarAsset == null || avatarAsset!.trim().isEmpty)
                ? Icon(
                    Icons.notifications,
                    color: AppColors.facebookBlue,
                    size: 22.sp,
                  )
                : null,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
                SizedBox(height: 2.h),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.facebookBlue,
                ),
                SizedBox(height: 4.h),
                CustomText(
                  text: description,
                  fontSize: 12.5,
                  color: AppColors.grey,
                ),
                if (timeAgo != null && timeAgo!.trim().isNotEmpty) ...[
                  SizedBox(height: 4.h),
                  CustomText(
                    text: timeAgo!,
                    fontSize: 11,
                    color: AppColors.grey,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}