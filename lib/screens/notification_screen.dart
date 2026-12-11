import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_info.dart';

class _NotificationItem {
  const _NotificationItem({
    required this.name,
    required this.post,
    required this.description,
    this.profileImageUrl,
    this.postImageUrl,
    required this.date,
    required this.numOfLikes,
  });

  final String name;
  final String post;
  final String description;
  final String? profileImageUrl;
  final String? postImageUrl;
  final String date;
  final int numOfLikes;
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static const List<_NotificationItem> _notifications = [
    _NotificationItem(
      name: 'Ryan Bergara',
      post: 'WHY WOULD YOU SAY THAT',
      description: 'Posted a new status update',
      profileImageUrl: 'assets/images/Ryan.png',
      date: 'October 28, 2026',
      numOfLikes: 84,
    ),
    _NotificationItem(
      name: 'Shane Madej',
      post: 'Hey there demons, it\'s me, ya boy',
      description: 'Shared a new photo',
      profileImageUrl: 'assets/images/Shane.png',
      postImageUrl: 'assets/images/demons.png',
      date: 'October 31, 2026',
      numOfLikes: 215,
    ),
    _NotificationItem(
      name: 'Hatsune Miku',
      post: 'Live Concert Setlist',
      description: 'Shared a photo from tonight\'s concert stage',
      profileImageUrl: 'assets/images/miku.png',
      postImageUrl: 'assets/images/miku_teto_concert.png',
      date: 'November 5, 2026',
      numOfLikes: 540,
    ),
    _NotificationItem(
      name: 'Kasane Teto',
      post: 'Encore Performance',
      description: 'Mentioned you: "Ready for the duet encore!"',
      profileImageUrl: 'assets/images/teto.png',
      postImageUrl: 'assets/images/miku_teto_concert.png',
      date: 'November 5, 2026',
      numOfLikes: 412,
    ),
    _NotificationItem(
      name: 'Finn Mertens',
      post: 'Campfire Hangout',
      description: 'Posted a photo chilling by the campfire with Jake',
      profileImageUrl: 'assets/images/finn.png',
      postImageUrl: 'assets/images/finn_jake_chill.png',
      date: 'November 12, 2026',
      numOfLikes: 318,
    ),
    _NotificationItem(
      name: 'Jake the Dog',
      post: 'Campfire Marshmallows',
      description: 'Tagged you: "Pull up a log by the fire!"',
      profileImageUrl: 'assets/images/jake.png',
      postImageUrl: 'assets/images/finn_jake_chill.png',
      date: 'November 12, 2026',
      numOfLikes: 290,
    ),
    _NotificationItem(
      name: 'Monika',
      post: 'Clubroom Hangout',
      description: 'Shared a photo lounging in the clubroom with everyone',
      profileImageUrl: 'assets/images/monika.png',
      postImageUrl: 'assets/images/ddlc_clubroom.png',
      date: 'November 18, 2026',
      numOfLikes: 375,
    ),
    _NotificationItem(
      name: 'Sayori',
      post: 'Afternoon Nap in the Clubroom',
      description: 'Commented: "Too comfy to go home!"',
      profileImageUrl: 'assets/images/sayori.png',
      postImageUrl: 'assets/images/ddlc_clubroom.png',
      date: 'November 18, 2026',
      numOfLikes: 264,
    ),
    _NotificationItem(
      name: 'Natsuki',
      post: 'Clubroom Manga Corner',
      description: 'Liked your post',
      profileImageUrl: 'assets/images/natsuki.png',
      date: 'November 20, 2026',
      numOfLikes: 198,
    ),
    _NotificationItem(
      name: 'Yuri',
      post: 'Quiet Clubroom Afternoon',
      description: 'Recommended a novel in your comments',
      profileImageUrl: 'assets/images/yuri.png',
      date: 'November 21, 2026',
      numOfLikes: 231,
    ),
    _NotificationItem(
      name: 'Ryan Bergara',
      post: 'Bridgewater Case',
      description: 'Liked your comment',
      profileImageUrl: 'assets/images/Ryan.png',
      date: 'November 24, 2026',
      numOfLikes: 112,
    ),
    _NotificationItem(
      name: 'Shane Madej',
      post: 'Hotdog Stand',
      description: 'Shared your post',
      profileImageUrl: 'assets/images/Shane.png',
      date: 'November 25, 2026',
      numOfLikes: 167,
    ),
    _NotificationItem(
      name: 'Hatsune Miku',
      post: 'Vocaloid Live Tour',
      description: 'Liked your post',
      profileImageUrl: 'assets/images/miku.png',
      date: 'November 27, 2026',
      numOfLikes: 489,
    ),
    _NotificationItem(
      name: 'Kasane Teto',
      post: 'Baguette Break',
      description: 'Reacted to your photo',
      profileImageUrl: 'assets/images/teto.png',
      date: 'November 29, 2026',
      numOfLikes: 356,
    ),
    _NotificationItem(
      name: 'Finn Mertens',
      post: 'Night Sky by the Fire',
      description: 'Liked your post',
      profileImageUrl: 'assets/images/finn.png',
      date: 'December 1, 2026',
      numOfLikes: 204,
    ),
    _NotificationItem(
      name: 'Jake the Dog',
      post: 'Campfire Stories',
      description: 'Commented: "Best way to end an adventure!"',
      profileImageUrl: 'assets/images/jake.png',
      date: 'December 2, 2026',
      numOfLikes: 185,
    ),
    _NotificationItem(
      name: 'Monika',
      post: 'After-Class Chill',
      description: 'Liked your post',
      profileImageUrl: 'assets/images/monika.png',
      date: 'December 3, 2026',
      numOfLikes: 310,
    ),
    _NotificationItem(
      name: 'Sayori',
      post: 'Clubroom Shenanigans',
      description: 'Shared your post',
      profileImageUrl: 'assets/images/sayori.png',
      date: 'December 4, 2026',
      numOfLikes: 245,
    ),
    _NotificationItem(
      name: 'Natsuki',
      post: 'Clubroom Desk Lounging',
      description: 'Commented: "Not bad at all!"',
      profileImageUrl: 'assets/images/natsuki.png',
      date: 'December 5, 2026',
      numOfLikes: 176,
    ),
    _NotificationItem(
      name: 'Yuri',
      post: 'Clubroom Reading Session',
      description: 'Liked your post',
      profileImageUrl: '',
      date: 'December 6, 2026',
      numOfLikes: 229,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: FB_TEXT_COLOR_WHITE,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(
          color: FB_LIGHT_PRIMARY,
          thickness: 1,
        ),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return CustomInfo(
            name: item.name,
            post: item.post,
            description: item.description,
            profileImageUrl: item.profileImageUrl,
            imageUrl: item.postImageUrl,
            date: item.date,
            numOfLikes: item.numOfLikes,
          );
        },
      ),
    );
  }
}