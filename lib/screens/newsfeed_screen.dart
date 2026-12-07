import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';


class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.comments,
    required this.shares,
    this.imageAsset,
    this.avatarAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final int comments;
  final int shares;

  final String? imageAsset;

  final String? avatarAsset;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: 'Claryze Kate Paggabao',
      date: 'October 11',
      text: 'hi hello',
      likes: 100,
      comments: 42,
      shares: 5,
      imageAsset: 'assets/images/post_1.jpg',
      avatarAsset: 'assets/images/pfp_1.jpg',
    ),
    Post(
      authorName: 'Alex Alejandro',
      date: 'December 2',
      text: 'walang kanin busseng?',
      likes: 200,
      comments: 18,
      shares: 3,
      imageAsset: 'assets/images/post_2.jpg',
      avatarAsset: 'assets/images/pfp_2.jpg',
    ),
    Post(
      authorName: 'Maria Santos',
      date: 'December 1',
      text: 'Kape muna bago humarap sa deadlines.',
      likes: 54,
      comments: 7,
      shares: 0,
      avatarAsset: 'assets/images/pfp_3.jpg',
    ),
    Post(
      authorName: 'Juan Dela Cruz',
      date: 'November 29',
      text: 'Tara gala this weekend!',
      likes: 89,
      comments: 23,
      shares: 4,
      imageAsset: 'assets/images/post_3.jpg',
      avatarAsset: 'assets/images/pfp_4.jpg',
    ),
    Post(
      authorName: 'Angel Reyes',
      date: 'November 28',
      text: 'Finals week na, kaya natin to.',
      likes: 132,
      comments: 31,
      shares: 6,
      avatarAsset: 'assets/images/pfp_5.jpg',
    ),
    Post(
      authorName: 'Paolo Garcia',
      date: 'November 26',
      text: 'Bagong lutong ulam today. Sarap!',
      likes: 76,
      comments: 12,
      shares: 2,
      imageAsset: 'assets/images/post_4.jpg',
      avatarAsset: 'assets/images/pfp_6.jpg',
    ),
    Post(
      authorName: 'Bea Navarro',
      date: 'November 24',
      text: 'Weekend vibes.',
      likes: 45,
      comments: 5,
      shares: 1,
      avatarAsset: 'assets/images/pfp_7.jpg',
    ),
    Post(
      authorName: 'Carlo Mendoza',
      date: 'November 22',
      text: 'Gaming na tayo mamaya, sino sasama?',
      likes: 61,
      comments: 28,
      shares: 0,
      avatarAsset: 'assets/images/pfp_8.jpg',
    ),
    Post(
      authorName: 'Denise Cruz',
      date: 'November 20',
      text: 'Study group tonight sa library.',
      likes: 38,
      comments: 9,
      shares: 2,
      imageAsset: 'assets/images/post_5.jpg',
      avatarAsset: 'assets/images/pfp_9.jpg',
    ),
    Post(
      authorName: 'Miguel Ramos',
      date: 'November 18',
      text: 'Ulan na naman, walang payong.',
      likes: 97,
      comments: 15,
      shares: 3,
      avatarAsset: 'assets/images/pfp_10.jpg',
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          comments: post.comments,
          shares: post.shares,
          imageAsset: post.imageAsset,
          avatarAsset: post.avatarAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}