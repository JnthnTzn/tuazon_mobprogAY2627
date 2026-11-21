import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userName: 'Hero Shamgads',
          postContent: 'Walang kanin busseng!',
          numOfLikes: 100,
          date: 'October 11',
          profileImagePath: 'assets/images/pareh.jpg',
        ),
        NewsFeedCard(
          userName: 'Jonathan Tuazon',
          postContent: 'Kicking off the holiday season with this beast!',
          numOfLikes: 200,
          hasImage: true,
          imagePath: 'assets/images/R34GTR.jpg',
          profileImagePath: 'assets/images/HondaNSX.jpg',
          date: 'December 2',
        ),
      ],
    );
  }
}