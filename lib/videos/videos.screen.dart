import 'package:flutter/material.dart';
import 'package:instagram_clone/videos/videos.post-list-view.dart';

import '../home/media.dart';
import '../posts/post.dart';
import '../posts/post.service.dart';
import '../user/user-profile.service.dart';

class VideosScreen extends StatelessWidget {
  VideosScreen({
    super.key,
  });

  final PostService postService = PostService();

  final UserProfileService userProfileService = UserProfileService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: StreamBuilder<List<Post>>(
          stream: postService.getPosts(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                  body: Center(child: CircularProgressIndicator()));
            }
            if (snapshot.hasError) {
              return const Scaffold(body: Center(child: Text('error')));
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Scaffold(
                  body: Center(child: Text('No posts found')));
            }
            List<Post> posts = snapshot.data!;

            List<PostVideo> postVideos = posts.map((post) {
              return PostVideo(
                  post: post,
                  videoMedia: post.media
                      .where((mediaItem) => mediaItem.type == MediaType.video)
                      .toList());
            }).toList();

            return VideosPostListView(
              postVideos: postVideos
                  .where((postVideo) => postVideo.videoMedia.isNotEmpty)
                  .toList(),
              currentScreenIndex: 3,
            );
          }),
    ));
  }
}
