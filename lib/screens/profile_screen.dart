import 'package:material_ui/material_ui.dart';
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

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  static const String _profileName = 'David Pierre R. Codina';
  static const String _followersCount = '20';
  static const String _followingCount = '27';

  static const String _coverImage = 'assets/images/ruka.png';
  static const String _avatarImage = 'assets/images/meido.png';

  static const List _profilePosts = [
    {
      'userName': _profileName,
      'postContent': 'nikocado avocado',
      'numOfLikes': 42,
      'hasImage': true,
      'date': 'December 6, 2026',
      'profileImage': _avatarImage,
      'postImage': 'assets/images/nikocado.png',
    },
    {
      'userName': _profileName,
      'postContent': 'null text',
      'numOfLikes': 19,
      'hasImage': true,
      'date': 'December 3, 2026',
      'profileImage': '',
      'postImage': null,
    },
  ];

  static const List<String> _photoItems = [
    'assets/images/ruka.png',
    'assets/images/meido.png',
    'assets/images/nikocado.png',
    'assets/images/Ryan.png',
    'assets/images/Shane.png',
    'assets/images/demons.png',
    'assets/images/miku.png',
    'assets/images/teto.png',
    'assets/images/miku_teto_concert.png',
    'assets/images/finn.png',
    'assets/images/jake.png',
    'assets/images/finn_jake_chill.png',
    'assets/images/monika.png',
    'assets/images/sayori.png',
    'assets/images/natsuki.png',
    'assets/images/yuri.png',
    'assets/images/ddlc_clubroom.png',
    '',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  ImageProvider? _resolveImage(String? path, {int width = 400}) {
    if (path == null || path.trim().isEmpty) return null;
    final trimmed = path.trim();
    final ImageProvider base =
        (trimmed.startsWith('http://') || trimmed.startsWith('https://'))
            ? NetworkImage(trimmed)
            : AssetImage(trimmed);
    return ResizeImage(base, width: width);
  }

  Widget _buildPhotoWidget(String? path) {
    if (path == null || path.trim().isEmpty) {
      return const Center(
        child: Icon(Icons.image_not_supported, color: FB_SECONDARY, size: 32),
      );
    }
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return Image.network(
        path,
        fit: BoxFit.cover,
        cacheWidth: 360,
        errorBuilder: (context, error, stackTrace) => const Center(
          child: Icon(Icons.broken_image, color: FB_SECONDARY),
        ),
      );
    }
    return Image.asset(
      path,
      fit: BoxFit.cover,
      cacheWidth: 360,
      errorBuilder: (context, error, stackTrace) => const Center(
        child: Icon(Icons.broken_image, color: FB_SECONDARY),
      ),
    );
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: FB_DARK_PRIMARY,
        content: CustomFont(
          text: message,
          fontSize: ScreenUtil().setSp(12),
          color: FB_TEXT_COLOR_WHITE,
        ),
      ),
    );
  }

  Widget _buildPostsTab() {
    return Column(
      children: _profilePosts.map((post) {
        return PostCard(
          userName: post['userName'] as String,
          postContent: post['postContent'] as String,
          numOfLikes: post['numOfLikes'] as int,
          hasImage: post['hasImage'] as bool,
          date: post['date'] as String,
          profileImage: post['profileImage'] as String?,
          postImage: post['postImage'] as String?,
        );
      }).toList(),
    );
  }

  Widget _buildAboutTab() {
    return Padding(
      padding: EdgeInsets.all(ScreenUtil().setSp(12)),
      child: Column(
        children: [
          CustomInfo(
            name: 'School',
            post: 'National University - Manila',
            description: 'College of Computing and Information Technologies',
            labelPrefix: '',
            isDark: true,
            atProfile: true,
            icon: Icon(
              Icons.school,
              size: ScreenUtil().setSp(30),
              color: FB_SECONDARY,
            ),
          ),
          SizedBox(height: ScreenUtil().setHeight(8)),
          CustomInfo(
            name: 'Address',
            post: 'Manila, Philippines',
            description: 'Current City',
            labelPrefix: '',
            isDark: true,
            atProfile: true,
            icon: Icon(
              Icons.location_on,
              size: ScreenUtil().setSp(30),
              color: FB_SECONDARY,
            ),
          ),
          SizedBox(height: ScreenUtil().setHeight(8)),
          CustomInfo(
            name: 'Birthday',
            post: 'April 7, 2005',
            description: '21 years old',
            labelPrefix: '',
            isDark: true,
            atProfile: true,
            icon: Icon(
              Icons.cake,
              size: ScreenUtil().setSp(30),
              color: FB_SECONDARY,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhotosTab() {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: ScreenUtil().setSp(10),
      mainAxisSpacing: ScreenUtil().setSp(10),
      padding: EdgeInsets.all(ScreenUtil().setSp(12)),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: _photoItems.map((path) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
          child: Container(
            color: FB_PRIMARY.withValues(alpha: 0.25),
            child: _buildPhotoWidget(path),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCurrentTabContent() {
    switch (_tabController.index) {
      case 1:
        return _buildAboutTab();
      case 2:
        return _buildPhotosTab();
      case 0:
      default:
        return _buildPostsTab();
    }
  }

  @override
  Widget build(BuildContext context) {
    final coverProvider = _resolveImage(_coverImage, width: 720);
    final avatarProvider = _resolveImage(_avatarImage, width: 160);

    return Container(
      color: FB_DARK_PRIMARY,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: ScreenUtil().setHeight(235),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: ScreenUtil().setHeight(180),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: FB_PRIMARY,
                      image: coverProvider != null
                          ? DecorationImage(
                              image: coverProvider,
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: coverProvider == null
                        ? const Center(
                            child: Icon(
                              Icons.image,
                              size: 40,
                              color: FB_TEXT_COLOR_WHITE,
                            ),
                          )
                        : null,
                  ),
                  Positioned(
                    left: ScreenUtil().setWidth(16),
                    bottom: 0,
                    child: Stack(
                      children: [
                        Container(
                          padding: EdgeInsets.all(ScreenUtil().setSp(3)),
                          decoration: const BoxDecoration(
                            color: FB_SECONDARY,
                            shape: BoxShape.circle,
                          ),
                          child: CircleAvatar(
                            radius: ScreenUtil().setSp(44),
                            backgroundColor: FB_PRIMARY,
                            backgroundImage: avatarProvider,
                            child: avatarProvider == null
                                ? Icon(
                                    Icons.person,
                                    size: ScreenUtil().setSp(40),
                                    color: FB_TEXT_COLOR_WHITE,
                                  )
                                : null,
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            padding: EdgeInsets.all(ScreenUtil().setSp(6)),
                            decoration: const BoxDecoration(
                              color: FB_PRIMARY,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.camera_alt,
                              size: ScreenUtil().setSp(14),
                              color: FB_TEXT_COLOR_WHITE,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomFont(
                    text: _profileName,
                    fontSize: ScreenUtil().setSp(20),
                    fontWeight: FontWeight.bold,
                    color: FB_TEXT_COLOR_WHITE,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(6)),
                  Row(
                    children: [
                      CustomFont(
                        text: _followersCount,
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.bold,
                        color: FB_SECONDARY,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(4)),
                      CustomFont(
                        text: 'followers',
                        fontSize: ScreenUtil().setSp(14),
                        color: FB_LIGHT_PRIMARY,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(8)),
                      Icon(
                        Icons.circle,
                        size: ScreenUtil().setSp(5),
                        color: FB_LIGHT_PRIMARY,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(8)),
                      CustomFont(
                        text: _followingCount,
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.bold,
                        color: FB_SECONDARY,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(4)),
                      CustomFont(
                        text: 'following',
                        fontSize: ScreenUtil().setSp(14),
                        color: FB_LIGHT_PRIMARY,
                      ),
                    ],
                  ),
                  SizedBox(height: ScreenUtil().setHeight(12)),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          buttonType: 'elevated',
                          buttonName: 'Follow',
                          fontColor: FB_DARK_PRIMARY,
                          outlineColor: FB_SECONDARY,
                          onPressed: () =>
                              _showSnack('Following $_profileName'),
                        ),
                      ),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      Expanded(
                        child: CustomButton(
                          buttonType: 'outlined',
                          buttonName: 'Message',
                          fontColor: FB_TEXT_COLOR_WHITE,
                          outlineColor: FB_SECONDARY,
                          onPressed: () =>
                              _showSnack('Messaging $_profileName'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(12)),
            TabBar(
              controller: _tabController,
              onTap: (_) => setState(() {}),
              labelColor: FB_SECONDARY,
              unselectedLabelColor: FB_LIGHT_PRIMARY,
              indicatorColor: FB_SECONDARY,
              tabs: const [
                Tab(text: 'Posts'),
                Tab(text: 'About'),
                Tab(text: 'Photos'),
              ],
            ),
            _buildCurrentTabContent(),
          ],
        ),
      ),
    );
  }
}