import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? timeAgo;
  final String? imageUrl;
  final Widget? trailingIcon;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.timeAgo,
    this.imageUrl,
    this.trailingIcon,
  });

  Widget _buildLeadingMedia() {
    final String path = (imageUrl ?? '').trim();
    if (path.isEmpty) {
      return CircleAvatar(
        radius: 22.r,
        backgroundColor: AppColors.burgundy.withValues(alpha: 0.12),
        child: Icon(Icons.info_outline, color: AppColors.burgundy, size: 22.sp),
      );
    }

    final bool isNetwork =
        path.startsWith('http://') || path.startsWith('https://');

    return CircleAvatar(
      radius: 22.r,
      backgroundColor: AppColors.lightGrey,
      child: ClipOval(
        child: isNetwork
            ? Image.network(
                path,
                width: 44.r,
                height: 44.r,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Icon(
                  Icons.broken_image_outlined,
                  color: AppColors.burgundy,
                  size: 20.sp,
                ),
              )
            : Image.asset(
                path,
                width: 44.r,
                height: 44.r,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Icon(
                  Icons.person,
                  color: AppColors.burgundy,
                  size: 20.sp,
                ),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColors.lightGrey),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLeadingMedia(),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                SizedBox(height: 2.h),
                CustomText(
                  text: post,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.burgundy,
                ),
                SizedBox(height: 4.h),
                CustomText(
                  text: description,
                  fontSize: 13.sp,
                  color: AppColors.grey,
                ),
                if (timeAgo != null && timeAgo!.trim().isNotEmpty) ...[
                  SizedBox(height: 4.h),
                  CustomText(
                    text: timeAgo!,
                    fontSize: 11.sp,
                    color: AppColors.grey,
                  ),
                ],
              ],
            ),
          ),
          if (trailingIcon != null) ...[
            SizedBox(width: 8.w),
            trailingIcon!,
          ],
        ],
      ),
    );
  }
}