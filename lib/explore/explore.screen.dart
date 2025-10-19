import 'dart:async';

import 'package:flutter/material.dart';
import 'package:instagram_clone/app.components/app-bottom-navigation-bar.dart';
import 'package:instagram_clone/app.components/media-thumbnail.dart';

import '../posts/post.dart';
import '../posts/post.service.dart';
import '../user/user-profile.dart';
import '../user/user-profile.service.dart';
import '../user/user_page_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    super.key,
  });

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  final PostService postService = PostService();
  final UserProfileService userProfileService = UserProfileService();

  final int currentScreenIndex = 1;

  List<UserProfile> _userProfiles = [];
  Timer? _debounceTimer;
  bool _isLoading = false;

  Future<void> _handleUserSearch(String searchText) async {
    if (searchText.isEmpty) {
      setState(() {
        _userProfiles = [];
      });
      return;
    }
    setState(() {
      _isLoading = true;
    });
    try {
      final userProfilesResult =
          await userProfileService.getUsersByUserNameSearch(searchText);
      setState(() {
        _userProfiles = userProfilesResult;
        _isLoading = false;
      });
    } catch (error) {
      setState(() {
        _userProfiles = [];
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            child: Column(children: [
          Padding(
            padding:
                const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
            child: TextField(
              controller: _searchController,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(100.0),
                  borderSide: BorderSide.none,
                ),
                hintText: "Search by username...",
                filled: true,
                fillColor: Colors.black12,
              ),
              onChanged: (searchText) {
                _debounceTimer?.cancel();
                _debounceTimer = Timer(const Duration(microseconds: 500), () {
                  _handleUserSearch(searchText);
                });
              },
            ),
          ),
          if (_isLoading)
            const CircularProgressIndicator(
              strokeWidth: 2.0,
            ),
          if (!_isLoading &&
              _searchController.text.isNotEmpty &&
              _userProfiles.isEmpty)
            const Text("No user found"),
          if (_searchController.text.isNotEmpty)
            Expanded(
                child: ListView.builder(
              itemCount: _userProfiles.length,
              itemBuilder: (context, index) {
                final userProfile = _userProfiles[index];
                return InkWell(
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => UserPageScreen(
                                currentScreenIndex: currentScreenIndex,
                                userId: userProfile.uid,
                                userName: userProfile.userName,
                              ))),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 8.0),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 30.0,
                          height: 30.0,
                          child: CircleAvatar(
                            backgroundImage: NetworkImage(userProfile.avatar),
                          ),
                        ),
                        const SizedBox(
                          width: 8.0,
                        ),
                        Text(userProfile.userName,
                            style: const TextStyle(fontSize: 12.0))
                      ],
                    ),
                  ),
                );
              },
            )),
          if (_searchController.text.isEmpty)
            Expanded(
              child: StreamBuilder<List<Post>>(
                  stream: postService.getPosts(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    List<Post> posts = snapshot.data ?? [];

                    List<UserPostMedia> allUserPostMedia = posts
                        .asMap()
                        .entries
                        .expand((postEntry) => postEntry.value.media
                            .asMap()
                            .entries
                            .map((mediaEntry) => UserPostMedia(
                                userId: posts[postEntry.key].userId,
                                media: mediaEntry.value,
                                mediaIndex: mediaEntry.key)))
                        .toList();

                    return GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 1,
                          crossAxisSpacing: 1,
                        ),
                        itemCount: allUserPostMedia.length,
                        itemBuilder: (context, index) {
                          UserPostMedia userPostMedia = allUserPostMedia[index];
                          return MediaThumbnail(
                            userPostMedia: userPostMedia,
                            currentScreenIndex: currentScreenIndex,
                          );
                        });
                  }),
            ),
        ])),
        bottomNavigationBar: AppBottomNavigationBar(
          currentIndex: currentScreenIndex,
        ));
  }
}
