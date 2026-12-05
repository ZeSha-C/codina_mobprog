import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_info.dart';

class _NotificationItem {
  const _NotificationItem({
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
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
      imageUrl: 'assets/images/Ryan.png',
    ),
    _NotificationItem(
      name: 'Shane Madej',
      post: 'Hey there demons, it\'s me, ya boy',
      description: 'Shared a new photo',
      imageUrl: 'assets/images/Shane.png',
    ),
    _NotificationItem(
      name: 'Hatsune Miku',
      post: 'Live Concert Setlist',
      description: 'Shared a photo from tonight\'s concert stage',
      imageUrl: 'assets/images/miku.png',
    ),
    _NotificationItem(
      name: 'Kasane Teto',
      post: 'Encore Performance',
      description: 'Mentioned you: "Ready for the duet encore!"',
      imageUrl: 'assets/images/teto.png',
    ),
    _NotificationItem(
      name: 'Finn Mertens',
      post: 'Campfire Hangout',
      description: 'Posted a photo chilling by the campfire with Jake',
      imageUrl: 'assets/images/finn.png',
    ),
    _NotificationItem(
      name: 'Jake the Dog',
      post: 'Campfire Marshmallows',
      description: 'Tagged you: "Pull up a log by the fire!"',
      imageUrl: 'assets/images/jake.png',
    ),
    _NotificationItem(
      name: 'Monika',
      post: 'Clubroom Hangout',
      description: 'Shared a photo lounging in the clubroom with everyone',
      imageUrl: 'assets/images/monika.png',
    ),
    _NotificationItem(
      name: 'Sayori',
      post: 'Afternoon Nap in the Clubroom',
      description: 'Commented: "Too comfy to go home!"',
      imageUrl: 'assets/images/sayori.png',
    ),
    _NotificationItem(
      name: 'Natsuki',
      post: 'Clubroom Manga Corner',
      description: 'Liked your post',
      imageUrl: 'assets/images/natsuki.png',
    ),
    _NotificationItem(
      name: 'Yuri',
      post: 'Quiet Clubroom Afternoon',
      description: 'Recommended a novel in your comments',
      imageUrl: 'assets/images/yuri.png',
    ),
    _NotificationItem(
      name: 'Ryan Bergara',
      post: 'Bridgewater Case',
      description: 'Liked your comment',
      imageUrl: 'assets/images/Ryan.png',
    ),
    _NotificationItem(
      name: 'Shane Madej',
      post: 'Hotdog Stand',
      description: 'Shared your post',
      imageUrl: 'assets/images/Shane.png',
    ),
    _NotificationItem(
      name: 'Hatsune Miku',
      post: 'Vocaloid Live Tour',
      description: 'Liked your post',
      imageUrl: 'assets/images/miku.png',
    ),
    _NotificationItem(
      name: 'Kasane Teto',
      post: 'Baguette Break',
      description: 'Reacted to your photo',
      imageUrl: 'assets/images/teto.png',
    ),
    _NotificationItem(
      name: 'Finn Mertens',
      post: 'Night Sky by the Fire',
      description: 'Liked your post',
      imageUrl: 'assets/images/finn.png',
    ),
    _NotificationItem(
      name: 'Jake the Dog',
      post: 'Campfire Stories',
      description: 'Commented: "Best way to end an adventure!"',
      imageUrl: 'assets/images/jake.png',
    ),
    _NotificationItem(
      name: 'Monika',
      post: 'After-Class Chill',
      description: 'Liked your post',
      imageUrl: 'assets/images/monika.png',
    ),
    _NotificationItem(
      name: 'Sayori',
      post: 'Clubroom Shenanigans',
      description: 'Shared your post',
      imageUrl: 'assets/images/sayori.png',
    ),
    _NotificationItem(
      name: 'Natsuki',
      post: 'Clubroom Desk Lounging',
      description: 'Commented: "Not bad at all!"',
      imageUrl: 'assets/images/natsuki.png',
    ),
    _NotificationItem(
      name: 'Yuri',
      post: 'Clubroom Reading Session',
      description: 'Liked your post',
      imageUrl: 'assets/images/yuri.png',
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
            imageUrl: item.imageUrl,
          );
        },
      ),
    );
  }
}