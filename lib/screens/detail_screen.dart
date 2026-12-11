import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_font.dart';

class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    required this.date,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.numOfLikes;
  }

  bool _isNetworkUrl(String value) {
    return value.startsWith('http://') || value.startsWith('https://');
  }

  ImageProvider? _resolveImageProvider(String path) {
    final trimmed = path.trim();
    if (trimmed.isEmpty) return null;
    final ImageProvider base =
        _isNetworkUrl(trimmed) ? NetworkImage(trimmed) : AssetImage(trimmed);
    return ResizeImage(base, width: 100, height: 100);
  }

  Widget _buildPostImage() {
    final trimmed = widget.imageUrl.trim();
    if (trimmed.isEmpty) {
      return const SizedBox.shrink();
    }

    final double bannerHeight = ScreenUtil().setHeight(240);

    if (_isNetworkUrl(trimmed)) {
      return Image.network(
        trimmed,
        width: double.infinity,
        height: bannerHeight,
        fit: BoxFit.cover,
        cacheWidth: 600,
        gaplessPlayback: true,
        errorBuilder: (_, _, _) => Container(
          height: bannerHeight,
          color: FB_PRIMARY.withValues(alpha: 0.2),
          alignment: Alignment.center,
          child: const Icon(
            Icons.broken_image,
            color: FB_SECONDARY,
            size: 36,
          ),
        ),
      );
    }

    return Image.asset(
      trimmed,
      width: double.infinity,
      height: bannerHeight,
      fit: BoxFit.cover,
      cacheWidth: 600,
      gaplessPlayback: true,
      errorBuilder: (_, _, _) => Container(
        height: bannerHeight,
        color: FB_PRIMARY.withValues(alpha: 0.2),
        alignment: Alignment.center,
        child: const Icon(
          Icons.broken_image,
          color: FB_SECONDARY,
          size: 36,
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    final provider = _resolveImageProvider(widget.profileImageUrl);
    if (provider == null) {
      return Icon(
        Icons.person,
        size: ScreenUtil().setSp(36),
        color: FB_SECONDARY,
      );
    }

    return CircleAvatar(
      radius: ScreenUtil().setSp(25),
      backgroundColor: FB_PRIMARY.withValues(alpha: 0.25),
      backgroundImage: provider,
      onBackgroundImageError: (_, _) {},
    );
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FB_DARK_PRIMARY,
      appBar: AppBar(
        backgroundColor: FB_DARK_PRIMARY,
        foregroundColor: FB_TEXT_COLOR_WHITE,
        centerTitle: true,
        title: CustomFont(
          text: widget.userName,
          fontSize: ScreenUtil().setSp(20),
          color: FB_TEXT_COLOR_WHITE,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPostImage(),
            SizedBox(height: ScreenUtil().setHeight(20)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(20),
              ),
              child: Row(
                children: [
                  _buildAvatar(),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomFont(
                          text: widget.userName,
                          fontSize: ScreenUtil().setSp(20),
                          color: FB_TEXT_COLOR_WHITE,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomFont(
                              text: widget.date,
                              fontSize: ScreenUtil().setSp(15),
                              color: FB_LIGHT_PRIMARY,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: FB_LIGHT_PRIMARY,
                              size: ScreenUtil().setSp(18),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.more_horiz,
                    color: FB_LIGHT_PRIMARY,
                  ),
                ],
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(15)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(20),
              ),
              child: CustomFont(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(18),
                color: FB_TEXT_COLOR_WHITE,
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(30)),
            Divider(color: FB_PRIMARY.withValues(alpha: 0.4)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: _toggleLike,
                    icon: Icon(
                      Icons.thumb_up,
                      color: _isLiked ? FB_SECONDARY : FB_LIGHT_PRIMARY,
                    ),
                    label: CustomFont(
                      text: (_likes == 0) ? 'Like' : _likes.toString(),
                      fontSize: ScreenUtil().setSp(12),
                      color: _isLiked ? FB_SECONDARY : FB_TEXT_COLOR_WHITE,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.comment,
                      color: FB_SECONDARY,
                    ),
                    label: CustomFont(
                      text: 'Comment',
                      fontSize: ScreenUtil().setSp(12),
                      color: FB_TEXT_COLOR_WHITE,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.redo,
                      color: FB_SECONDARY,
                    ),
                    label: CustomFont(
                      text: 'Share',
                      fontSize: ScreenUtil().setSp(12),
                      color: FB_TEXT_COLOR_WHITE,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}