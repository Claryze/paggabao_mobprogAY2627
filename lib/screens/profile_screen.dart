// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  static const String _followers = '214.8K';
  static const String _following = '12';
  static const String _coverImage = 'https://picsum.photos/id/1018/800/400';
  static const String _profileImage = 'assets/images/pfp_1.jpg';

  late final TabController _tabController;
  bool _isFollowing = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            SizedBox(height: 55.h),
            _nameAndButtons(),
            SizedBox(height: 10.h),
            TabBar(
              controller: _tabController,
              indicatorColor: AppColors.facebookBlue,
              labelColor: AppColors.black,
              unselectedLabelColor: AppColors.grey,
              tabs: const [
                Tab(text: 'Posts'),
                Tab(text: 'About'),
                Tab(text: 'Photos'),
              ],
            ),
            _tabContent(),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        SizedBox(
          height: 200.h,
          width: double.infinity,
          child: ImageHelper.image(
            _coverImage,
            fit: BoxFit.cover,
            fallback: Container(color: AppColors.lightGrey),
          ),
        ),
        Positioned(
          bottom: -50.h,
          left: 20.w,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                ),
                child: ImageHelper.avatar(_profileImage, 90.r),
              ),
              Positioned(
                bottom: 4,
                right: 4,
                child: CircleAvatar(
                  radius: 13.r,
                  backgroundColor: AppColors.lightGrey,
                  child: Icon(
                    Icons.camera_alt,
                    size: 14.sp,
                    color: AppColors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _nameAndButtons() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomText(
            text: AppStrings.profileName,
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: AppColors.black,
          ),
          SizedBox(height: 5.h),
          Row(
            children: [
              const CustomText(
                text: _followers,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(width: 5.w),
              const CustomText(
                text: 'followers',
                fontSize: 15,
                color: AppColors.grey,
              ),
              SizedBox(width: 5.w),
              Icon(Icons.circle, size: 5.sp, color: AppColors.grey),
              SizedBox(width: 5.w),
              const CustomText(
                text: _following,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(width: 5.w),
              const CustomText(
                text: 'following',
                fontSize: 15,
                color: AppColors.grey,
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              CustomButton(
                buttonName: _isFollowing ? 'Following' : 'Follow',
                onPressed: () {
                  setState(() {
                    _isFollowing = !_isFollowing;
                  });
                },
              ),
              SizedBox(width: 10.w),
              CustomButton(
                buttonName: 'Message',
                buttonType: 'outlined',
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _tabContent() {
    switch (_tabController.index) {
      case 1:
        return _about();
      case 2:
        return _photos();
      default:
        return _posts();
    }
  }

  Widget _posts() {
    return Container(
      color: AppColors.background,
      child: const Column(
        children: [
          PostCard(
            userName: AppStrings.profileName,
            postContent: 'hi hello',
            numOfLikes: 100,
            date: 'October 11',
            comments: 42,
            shares: 5,
            imageUrl: 'assets/images/post_1.jpg',
            profileImageUrl: _profileImage,
          ),
          PostCard(
            userName: AppStrings.profileName,
            postContent: 'pogi ng baby ko',
            numOfLikes: 64,
            date: 'November 5',
            comments: 8,
            shares: 1,
            imageUrl: 'assets/images/post_7.jpg',
            profileImageUrl: _profileImage,
          ),
          PostCard(
            userName: AppStrings.profileName,
            postContent: 'WTG???',
            numOfLikes: 25,
            date: 'November 2',
            profileImageUrl: _profileImage,
          ),
        ],
      ),
    );
  }

  Widget _about() {
    return Container(
      color: AppColors.white,
      child: Column(
        children: [
          CustomInformation(
            name: 'Studies',
            post: 'National University',
            description: 'BSIT',
            postLabel: '',
            showMore: false,
            icon: Icon(Icons.school, size: 35.sp),
          ),
          const Divider(height: 1),
          CustomInformation(
            name: 'Works',
            post: 'Student',
            description: 'Mobile Programming class',
            postLabel: '',
            showMore: false,
            icon: Icon(Icons.work, size: 35.sp),
          ),
          const Divider(height: 1),
          CustomInformation(
            name: 'Lives in',
            post: 'Philippines',
            description: '',
            postLabel: '',
            showMore: false,
            icon: Icon(Icons.home, size: 35.sp),
          ),
          const Divider(height: 1),
          CustomInformation(
            name: 'Interests',
            post: 'Coding, music, and gaming',
            description: '',
            postLabel: '',
            showMore: false,
            icon: Icon(Icons.favorite, size: 35.sp),
          ),
        ],
      ),
    );
  }
  Widget _photos() {
    const List<String> photos = [
      'assets/images/post_1.jpg',
      'assets/images/post_2.jpg',
      'assets/images/post_3.jpg',
      'assets/images/post_4.jpg',
      'assets/images/post_5.jpg',
    ];

    return GridView.count(
  
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      primary: false,
      padding: const EdgeInsets.all(12),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: photos
          .map(
            (String path) => ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: ImageHelper.image(path, fit: BoxFit.cover),
            ),
          )
          .toList(),
    );
  }
}
