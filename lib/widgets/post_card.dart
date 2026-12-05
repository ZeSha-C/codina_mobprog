import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_font.dart';
import 'like_comment.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? profileImage;
  final String? postImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.hasImage = false,
    required this.date,
    this.profileImage,
    this.postImage,
  });

  bool _isNetworkUrl(String value) {
    return value.startsWith('http://') || value.startsWith('https://');
  }

  ImageProvider? _resolveImageProvider(String? path) {
    if (path == null || path.trim().isEmpty) return null;
    if (_isNetworkUrl(path)) {
      return NetworkImage(path.trim());
    }
    return AssetImage(path.trim());
  }

  Widget _buildAvatar() {
    final provider = _resolveImageProvider(profileImage);
    if (provider == null) {
      return Icon(
        Icons.person,
        size: ScreenUtil().setSp(28),
        color: FB_SECONDARY,
      );
    }

    return CircleAvatar(
      radius: ScreenUtil().setSp(18),
      backgroundColor: FB_PRIMARY.withValues(alpha: 0.25),
      backgroundImage: provider,
      onBackgroundImageError: (_, _) {},
    );
  }

  Widget _buildPostMedia() {
    if (!hasImage) {
      return SizedBox(height: ScreenUtil().setHeight(4));
    }

    final trimmed = postImage?.trim() ?? '';
    if (trimmed.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(6)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
          child: Container(
            height: ScreenUtil().setHeight(160),
            width: double.infinity,
            color: FB_PRIMARY.withValues(alpha: 0.2),
            alignment: Alignment.center,
            child: const Icon(
              Icons.image_not_supported,
              color: FB_SECONDARY,
              size: 32,
            ),
          ),
        ),
      );
    }

    final mediaWidget = _isNetworkUrl(trimmed)
        ? Image.network(
            trimmed,
            width: double.infinity,
            height: ScreenUtil().setHeight(200),
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              height: ScreenUtil().setHeight(160),
              color: FB_PRIMARY.withValues(alpha: 0.2),
              alignment: Alignment.center,
              child: const Icon(
                Icons.broken_image,
                color: FB_SECONDARY,
                size: 32,
              ),
            ),
          )
        : Image.asset(
            trimmed,
            width: double.infinity,
            height: ScreenUtil().setHeight(200),
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              height: ScreenUtil().setHeight(160),
              color: FB_PRIMARY.withValues(alpha: 0.2),
              alignment: Alignment.center,
              child: const Icon(
                Icons.broken_image,
                color: FB_SECONDARY,
                size: 32,
              ),
            ),
          );

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(6)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
        child: mediaWidget,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: FB_DARK_PRIMARY,
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildAvatar(),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFont(
                      text: userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: FB_TEXT_COLOR_WHITE,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomFont(
                          text: date,
                          fontSize: ScreenUtil().setSp(12),
                          color: FB_LIGHT_PRIMARY,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(3)),
                        Icon(
                          Icons.public,
                          color: FB_LIGHT_PRIMARY,
                          size: ScreenUtil().setSp(15),
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(
                  Icons.more_horiz,
                  color: FB_LIGHT_PRIMARY,
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            CustomFont(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: FB_TEXT_COLOR_WHITE,
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            _buildPostMedia(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                LikeComment(
                  icon: Icons.thumb_up,
                  label: numOfLikes.toString(),
                  color: FB_SECONDARY,
                  onPressed: () {
                    debugPrint('Liked');
                  },
                ),
                LikeComment(
                  icon: Icons.comment,
                  label: 'Comment',
                  color: FB_SECONDARY,
                  onPressed: () {},
                ),
                LikeComment(
                  icon: Icons.redo,
                  label: 'Share',
                  color: FB_SECONDARY,
                  onPressed: () {},
                ),
              ],
            ),
            Row(
              children: [
                const Icon(
                  Icons.person,
                  color: FB_LIGHT_PRIMARY,
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                      ScreenUtil().setSp(10),
                      0,
                      ScreenUtil().setSp(10),
                      0,
                    ),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
                    decoration: BoxDecoration(
                      color: FB_LIGHT_PRIMARY,
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(10)),
                      ),
                    ),
                    child: CustomFont(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            CustomFont(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: FB_PRIMARY,
            ),
          ],
        ),
      ),
    );
  }
}