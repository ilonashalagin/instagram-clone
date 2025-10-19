import 'package:flutter/material.dart';
import 'package:instagram_clone/auth/auth_service.dart';
import 'package:instagram_clone/user/user-profile.dart';
import '../user/user-profile.service.dart';

class AppFollowButton extends StatefulWidget {
  final Color? color;
  final String followedUserId;

  const AppFollowButton({
    super.key,
    this.color = Colors.white,
    required this.followedUserId,
  });

  @override
  State<AppFollowButton> createState() => _AppFollowButtonState();
}

class _AppFollowButtonState extends State<AppFollowButton> {
  final UserProfileService _userProfileService = UserProfileService();
  final AuthService _authService = AuthService();

  String _currentUserId = "";
  bool _isCurrentlyFollowing = false;

  @override
  void initState() {
    _getCurrentUserProfile();
    super.initState();
  }

  Future<void> _getCurrentUserProfile() async {
    try {
      UserProfile? currentUserProfile = await _userProfileService
          .getUserProfile(_authService.currentFirebaseUser!.uid);
      if (currentUserProfile != null) {
        setState(() {
          _currentUserId = currentUserProfile.uid;
          _isCurrentlyFollowing =
              currentUserProfile.following.contains(widget.followedUserId);
        });
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_currentUserId == widget.followedUserId) {
      return Container();
    }
    return OutlinedButton(
        onPressed: () async {
          UserProfile? updatedUserProfile =
              await _userProfileService.toggleFollowStatus(
                  currentUserId: _currentUserId,
                  followedUserId: widget.followedUserId,
                  isCurrentlyFollowing: _isCurrentlyFollowing);
          if (updatedUserProfile != null) {
            setState(() {
              _currentUserId = updatedUserProfile.uid;
              _isCurrentlyFollowing =
                  updatedUserProfile.following.contains(widget.followedUserId);
            });
          }
        },
        style: OutlinedButton.styleFrom(
            side: BorderSide(
              color: widget.color!,
              width: 1,
            ),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4.0)),
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
            minimumSize: Size.zero),
        child: Text(
          _isCurrentlyFollowing ? "Following" : "Follow",
          style: TextStyle(color: widget.color, fontSize: 10.0),
        ));
  }
}
