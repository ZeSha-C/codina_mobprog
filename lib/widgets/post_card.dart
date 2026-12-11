import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_font.dart';
import 'like_comment.dart';

class PostCard extends StatefulWidget {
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

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _likes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      if (_isLiked) {
        _likes--;
        _isLiked = false;
      } else {
        _likes++;
        _isLiked = true;
      }
    });
  }

  bool _isNetworkUrl(String value) {
    return value.startsWith('http://') || value.startsWith('https://');
  }

  ImageProvider? _resolveImageProvider(String? path) {
    if (path == null || path.trim().isEmpty) return null;
    final trimmed = path.trim();
    final ImageProvider base =
        _isNetworkUrl(trimmed) ? NetworkImage(trimmed) : AssetImage(trimmed);
    return ResizeImage(base, width: 100, height: 100);
  }

  Widget _buildAvatar() {
    final provider = _resolveImageProvider(widget.profileImage);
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
    if (!widget.hasImage) {
      return SizedBox(height: ScreenUtil().setHeight(4));
    }

    final trimmed = widget.postImage?.trim() ?? '';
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
            cacheWidth: 600,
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
            cacheWidth: 600,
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

  void _openDetail(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
        pageBuilder: (context, animation, secondaryAnimation) => DetailScreen(
          userName: widget.userName,
          postContent: widget.postContent,
          date: widget.date,
          numOfLikes: _likes,
          imageUrl: widget.hasImage ? (widget.postImage ?? '') : '',
          profileImageUrl: widget.profileImage ?? '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _openDetail(context),
      child: Card(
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
                        text: widget.userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: FB_TEXT_COLOR_WHITE,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomFont(
                            text: widget.date,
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
                text: widget.postContent,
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
                    label: _likes.toString(),
                    color: _isLiked ? FB_SECONDARY : FB_LIGHT_PRIMARY,
                    onPressed: _toggleLike,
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
      ),
    );
  }
}