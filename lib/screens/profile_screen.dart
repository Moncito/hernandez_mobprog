import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hernandez_mobprog/constants.dart';
import 'package:hernandez_mobprog/data/dummy_data.dart';
import 'package:hernandez_mobprog/widgets/custom_button.dart';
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
          SliverToBoxAdapter(child: _ProfileHeader()),
          const SliverPersistentHeader(pinned: true, delegate: _TabBarDelegate()),
        ],
        body: TabBarView(
          children: [
            ListView(
              padding: EdgeInsets.zero,
              children: profilePosts.map((p) => PostCard(post: p)).toList(),
            ),
            const Center(child: Text('About Section')),
            const Center(child: Text('Photos Section')),
          ],
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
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
            Image.network(
              profile.coverPath,
              width: double.infinity,
              height: coverHeight,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: coverHeight,
                color: fbLightPrimary,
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
                    child: CircleAvatar(
                      radius: avatarRadius,
                      backgroundImage: AssetImage(profile.avatarPath),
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
              CustomText(
                text: '${formatCount(profile.followers)} followers • '
                    '${formatCount(profile.following)} following',
                fontSize: ScreenUtil().setSp(12),
                color: Colors.grey.shade700,
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              Row(
                children: [
                  CustomButton(text: 'Follow', onPressed: () {}),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  CustomButton(
                    text: 'Message',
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
