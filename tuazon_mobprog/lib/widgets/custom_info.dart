import '../constants.dart';
import '../widgets/custom_font.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;

  bool _isNetworkUrl(String path) {
    return path.startsWith('http://') || path.startsWith('https://');
  }

  Widget _buildLeading() {
    if (icon != null) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(24),
        backgroundColor: FB_TEXT_COLOR_WHITE,
        child: icon,
      );
    }
    if (imageUrl != null && imageUrl!.trim().isNotEmpty) {
      final ImageProvider provider = _isNetworkUrl(imageUrl!)
          ? NetworkImage(imageUrl!)
          : AssetImage(imageUrl!);
      return CircleAvatar(
        radius: ScreenUtil().setSp(24),
        backgroundColor: FB_LIGHT_PRIMARY,
        backgroundImage: provider,
      );
    }
    return CircleAvatar(
      radius: ScreenUtil().setSp(24),
      backgroundColor: FB_LIGHT_PRIMARY,
      child: Icon(Icons.person,
          color: Colors.white, size: ScreenUtil().setSp(26)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          _buildLeading(),
          SizedBox(width: ScreenUtil().setWidth(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomFont(
                  text: name,
                  fontSize: ScreenUtil().setSp(16),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomFont(
                  text: post,
                  fontSize: ScreenUtil().setSp(13),
                  color: FB_DARK_PRIMARY,
                ),
                CustomFont(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey[700]!,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}