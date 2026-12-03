import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hernandez_mobprog/constants.dart';
import 'package:hernandez_mobprog/data/dummy_data.dart';
import 'package:hernandez_mobprog/widgets/app_image.dart';
import 'package:hernandez_mobprog/widgets/custom_button.dart';
import 'package:hernandez_mobprog/widgets/custom_info.dart';
import 'package:hernandez_mobprog/widgets/custom_text.dart';
import 'package:hernandez_mobprog/widgets/post_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          const SliverToBoxAdapter(child: _ProfileHeader()),
          const SliverPersistentHeader(pinned: true, delegate: _TabBarDelegate()),
        ],
        body: const TabBarView(
          children: [_PostsTab(), _AboutTab(), _PhotosTab()],
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatefulWidget {
  const _ProfileHeader();

  @override
  State<_ProfileHeader> createState() => _ProfileHeaderState();
}

class _ProfileHeaderState extends State<_ProfileHeader> {
  // Enhancement 2: follower count reacts to the Follow button
  bool _isFollowing = false;

  int get _followers => profile.followers + (_isFollowing ? 1 : 0);

  @override
  Widget build(BuildContext context) {
    final double coverHeight = ScreenUtil().setHeight(180);
    final double avatarRadius = ScreenUtil().setWidth(48);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            AppImage(
              path: profile.coverPath,
              width: double.infinity,
              height: coverHeight,
              fallback: Container(
                height: coverHeight,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [fbAccent, fbPrimary, fbPurple],
                  ),
                ),
              ),
            ),
            Positioned(
              left: ScreenUtil().setWidth(15),
              bottom: -avatarRadius,
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: avatarRadius + 4,
                    backgroundColor: fbTextColorWhite,
                    child: AppAvatar(
                      path: profile.avatarPath,
                      name: profile.fullName,
                      radius: avatarRadius,
                    ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 4,
                    child: CircleAvatar(
                      radius: ScreenUtil().setWidth(14),
                      backgroundColor: fbLightPrimary,
                      child: Icon(
                        Icons.camera_alt,
                        size: ScreenUtil().setSp(16),
                        color: fbDarkPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: avatarRadius + ScreenUtil().setHeight(10)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(15)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: profile.fullName,
                fontSize: ScreenUtil().setSp(20),
                color: fbDarkPrimary,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(height: ScreenUtil().setHeight(4)),
              Text.rich(
                TextSpan(
                  style: TextStyle(
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey.shade700,
                  ),
                  children: [
                    TextSpan(
                      text: formatCount(_followers),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: fbDarkPrimary,
                      ),
                    ),
                    TextSpan(text: _followers == 1 ? ' follower • ' : ' followers • '),
                    TextSpan(
                      text: formatCount(profile.following),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: fbDarkPrimary,
                      ),
                    ),
                    const TextSpan(text: ' following'),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              Row(
                children: [
                  CustomButton(
                    text: _isFollowing ? 'Following' : 'Follow',
                    icon: _isFollowing ? Icons.check : Icons.person_add_alt_1,
                    onPressed: () =>
                        setState(() => _isFollowing = !_isFollowing),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  CustomButton(
                    text: 'Message',
                    icon: Icons.chat_bubble_outline,
                    filled: false,
                    onPressed: () {},
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
            ],
          ),
        ),
      ],
    );
  }
}

/// Enhancement 3: wall posts reuse PostCard (formerly newsfeed_card).
class _PostsTab extends StatelessWidget {
  const _PostsTab();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: profilePosts.length,
      itemBuilder: (context, index) => PostCard(post: profilePosts[index]),
    );
  }
}

/// Enhancement 4: About tab, built from CustomInfo rows.
class _AboutTab extends StatelessWidget {
  const _AboutTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(8)),
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            ScreenUtil().setWidth(15),
            ScreenUtil().setHeight(6),
            ScreenUtil().setWidth(15),
            ScreenUtil().setHeight(4),
          ),
          child: CustomText(
            text: 'Intro',
            fontSize: ScreenUtil().setSp(17),
            color: fbDarkPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(15)),
          child: CustomText(
            text: 'Student at National University. Building Monciverse, '
                'one Flutter widget at a time.',
            fontSize: ScreenUtil().setSp(13),
            color: Colors.grey.shade800,
          ),
        ),
        const Divider(height: 24),
        for (final entry in aboutEntries)
          CustomInfo(
            icon: entry.icon,
            title: entry.title,
            description: entry.detail,
            showMenu: false,
          ),
      ],
    );
  }
}

/// Enhancement 5: photos in a GridView.
class _PhotosTab extends StatelessWidget {
  const _PhotosTab();

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(ScreenUtil().setWidth(4)),
      itemCount: profilePhotos.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
      ),
      itemBuilder: (context, index) => ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: AppImage(
          path: profilePhotos[index],
          fallback: Container(
            color: fbLightPrimary.withValues(alpha: 0.5),
            child: const Icon(Icons.broken_image_outlined, color: fbSecondary),
          ),
        ),
      ),
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  const _TabBarDelegate();

  static const TabBar _tabBar = TabBar(
    labelColor: fbPrimary,
    unselectedLabelColor: Colors.grey,
    indicatorColor: fbPrimary,
    tabs: [
      Tab(text: 'Posts'),
      Tab(text: 'About'),
      Tab(text: 'Photos'),
    ],
  );

  @override
  double get minExtent => _tabBar.preferredSize.height;

  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(color: fbTextColorWhite, child: _tabBar);
  }

  @override
  bool shouldRebuild(covariant _TabBarDelegate oldDelegate) => false;
}
