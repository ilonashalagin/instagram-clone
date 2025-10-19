import 'package:flutter/material.dart';
import 'package:instagram_clone/screens/auth_screens/signup_screen/screen_steps/screen-step.dart';

class CreatePasswordScreen extends StatelessWidget {
  const CreatePasswordScreen ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body:SafeArea(child:
        ScreenStep(
          headerText: 'Create password',
          description: "Create a password with at least 7 letters or numbers."
              "I should be something others can't guess",
          inputLabel: 'password',
          onNextButtonPressed: () => print('Call API'),
        ))
    );
  }
}