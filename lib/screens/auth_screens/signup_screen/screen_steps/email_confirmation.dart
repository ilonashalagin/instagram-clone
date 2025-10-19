import 'package:flutter/material.dart';
import 'package:instagram_clone/screens/auth_screens/signup_screen/screen_steps/screen-step.dart';

class EmailConfirmationScreen extends StatelessWidget {
  const EmailConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:SafeArea(child:
      ScreenStep(
          headerText:'Enter confirmation code',
          description:'To confirm your code , enter 6 digits we sent to email@instagram.com',
          inputLabel:'Confirmation code',
          emailConfirmationStep: true,
        onNextButtonPressed: () => Navigator.pushNamed(context, '/create-password'),))
    );
  }
}
