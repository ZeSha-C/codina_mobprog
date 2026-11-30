import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_font.dart';
import 'like_comment.dart';

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? profileImage;
  final String? postImage;

  const NewsFeedCard({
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
                profileImage != null
                    ? CircleAvatar(
                        radius: ScreenUtil().setSp(18),
                        backgroundImage: AssetImage(profileImage!),
                      )
                    : const Icon(
                        Icons.person,
                        color: FB_SECONDARY,
                      ),
                SizedBox(
                  width: ScreenUtil().setWidth(10),
                ),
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
                        SizedBox(
                          width: ScreenUtil().setWidth(3),
                        ),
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
            hasImage
                ? (postImage != null
                    ? Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: ScreenUtil().setHeight(5),
                        ),
                        child: Image.asset(
                          postImage!,
                          width: double.infinity,
                          height: ScreenUtil().setHeight(200),
                          fit: BoxFit.cover,
                        ),
                      )
                    : const Placeholder())
                : SizedBox(
                    height: ScreenUtil().setHeight(1),
                  ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                LikeComment(
                  icon: Icons.thumb_up,
                  label: numOfLikes.toString(),
                  color: FB_SECONDARY,
                  onPressed: () {
                    print('Liked');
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
                SizedBox(
                  width: ScreenUtil().setWidth(10),
                ),
                Container(
                  padding: EdgeInsets.fromLTRB(ScreenUtil().setSp(10), 0, 0, 0),
                  alignment: Alignment.centerLeft,
                  height: ScreenUtil().setHeight(25),
                  width: ScreenUtil().setWidth(330),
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
              ],
            ),
            SizedBox(
              height: ScreenUtil().setHeight(10),
            ),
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