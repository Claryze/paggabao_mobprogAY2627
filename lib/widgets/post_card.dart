// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.imageUrl,
    this.profileImageUrl,
    this.comments = 0,
    this.shares = 0,
  });

  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final String? imageUrl;
  final String? profileImageUrl;
  final int comments;
  final int shares;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _likes;
  bool _liked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      _liked = !_liked;
      _likes += _liked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ImageHelper.avatar(widget.profileImageUrl, 40.r),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: widget.userName,
                      fontWeight: FontWeight.bold,
                    ),
                    CustomText(
                      text: widget.date,
                      fontSize: 13,
                      color: AppColors.grey,
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz, color: AppColors.grey),
              ],
            ),
            SizedBox(height: 10.h),
            CustomText(text: widget.postContent),
            SizedBox(height: 10.h),
            if (!ImageHelper.isEmpty(widget.imageUrl))
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: ImageHelper.image(
                  widget.imageUrl,
                  width: double.infinity,
                  height: 250.h,
                  alignment: Alignment.topCenter,
                  fallback: Container(
                    width: double.infinity,
                    height: 250.h,
                    color: AppColors.lightGrey,
                    alignment: Alignment.center,
                    child: const CustomText(
                      text: 'Post image',
                      color: AppColors.grey,
                    ),
                  ),
                ),
              ),
            SizedBox(height: 10.h),
            Row(
              children: [
                Icon(
                  Icons.thumb_up,
                  color: AppColors.facebookBlue,
                  size: 18.sp,
                ),
                SizedBox(width: 4.w),
                CustomText(text: '$_likes'),
                const Spacer(),
                CustomText(
                  text: '${widget.comments} Comments   ${widget.shares} Shares',
                  fontSize: 13,
                  color: AppColors.grey,
                ),
              ],
            ),
            const Divider(),
            Row(
              children: [
                _ActionButton(
                  icon: _liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                  label: 'Like',
                  color: _liked ? AppColors.facebookBlue : AppColors.grey,
                  onTap: _toggleLike,
                ),
                _ActionButton(
                  icon: Icons.comment_outlined,
                  label: 'Comment',
                  onTap: () {},
                ),
                _ActionButton(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  onTap: () {},
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: const CustomText(
                text: 'Write a comment...',
                color: AppColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = AppColors.grey,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6.r),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 20.sp),
              SizedBox(width: 6.w),
              CustomText(text: label, color: color),
            ],
          ),
        ),
      ),
    );
  }
}
