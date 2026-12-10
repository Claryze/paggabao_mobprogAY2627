// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class Post {
  const Post({
    required this.userName,
    required this.date,
    required this.postContent,
    required this.numOfLikes,
    this.comments = 0,
    this.shares = 0,
    this.imageUrl,
    this.profileImageUrl,
  });

  final String userName;
  final String date;
  final String postContent;
  final int numOfLikes;
  final int comments;
  final int shares;
  final String? imageUrl;
  final String? profileImageUrl;
}

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});
  static const List<Post> _posts = [
    Post(
      userName: 'Claryze Kate Paggabao',
      date: 'October 11',
      postContent: 'hi hello',
      numOfLikes: 100,
      comments: 42,
      shares: 5,
      imageUrl: 'assets/images/post_1.jpg',
      profileImageUrl: 'assets/images/pfp_1.jpg',
    ),
    Post(
      userName: 'Alex Alejandro',
      date: 'December 2',
      postContent: 'walang kanin busseng?',
      numOfLikes: 200,
      comments: 18,
      shares: 3,
      imageUrl: 'assets/images/post_2.jpg',
      profileImageUrl: 'assets/images/pfp_2.jpg',
    ),
    Post(
      userName: 'Maria Santos',
      date: 'December 1',
      postContent: 'Kape muna bago humarap sa deadlines.',
      numOfLikes: 54,
      comments: 7,
      shares: 0,
      imageUrl: 'assets/images/post_3.jpg',
      profileImageUrl: 'assets/images/pfp_3.jpg',
    ),
    Post(
      userName: 'Juan Dela Cruz',
      date: 'November 29',
      postContent: 'Tara gala this weekend!',
      numOfLikes: 89,
      comments: 23,
      shares: 4,
      imageUrl: 'assets/images/post_4.jpg',
      profileImageUrl: 'assets/images/pfp_4.jpg',
    ),
    Post(
      userName: 'Angel Reyes',
      date: 'November 28',
      postContent: 'Finals week na, kaya natin to.',
      numOfLikes: 132,
      comments: 31,
      shares: 6,
      profileImageUrl: 'assets/images/pfp_5.jpg',
    ),
    Post(
      userName: 'Paolo Garcia',
      date: 'November 26',
      postContent: 'Bagong lutong ulam today. Sarap!',
      numOfLikes: 76,
      comments: 12,
      shares: 2,
      imageUrl: 'assets/images/post_5.jpg',
      profileImageUrl: 'assets/images/pfp_6.jpg',
    ),
    Post(
      userName: 'Bea Navarro',
      date: 'November 24',
      postContent: 'Weekend vibes.',
      numOfLikes: 45,
      comments: 5,
      shares: 1,
      profileImageUrl: 'assets/images/pfp_7.jpg',
    ),
    Post(
      userName: 'Carlo Mendoza',
      date: 'November 22',
      postContent: 'Gaming na tayo mamaya, sino sasama?',
      numOfLikes: 61,
      comments: 28,
      shares: 0,
      profileImageUrl: 'assets/images/pfp_8.jpg',
    ),
    Post(
      userName: 'Denise Cruz',
      date: 'November 20',
      postContent: 'Study group tonight sa library.',
      numOfLikes: 38,
      comments: 9,
      shares: 2,
      imageUrl: 'assets/images/post_6.jpg',
      profileImageUrl: 'assets/images/pfp_9.jpg',
    ),
    Post(
      userName: 'Miguel Ramos',
      date: 'November 18',
      postContent: 'Ulan na naman, walang payong.',
      numOfLikes: 97,
      comments: 15,
      shares: 3,
      profileImageUrl: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final Post post = _posts[index];
        return PostCard(
          userName: post.userName,
          postContent: post.postContent,
          numOfLikes: post.numOfLikes,
          date: post.date,
          imageUrl: post.imageUrl,
          profileImageUrl: post.profileImageUrl,
          comments: post.comments,
          shares: post.shares,
        );
      },
    );
  }
}
