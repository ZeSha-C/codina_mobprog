import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class _PostItem {
  const _PostItem({
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.hasImage,
    required this.date,
    required this.profileImage,
    this.postImage,
  });

  final String userName;
  final String postContent;
  final int numOfLikes;
  final bool hasImage;
  final String date;
  final String profileImage;
  final String? postImage;
}

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const List<_PostItem> _posts = [
    _PostItem(
      userName: 'Ryan Bergara',
      postContent: 'WHY WOULD YOU SAY THAT',
      numOfLikes: 666,
      hasImage: false,
      date: 'October 27, 2016',
      profileImage: 'assets/images/Ryan.png',
    ),
    _PostItem(
      userName: 'Shane Madej',
      postContent: 'Hey there demons, it\'s me, ya boy',
      numOfLikes: 666,
      hasImage: true,
      date: 'October 27, 2016',
      profileImage: 'assets/images/Shane.png',
      postImage: 'assets/images/demons.png',
    ),
    _PostItem(
      userName: 'Hatsune Miku',
      postContent:
          'Soundcheck is done! Ready to light up the stage tonight with Teto!',
      numOfLikes: 390,
      hasImage: true,
      date: 'November 29, 2026',
      profileImage: 'assets/images/miku.png',
      postImage: 'assets/images/miku_teto_concert.png',
    ),
    _PostItem(
      userName: 'Kasane Teto',
      postContent:
          'Packed crowd tonight! Thank you everyone for singing along to every track!',
      numOfLikes: 315,
      hasImage: false,
      date: 'November 29, 2026',
      profileImage: 'assets/images/teto.png',
    ),
    _PostItem(
      userName: 'Finn Mertens',
      postContent:
          'Setting up camp and chilling by the fire with Jake after a long quest.',
      numOfLikes: 210,
      hasImage: true,
      date: 'November 28, 2026',
      profileImage: 'assets/images/finn.png',
      postImage: 'assets/images/finn_jake_chill.png',
    ),
    _PostItem(
      userName: 'Jake the Dog',
      postContent:
          'Roasting marshmallows with Finn by the campfire under the stars. Algebraic night.',
      numOfLikes: 275,
      hasImage: false,
      date: 'November 28, 2026',
      profileImage: 'assets/images/jake.png',
    ),
    _PostItem(
      userName: 'Monika',
      postContent:
          'Just lounging around and hanging out with everyone in the clubroom after class!',
      numOfLikes: 184,
      hasImage: true,
      date: 'November 27, 2026',
      profileImage: 'assets/images/monika.png',
      postImage: 'assets/images/ddlc_clubroom.png',
    ),
    _PostItem(
      userName: 'Sayori',
      postContent:
          'Kicking back in the clubroom with everyone! Honestly didn\'t want to get up from my desk today.',
      numOfLikes: 221,
      hasImage: false,
      date: 'November 27, 2026',
      profileImage: 'assets/images/sayori.png',
    ),
    _PostItem(
      userName: 'Natsuki',
      postContent:
          'Reading manga in the corner while everyone else lounges around the clubroom.',
      numOfLikes: 195,
      hasImage: false,
      date: 'November 26, 2026',
      profileImage: 'assets/images/natsuki.png',
    ),
    _PostItem(
      userName: 'Yuri',
      postContent:
          'Enjoying a quiet, laid-back afternoon reading a novel in the clubroom.',
      numOfLikes: 167,
      hasImage: false,
      date: 'November 26, 2026',
      profileImage: 'assets/images/yuri.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          userName: post.userName,
          postContent: post.postContent,
          numOfLikes: post.numOfLikes,
          hasImage: post.hasImage,
          date: post.date,
          profileImage: post.profileImage,
          postImage: post.postImage,
        );
      },
    );
  }
}