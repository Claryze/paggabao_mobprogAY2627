// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart';

class NotificationItem {
  const NotificationItem({
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl = '',
  });

  final String name;
  final String post;
  final String description;
  final String imageUrl;
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<NotificationItem> _notifications = [
    NotificationItem(
        name: 'Alex Alejandro',
        post: 'walang kanin busseng?',
        description: 'Alex liked your post.',
        imageUrl: 'assets/images/pfp_2.jpg'),
    NotificationItem(
        name: 'Maria Santos',
        post: 'Kape muna',
        description: 'Maria commented on your post.',
        imageUrl: 'assets/images/pfp_3.jpg'),
    NotificationItem(
        name: 'Juan Dela Cruz',
        post: 'Tara gala',
        description: 'Juan shared your photo.',
        imageUrl: 'assets/images/pfp_4.jpg'),
    NotificationItem(
        name: 'Angel Reyes',
        post: 'Finals week na',
        description: 'Angel tagged you in a post.',
        imageUrl: 'https://picsum.photos/id/1062/200/200'),
    NotificationItem(
        name: 'Paolo Garcia',
        post: 'Bagong lutong ulam',
        description: 'Paolo reacted to your comment.',
        imageUrl: 'https://picsum.photos/id/1025/200/200'),
    NotificationItem(
        name: 'Bea Navarro',
        post: 'Weekend vibes',
        description: 'Bea liked your photo.',
        imageUrl: 'https://picsum.photos/id/1074/200/200'),
    NotificationItem(
        name: 'Carlo Mendoza',
        post: 'Gaming na tayo',
        description: 'Carlo sent you a friend request.',
        imageUrl: ''),
    NotificationItem(
        name: 'Denise Cruz',
        post: 'Study group tonight',
        description: 'Denise invited you to an event.',
        imageUrl: ''),
    NotificationItem(
        name: 'Miguel Ramos',
        post: 'Ulan na naman',
        description: 'Miguel commented on your post.',
        imageUrl: ''),
    NotificationItem(
        name: 'Trisha Lim',
        post: 'OOTD',
        description: 'Trisha liked your post.',
        imageUrl: ''),
    NotificationItem(
        name: 'Kevin Tan',
        post: 'Group project update',
        description: 'Kevin mentioned you in a comment.',
        imageUrl: ''),
    NotificationItem(
        name: 'Janelle Uy',
        post: 'Merienda time',
        description: 'Janelle shared your post.',
        imageUrl: ''),
    NotificationItem(
        name: 'Rico Bautista',
        post: 'Basketball tayo',
        description: 'Rico liked your comment.',
        imageUrl: ''),
    NotificationItem(
        name: 'Sofia Aquino',
        post: 'Throwback Thursday',
        description: 'Sofia reacted to your photo.',
        imageUrl: ''),
    NotificationItem(
        name: 'Nico Villanueva',
        post: 'Laptop na sira',
        description: 'Nico replied to your comment.',
        imageUrl: ''),
    NotificationItem(
        name: 'Hannah Flores',
        post: 'Cafe hopping',
        description: 'Hannah tagged you in a photo.',
        imageUrl: ''),
    NotificationItem(
        name: 'Gab Domingo',
        post: 'Sunset today',
        description: 'Gab liked your post.',
        imageUrl: ''),
    NotificationItem(
        name: 'Lea Castillo',
        post: 'Pasko na!',
        description: 'Lea commented on your post.',
        imageUrl: ''),
    NotificationItem(
        name: 'Ian Pascual',
        post: 'Road trip soon',
        description: 'Ian shared your post.',
        imageUrl: ''),
    NotificationItem(
        name: 'Kristine Ocampo',
        post: 'Happy birthday!',
        description: 'Kristine wrote on your timeline.',
        imageUrl: ''),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final NotificationItem item = _notifications[index];
          return CustomInformation(
            name: item.name,
            post: item.post,
            description: item.description,
            imageUrl: item.imageUrl,
          );
        },
      ),
    );
  }
}
