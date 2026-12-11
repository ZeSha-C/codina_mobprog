import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_font.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.profileImageUrl,
    this.icon,
    this.date = '',
    this.numOfLikes = 0,
    this.atProfile = false,
    this.labelPrefix = 'Posted: ',
    this.isDark = false,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final String? profileImageUrl;
  final Widget? icon;
  final String date;
  final int numOfLikes;
  final bool atProfile;
  final String labelPrefix;
  final bool isDark;

  ImageProvider? _resolveImage(String? path) {
    if (path == null || path.trim().isEmpty) return null;
    final trimmed = path.trim();
    final ImageProvider base =
        (trimmed.startsWith('http://') || trimmed.startsWith('https://'))
            ? NetworkImage(trimmed)
            : AssetImage(trimmed);
    return ResizeImage(base, width: 100, height: 100);
  }

  Widget _buildLeading() {
    if (icon != null) {
      return SizedBox(
        width: ScreenUtil().setSp(50),
        height: ScreenUtil().setSp(50),
        child: Center(child: icon),
      );
    }

    final avatarPath = (profileImageUrl != null &&
            profileImageUrl!.trim().isNotEmpty)
        ? profileImageUrl
        : imageUrl;
    final provider = _resolveImage(avatarPath);
    if (provider != null) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(24),
        backgroundColor: FB_PRIMARY.withValues(alpha: 0.2),
        backgroundImage: provider,
        onBackgroundImageError: (_, _) {},
      );
    }

    return Icon(
      Icons.person,
      size: ScreenUtil().setSp(50),
      color: isDark ? FB_SECONDARY : FB_PRIMARY,
    );
  }

  @override
  Widget build(BuildContext context) {
    final titleColor = isDark ? FB_TEXT_COLOR_WHITE : FB_DARK_PRIMARY;
    final subtitleColor = isDark ? FB_SECONDARY : FB_PRIMARY;
    final descColor = isDark ? FB_LIGHT_PRIMARY : FB_DARK_PRIMARY;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        if (atProfile) return;
        Navigator.of(context).push(
          PageRouteBuilder(
            transitionDuration: Duration.zero,
            reverseTransitionDuration: Duration.zero,
            pageBuilder: (context, animation, secondaryAnimation) =>
                DetailScreen(
              userName: name,
              postContent: description,
              date: date,
              numOfLikes: numOfLikes,
              imageUrl: imageUrl ?? '',
              profileImageUrl: profileImageUrl ?? '',
            ),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        child: Row(
          children: [
            _buildLeading(),
            SizedBox(
              width: ScreenUtil().setWidth(10),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomFont(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: titleColor,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomFont(
                    text: '$labelPrefix$post',
                    fontSize: ScreenUtil().setSp(13),
                    color: subtitleColor,
                  ),
                  CustomFont(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: descColor,
                    fontStyle: FontStyle.italic,
                  ),
                  if (date.isNotEmpty) ...[
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    CustomFont(
                      text: date,
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey.shade500,
                    ),
                  ],
                ],
              ),
            ),
            Icon(
              Icons.more_horiz,
              color: titleColor,
            ),
          ],
        ),
      ),
    );
  }
}