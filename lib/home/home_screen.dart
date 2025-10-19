import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:instagram_clone/app.components/app-bottom-navigation-bar.dart';
import 'package:instagram_clone/app.components/post-list-view.dart';
import 'package:instagram_clone/posts/post.dart';
import 'package:instagram_clone/posts/post.service.dart';
import '../app.constants.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final PostService postService = PostService();

  final int currentScreenIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0.0,
          toolbarHeight: 64.0,
          leading: Padding(
            padding: EdgeInsets.only(left: AppConstants.defaultPaddingValue),
            child: SvgPicture.asset(
                "assets/app-logos/instagram-clone-logo-text-dark.svg",
                semanticsLabel: "Text logo"),
          ),
          leadingWidth: 96.0,
          actions: [
            IconButton(
              padding: EdgeInsets.only(right: AppConstants.defaultPaddingValue),
              onPressed: () => print('Heart'),
              icon: const Icon(CupertinoIcons.heart),
            )
          ],
        ),
        body: SafeArea(
          child: StreamBuilder<List<Post>>(
              stream: postService.getPosts(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  print("Error: ${snapshot.error}");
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
                );
              }),
        ),
        bottomNavigationBar: AppBottomNavigationBar(
          currentIndex: currentScreenIndex,
        ));
  }
}
