import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_font.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isFollowing = false;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [              
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Container(
                    height: ScreenUtil().setHeight(180),
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: FB_DARK_PRIMARY,
                      image: DecorationImage(
                        image: AssetImage('assets/images/R34GTR.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -ScreenUtil().setHeight(45),
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setSp(48),
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: ScreenUtil().setSp(44),
                            backgroundColor: FB_LIGHT_PRIMARY,
                            backgroundImage:
                                const AssetImage('assets/images/HondaNSX.jpg'),
                          ),
                        ),
                        CircleAvatar(
                          radius: ScreenUtil().setSp(14),
                          backgroundColor: Colors.grey[200],
                          child: Icon(
                            Icons.camera_alt,
                            size: ScreenUtil().setSp(16),
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFont(
                      text: 'Jonathan Tuazon',
                      fontSize: ScreenUtil().setSp(22),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(4)),
                    Row(
                      children: [
                        CustomFont(
                          text: '2.4K',
                          fontSize: ScreenUtil().setSp(14),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomFont(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(14),
                          color: Colors.grey[700]!,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(8)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(8)),
                        CustomFont(
                          text: '318',
                          fontSize: ScreenUtil().setSp(14),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomFont(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(14),
                          color: Colors.grey[700]!,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(12)),
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            buttonType: _isFollowing ? 'outlined' : 'elevated',
                            buttonName: _isFollowing ? 'Following' : 'Follow',
                            fontColor:
                                _isFollowing ? FB_PRIMARY : FB_DARK_PRIMARY,
                            outlineColor: FB_PRIMARY,
                            onPressed: () {
                              setState(() {
                                _isFollowing = !_isFollowing;
                              });
                            },
                          ),
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        Expanded(
                          child: CustomButton(
                            buttonType: 'outlined',
                            buttonName: 'Message',
                            fontColor: FB_DARK_PRIMARY,
                            outlineColor: FB_DARK_PRIMARY,
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(12)),
              
              TabBar(
                labelColor: FB_PRIMARY,
                unselectedLabelColor: Colors.grey,
                indicatorColor: FB_PRIMARY,
                tabs: [
                  Tab(
                    child: CustomFont(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(14),
                      color: FB_DARK_PRIMARY,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Tab(
                    child: CustomFont(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(14),
                      color: FB_DARK_PRIMARY,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Tab(
                    child: CustomFont(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(14),
                      color: FB_DARK_PRIMARY,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              
              SizedBox(
                height: ScreenUtil().setHeight(520),
                child: TabBarView(
                  children: [
                    _posts(),
                    _about(),
                    _photos(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return ListView(
      padding: EdgeInsets.only(top: ScreenUtil().setHeight(6)),
      children: [
        PostCard(
          userName: 'Jonathan Tuazon',
          postContent: 'Kicking off the holiday season with this beast!',
          numOfLikes: 245,
          date: 'December 2',
          hasImage: true,
          imageUrl: 'assets/images/R34GTR.jpg',
          profileImageUrl: 'assets/images/HondaNSX.jpg',
        ),
        PostCard(
          userName: 'Jonathan Tuazon',
          postContent: 'Weekend touge Run Vibes. ',
          numOfLikes: 164,
          date: 'December 4',
          hasImage: true,
          imageUrl: 'https://picsum.photos/id/237/600/400',
          profileImageUrl: 'assets/images/HondaNSX.jpg',
        ),
        PostCard(
          userName: 'Jonathan Tuazon',
          postContent: 'Testing local asset and fallback support in PostCard.',
          numOfLikes: 98,
          date: 'December 5',
          profileImageUrl: 'assets/images/HondaNSX.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return ListView(
      children: [
        const CustomInformation(
          name: 'Studies at',
          post: 'National University - Manila',
          description: 'BS Information Technology - Mobile & Web Applications (INF246)',
          imageUrl: 'assets/images/HondaNSX.jpg',
        ),
        const Divider(height: 1),
        const CustomInformation(
          name: 'Capstone Project',
          post: 'Project Manager • Veteran Company',
          description: 'SilunganLink Web & Mobile Platform',
          imageUrl: 'assets/images/R34GTR.jpg',
        ),
        const Divider(height: 1),
        CustomInformation(
          name: 'Lives in',
          post: 'Cainta, Rizal',
          description: 'Philippines',
          icon: Icon(Icons.location_on,
              color: FB_PRIMARY, size: ScreenUtil().setSp(28)),
        ),
        const Divider(height: 1),
        CustomInformation(
          name: 'Interests',
          post: 'JDM Cars, Mobile & Web Development',
          description: 'Flutter, Dart, React, Node.js, UI/UX Design',
          icon: Icon(Icons.directions_car,
              color: FB_DARK_PRIMARY, size: ScreenUtil().setSp(28)),
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.count(
      padding: EdgeInsets.all(ScreenUtil().setSp(12)),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset('assets/images/R34GTR.jpg', fit: BoxFit.cover),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset('assets/images/HondaNSX.jpg', fit: BoxFit.cover),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            'https://picsum.photos/id/237/400/400',
            fit: BoxFit.cover,
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            'https://picsum.photos/id/1074/400/400',
            fit: BoxFit.cover,
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset('assets/images/pareh.jpg', fit: BoxFit.cover),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            'https://picsum.photos/id/1025/400/400',
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}