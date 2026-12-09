import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hernandez_mobprog/constants.dart';
import 'package:hernandez_mobprog/models/post.dart';
import 'package:hernandez_mobprog/widgets/app_image.dart';
import 'package:hernandez_mobprog/widgets/custom_text.dart';

/// Full view of a single post.
class DetailScreen extends StatefulWidget {
  final Post post;

  const DetailScreen({super.key, required this.post});

  /// Opens the detail screen for [post]. Shared by every widget that
  /// links to a post, so the navigation code lives in one place.
  static void open(BuildContext context, Post post) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetailScreen(post: post)),
    );
  }

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // Enhancement 3: the like count lives in the state so it can change
  late int _numOfLikes = widget.post.numOfLikes;
  bool _liked = false;

  void _like() {
    setState(() {
      _numOfLikes++;
      _liked = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Post post = widget.post;
    final String imagePath = post.imagePath ?? '';

    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(post.userName)),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            children: [
              imagePath.isEmpty
                  ? SizedBox(height: ScreenUtil().setHeight(0))
                  : AppImage(
                      path: imagePath,
                      width: double.infinity,
                      fallback: const SizedBox.shrink(),
                    ),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    // Enhancement 2: picture, or person icon if none
                    AppAvatar(
                      path: post.avatarPath,
                      name: post.userName,
                      radius: ScreenUtil().setWidth(20),
                      fallbackIcon: Icons.person,
                    ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: post.userName,
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              CustomText(
                                text: formatDate(post.date),
                                fontSize: ScreenUtil().setSp(15),
                                color: Colors.grey,
                              ),
                              SizedBox(width: ScreenUtil().setWidth(3)),
                              Icon(
                                Icons.public,
                                color: Colors.grey,
                                size: ScreenUtil().setSp(18),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.more_horiz, color: Colors.grey),
                  ],
                ),
              ),
              if (post.content.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.fromLTRB(
                    ScreenUtil().setWidth(20),
                    ScreenUtil().setHeight(12),
                    ScreenUtil().setWidth(20),
                    0,
                  ),
                  child: CustomText(
                    text: post.content,
                    fontSize: ScreenUtil().setSp(14),
                    color: fbDarkPrimary,
                  ),
                ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              const Divider(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    // Enhancement 3: every click adds one like
                    TextButton.icon(
                      onPressed: _like,
                      style: TextButton.styleFrom(
                        side: BorderSide(
                          color: _liked ? fbPrimary : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      icon: Icon(
                        _liked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                        color: _liked ? fbPrimary : fbDarkPrimary,
                        size: ScreenUtil().setSp(20),
                      ),
                      label: CustomText(
                        text: (_numOfLikes == 0)
                            ? 'Like'
                            : _numOfLikes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: _liked ? fbPrimary : fbDarkPrimary,
                        fontWeight: _liked
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.comment,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(12),
                      ),
                      label: CustomText(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.share,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(12),
                      ),
                      label: CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
