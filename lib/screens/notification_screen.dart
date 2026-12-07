import '../widgets/notification.dart' as notif;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationItem {
  const NotificationItem({
    required this.name,
    required this.post,
    required this.description,
  });

  final String name;
  final String post;
  final String description;
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static const List<NotificationItem> _notifications = [
    NotificationItem(
        name: 'Alex Alejandro',
        post: 'walang kanin busseng?',
        description: 'Alex liked your post.'),
    NotificationItem(
        name: 'Maria Santos',
        post: 'Kape muna',
        description: 'Maria commented on your post.'),
    NotificationItem(
        name: 'Juan Dela Cruz',
        post: 'Tara gala',
        description: 'Juan shared your photo.'),
    NotificationItem(
        name: 'Angel Reyes',
        post: 'Finals week na',
        description: 'Angel tagged you in a post.'),
    NotificationItem(
        name: 'Paolo Garcia',
        post: 'Bagong lutong ulam',
        description: 'Paolo reacted to your comment.'),
    NotificationItem(
        name: 'Bea Navarro',
        post: 'Weekend vibes',
        description: 'Bea liked your photo.'),
    NotificationItem(
        name: 'Carlo Mendoza',
        post: 'Gaming na tayo',
        description: 'Carlo sent you a friend request.'),
    NotificationItem(
        name: 'Denise Cruz',
        post: 'Study group tonight',
        description: 'Denise invited you to an event.'),
    NotificationItem(
        name: 'Miguel Ramos',
        post: 'Ulan na naman',
        description: 'Miguel commented on your post.'),
    NotificationItem(
        name: 'Trisha Lim',
        post: 'OOTD',
        description: 'Trisha liked your post.'),
    NotificationItem(
        name: 'Kevin Tan',
        post: 'Group project update',
        description: 'Kevin mentioned you in a comment.'),
    NotificationItem(
        name: 'Janelle Uy',
        post: 'Merienda time',
        description: 'Janelle shared your post.'),
    NotificationItem(
        name: 'Rico Bautista',
        post: 'Basketball tayo',
        description: 'Rico liked your comment.'),
    NotificationItem(
        name: 'Sofia Aquino',
        post: 'Throwback Thursday',
        description: 'Sofia reacted to your photo.'),
    NotificationItem(
        name: 'Nico Villanueva',
        post: 'Laptop na sira',
        description: 'Nico replied to your comment.'),
    NotificationItem(
        name: 'Hannah Flores',
        post: 'Cafe hopping',
        description: 'Hannah tagged you in a photo.'),
    NotificationItem(
        name: 'Gab Domingo',
        post: 'Sunset today',
        description: 'Gab liked your post.'),
    NotificationItem(
        name: 'Lea Castillo',
        post: 'Pasko na!',
        description: 'Lea commented on your post.'),
    NotificationItem(
        name: 'Ian Pascual',
        post: 'Road trip soon',
        description: 'Ian shared your post.'),
    NotificationItem(
        name: 'Kristine Ocampo',
        post: 'Happy birthday!',
        description: 'Kristine wrote on your timeline.'),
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
          final item = _notifications[index];
          return notif.Notification(
            name: item.name,
            post: item.post,
            description: item.description,
          );
        },
      ),
    );
  }
}
