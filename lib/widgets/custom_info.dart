// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
    this.postLabel = 'Posted: ',
    this.showMore = true,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;
  final String postLabel;
  final bool showMore;

  @override
  Widget build(BuildContext context) {
    final double box = 50.r;

    final Widget defaultIcon = icon ?? Icon(Icons.person, size: 40.sp);

    final Widget leading = ImageHelper.isEmpty(imageUrl)
        ? SizedBox(
            width: box,
            height: box,
            child: Center(child: defaultIcon),
          )
        : ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: ImageHelper.image(
              imageUrl,
              width: box,
              height: box,
              fallback: SizedBox(
                width: box,
                height: box,
                child: Center(child: defaultIcon),
              ),
            ),
          );

    return Container(
      padding: EdgeInsets.all(15.w),
      child: Row(
        children: [
          leading,
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 16,
                  color: AppColors.black,
                  fontWeight: FontWeight.w800,
                ),
                if (post.isNotEmpty)
                  CustomText(
                    text: '$postLabel$post',
                    fontSize: 13,
                    color: AppColors.black,
                  ),
                if (description.isNotEmpty)
                  CustomText(
                    text: description,
                    fontSize: 12,
                    color: AppColors.black,
                  ),
              ],
            ),
          ),
          if (showMore) const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
