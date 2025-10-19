import 'package:flutter/material.dart';
import 'package:instagram_clone/auth/auth.screens/auth_manager.screen.dart';

import 'package:instagram_clone/auth/auth.screens/login_screen.dart';
import 'package:instagram_clone/auth/auth.screens/signup-email-otp-screen.dart';
import 'package:instagram_clone/auth/auth.screens/signup_email_screen.dart';
import 'package:instagram_clone/auth/auth.screens/signup_password_screen.dart';
import 'package:instagram_clone/user/user.profile.screen.dart';
import 'package:instagram_clone/videos/videos.screen.dart';
import 'Home/home_screen.dart';
import 'explore/explore.screen.dart';
import 'posts/posts.screen.dart';

class AppRoutes {
  static const String signup = '/signup';
  static const String signupOtpEmail = '/signup-otp-email';
  static const String signupPassword = '/signup-password';
  static const String login = '/login';
  static const String home = '/home';
  static const String explore = '/explore';
  static const String videos = '/videos';
  static const String posts = '/posts';
  static const String userProfile = '/userProfile';

  static const Widget entryScreen = AuthManagerScreen();

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      signup: (context) => SignupEmailScreen(),
      signupOtpEmail: (context) => SignupEmailOtpScreen(),
      signupPassword: (context) => SignupPasswordScreen(),
      login: (context) => LoginScreen(),
      home: (context) => HomeScreen(),
      explore: (context) => ExploreScreen(),
      videos: (context) => VideosScreen(),
      posts: (context) => PostsScreen(),
      userProfile: (context) => UserProfileScreen()
    };
  }
}
//
