import 'package:flutter/material.dart';
import 'package:instagram_clone/app_routes.dart';
import 'package:instagram_clone/auth/auth.components/signup_screen_wrapper.dart';
import 'package:instagram_clone/app.components/text_input_field.dart';
import 'package:provider/provider.dart';

import '../../user/user-profile.provider.dart';

class SignupPasswordScreen extends StatefulWidget {
  const SignupPasswordScreen({super.key});

  @override
  State<SignupPasswordScreen> createState() => _SignupPasswordScreenState();
}

class _SignupPasswordScreenState extends State<SignupPasswordScreen> {
  final TextEditingController _signupPasswordController =
      TextEditingController();
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: SignupScreenWrapper(
              headerText: "Create password",
              textInputField: TextInputField(
                textInputType: TextInputType.text,
                obscureText: true,
                label: ("password"),
                textEditingController: _signupPasswordController,
              ),
              loading: _loading,
              description:
                  "Create a password with at least 7 letters or numbers. It should be something others can't guess",
              inputLabel: 'Password',
              onNextButtonPressed: () async {
                final password = _signupPasswordController.text;

                if (password.isEmpty) {
                  return;
                }

                setState(() {
                  _loading = true;
                });

                final authServiceResponse =
                    await Provider.of<UserProfileProvider>(context,
                            listen: false)
                        .signupWithEmailAndPassword(password);
                String? signupErrorMessage = authServiceResponse.errorMessage;

                if (signupErrorMessage != null) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      backgroundColor: Colors.red.shade300,
                      content: Text(signupErrorMessage)));
                } else {
                  Navigator.pushNamed(context, AppRoutes.home);
                }
                setState(() {
                  _loading = false;
                });
              })),
    );
  }
}
