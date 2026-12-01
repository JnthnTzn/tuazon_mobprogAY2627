import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static final List<Map<String, dynamic>> _posts = [
    {
      'userName': 'Hero Shamgads',
      'postContent': 'Walang kanin busseng!',
      'numOfLikes': 100,
      'date': 'October 11',
      'hasImage': false,
      'imagePath': null,
      'profileImagePath': 'assets/images/pareh.jpg',
    },
    {
      'userName': 'Jonathan Tuazon',
      'postContent': 'Kicking off the holiday season with this beast!',
      'numOfLikes': 245,
      'date': 'December 2',
      'hasImage': true,
      'imagePath': 'assets/images/R34GTR.jpg',
      'profileImagePath': 'assets/images/HondaNSX.jpg',
    },
    {
      'userName': 'King of Pop',
      'postContent': 'Shamone!',
      'numOfLikes': 84,
      'date': 'November 14',
      'hasImage': false,
      'imagePath': 'assets/images/Mjackson.jpg',
      'profileImagePath': 'assets/images/Mjackson.jpg',
    },
    {
      'userName': 'Hev Abi',
      'postContent': 'Nahuli Ako...',
      'numOfLikes': 896,
      'date': 'November 15',
      'hasImage': false,
      'imagePath': null,
      'profileImagePath': 'assets/images/HevAbi.jpg',
    },
    {
      'userName': 'Alfred Navida',
      'postContent': 'QA testing complete—zero critical bugs found.',
      'numOfLikes': 97,
      'date': 'November 16',
      'hasImage': false,
      'imagePath': null,
      'profileImagePath': 'assets/images/pareh.jpg',
    },
    {
      'userName': 'Jonathan Tuazon',
      'postContent': 'Weekend touge run vibes.',
      'numOfLikes': 310,
      'date': 'November 18',
      'hasImage': true,
      'imagePath': 'assets/images/ae86.jpg',
      'profileImagePath': 'assets/images/HondaNSX.jpg',
    },
    {
      'userName': 'AkoSiDogie',
      'postContent': 'Ang Lala...',
      'numOfLikes': 189,
      'date': 'November 19',
      'hasImage': false,
      'imagePath': null,
      'profileImagePath': 'assets/images/dogielala.png',
    },
    {
      'userName': 'AkoSiDogie',
      'postContent': 'Stream starts in 1 hour!',
      'numOfLikes': 276,
      'date': 'November 20',
      'hasImage': true,
      'imagePath': 'assets/images/dogielala.png',
      'profileImagePath': 'assets/images/dogielala.png',
    },
    {
      'userName': 'Jonathan Tuazon',
      'postContent': 'What a day to drive a Lambo',
      'numOfLikes': 154,
      'date': 'November 21',
      'hasImage': true,
      'imagePath': 'assets/images/aventadorsvj.jpg',
      'profileImagePath': 'assets/images/HondaNSX.jpg',
    },
    {
      'userName': 'King of Pop',
      'postContent': 'Dream Car',
      'numOfLikes': 670,
      'date': 'November 25',
      'hasImage': true,
      'imagePath': 'assets/images/GTR35.jpg',
      'profileImagePath': 'assets/images/Mjackson.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          userName: post['userName'],
          postContent: post['postContent'],
          numOfLikes: post['numOfLikes'],
          date: post['date'],
          hasImage: post['hasImage'],
          imagePath: post['imagePath'],
          profileImagePath: post['profileImagePath'],
        );
      },
    );
  }
}