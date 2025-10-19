import 'package:flutter/material.dart';
import 'package:instagram_clone/Home/home_screen.dart';
import 'package:instagram_clone/auth/auth.screens/login_screen.dart';
import 'package:instagram_clone/auth/auth.screens/signup_email_screen.dart';

import 'package:provider/provider.dart';

import '../../user/user-profile.dart';
import '../../user/user-profile.provider.dart';

class AuthManagerScreen extends StatelessWidget {
  const AuthManagerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<UserProfileProvider>(context);
    if (authProvider.hasSignedUpBefore) {
      return LoginScreen();
    }

    return StreamBuilder(
        stream: authProvider.userProfileStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.active) {
            final UserProfile? userAccount = snapshot.data;
            if (userAccount == null) {
              return authProvider.hasSignedUpBefore
                  ? const LoginScreen()
                  : SignupEmailScreen();
            }
            return HomeScreen();
          }
          return const Scaffold(
              backgroundColor: Colors.white,
              body: Center(child: CircularProgressIndicator()));
        });
  }
}
