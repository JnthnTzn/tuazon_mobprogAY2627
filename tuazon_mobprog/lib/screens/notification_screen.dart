import '../widgets/notification.dart' as notif;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> _notifications = List.generate(20, (index) {
    final samples = [
      {
        'name': 'Hero Shamgads',
        'post': 'Walang kanin busseng!',
        'description': 'Liked your recent photo • 2m ago',
        'avatar': 'assets/images/pareh.jpg',
      },
      {
        'name': 'King Of Pop',
        'post': 'What a day to drive a Lambo',
        'description': 'Commented on your post • 15m ago',
        'avatar': 'assets/images/Mjackson.jpg',
      },
      {
        'name': 'AkoSiDogie',
        'post': 'ang lala...',
        'description': 'Shared your post to their feed • 42m ago',
        'avatar': 'assets/images/dogielala.png',
      },
      {
        'name': 'Alfred Navida',
        'post': 'QA Test Results',
        'description': 'Mentioned you in a comment • 1h ago',
        'avatar': 'assets/images/pareh.jpg',
      },
      {
        'name': 'Jonathan Tuazon',
        'post': 'Weekend Touge Run',
        'description': 'Reacted to your post • 3h ago',
        'avatar': 'assets/images/HondaNSX.jpg',
      },
    ];
    final item = samples[index % samples.length];
    return {
      'name': '${item['name']} #${index + 1}',
      'post': item['post']!,
      'description': item['description']!,
      'avatar': item['avatar']!,
    };
  });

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
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            profileImagePath: item['avatar'],
          );
        },
      ),
    );
  }
}