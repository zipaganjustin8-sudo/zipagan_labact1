import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String date;
  final String postContent;
  final int numOfLikes;
  final String? profileImageUrl;
  final String? imageUrl;
  final VoidCallback? onLike;

  const PostCard({
    super.key,
    required this.userName,
    required this.date,
    required this.postContent,
    required this.numOfLikes,
    this.profileImageUrl,
    this.imageUrl,
    this.onLike,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  final TextEditingController _commentController = TextEditingController();
  final FocusNode _commentFocusNode = FocusNode();
  final List<String> _comments = [];

  @override
  void dispose() {
    _commentController.dispose();
    _commentFocusNode.dispose();
    super.dispose();
  }

  void _addComment() {
    final String text = _commentController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _comments.add(text);
      _commentController.clear();
    });
  }

  bool _isNetwork(String path) =>
      path.startsWith('http://') || path.startsWith('https://');

  Widget _buildAvatar() {
    final String path = (widget.profileImageUrl ?? '').trim();
    if (path.isEmpty) {
      return CircleAvatar(
        radius: 20.r,
        backgroundColor: AppColors.burgundy.withValues(alpha: 0.15),
        child: Icon(Icons.person, color: AppColors.burgundy, size: 22.sp),
      );
    }

    return CircleAvatar(
      radius: 20.r,
      backgroundColor: AppColors.lightGrey,
      child: ClipOval(
        child: _isNetwork(path)
            ? Image.network(
                path,
                width: 40.r,
                height: 40.r,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Icon(
                  Icons.person,
                  color: AppColors.burgundy,
                  size: 20.sp,
                ),
              )
            : Image.asset(
                path,
                width: 40.r,
                height: 40.r,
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

  Widget _buildPostImage() {
    final String path = (widget.imageUrl ?? '').trim();
    if (path.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(top: 10.h),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.r),
        child: _isNetwork(path)
            ? Image.network(
                path,
                width: double.infinity,
                height: 200.h,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              )
            : Image.asset(
                path,
                width: double.infinity,
                height: 200.h,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.white,
      margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildAvatar(),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      CustomText(
                        text: widget.date,
                        fontSize: 12.sp,
                        color: AppColors.grey,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            CustomText(
              text: widget.postContent,
              fontSize: 14.sp,
              color: Colors.black87,
            ),
            _buildPostImage(),
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  text: '${widget.numOfLikes} likes',
                  fontSize: 12.sp,
                  color: AppColors.grey,
                ),
                CustomText(
                  text: '${_comments.length} comments',
                  fontSize: 12.sp,
                  color: AppColors.grey,
                ),
              ],
            ),
            SizedBox(height: 6.h),
            const Divider(height: 1),
            Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                    ),
                    onPressed: widget.onLike,
                    icon: Icon(
                      Icons.thumb_up_alt_outlined,
                      size: 17.sp,
                      color: AppColors.burgundy,
                    ),
                    label: Text(
                      'Like',
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.burgundy,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: TextButton.icon(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                    ),
                    onPressed: () => _commentFocusNode.requestFocus(),
                    icon: Icon(
                      Icons.chat_bubble_outline,
                      size: 17.sp,
                      color: AppColors.grey,
                    ),
                    label: Text(
                      'Comment',
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.grey,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: TextButton.icon(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Shared ${widget.userName}\'s post'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                    icon: Icon(
                      Icons.share_outlined,
                      size: 17.sp,
                      color: AppColors.grey,
                    ),
                    label: Text(
                      'Share',
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.grey,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 1),
            if (_comments.isNotEmpty) ...[
              SizedBox(height: 8.h),
              ..._comments.map(
                (comment) => Padding(
                  padding: EdgeInsets.only(bottom: 4.h),
                  child: CustomText(
                    text: '• $comment',
                    fontSize: 13.sp,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
            SizedBox(height: 8.h),
            Localizations(
              locale: const Locale('en', 'US'),
              delegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              child: TextField(
                controller: _commentController,
                focusNode: _commentFocusNode,
                onSubmitted: (_) => _addComment(),
                style: TextStyle(fontSize: 13.sp),
                decoration: InputDecoration(
                  hintText: 'Write a comment...',
                  hintStyle: TextStyle(fontSize: 13.sp, color: AppColors.grey),
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 8.h,
                  ),
                  suffixIcon: IconButton(
                    onPressed: _addComment,
                    icon: Icon(
                      Icons.send,
                      size: 18.sp,
                      color: AppColors.burgundy,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20.r),
                    borderSide: BorderSide(color: AppColors.lightGrey),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20.r),
                    borderSide: BorderSide(color: AppColors.lightGrey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20.r),
                    borderSide: const BorderSide(color: AppColors.burgundy),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}