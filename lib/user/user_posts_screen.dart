import 'package:flutter/material.dart';
import 'package:instagram_clone/app.components/app-bottom-navigation-bar.dart';

import '../app.components/post-list-view.dart';
import '../posts/post.dart';
import '../posts/post.service.dart';

class UserPostsScreen extends StatelessWidget {
  final String userId;
  final int currentScreenIndex;
  final int? currentMediaIndex;

  UserPostsScreen(
      {super.key,
      required this.userId,
      required this.currentScreenIndex,
      this.currentMediaIndex});

  final PostService postService = PostService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
          child: StreamBuilder<List<Post>>(
              stream: postService.getPostsByUserId(userId),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return const Center(child: Text('error'));
                }
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No posts found'));
                }
                List<Post> posts = snapshot.data!;

                return PostListView(
                  posts: posts,
                  currentScreenIndex: currentScreenIndex,
                  postService: postService,
                  currentMediaIndex: currentMediaIndex,
                );
              }),
        ),
        bottomNavigationBar: AppBottomNavigationBar(
          currentIndex: currentScreenIndex,
        ));
  }
}
