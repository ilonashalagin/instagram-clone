import 'package:flutter/material.dart';
import 'package:instagram_clone/auth/auth.components/auth_screen_padding.dart';
import 'package:instagram_clone/app.components/text_input_field.dart';
import 'package:instagram_clone/auth/auth.constants.dart';

class SignupScreenWrapper extends StatelessWidget {
  final String headerText;
  final String description;
  final String inputLabel;
  final TextInputField textInputField;
  final bool? emailConfirmationStep;
  final bool loading;
  final String? errorMessage;
  final void Function() onNextButtonPressed;
  final void Function()? onResendConfirmationCodeButtonPressed;

  const SignupScreenWrapper(
      {super.key,
      required this.headerText,
      required this.description,
      required this.inputLabel,
      this.loading = false,
      this.errorMessage,
      this.emailConfirmationStep = false,
      required this.onNextButtonPressed,
      this.onResendConfirmationCodeButtonPressed,
      required this.textInputField});

  @override
  Widget build(BuildContext context) {
    return AuthScreenPadding(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 24.0,
              ),
              Text(
                headerText,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: AuthConstants.authFormValue,
              ),
              Text(
                description,
                style: TextStyle(fontSize: 12.0),
              ),
              SizedBox(
                height: AuthConstants.authFormValue,
              ),
              textInputField,
              if (errorMessage != null)
                Text(errorMessage!, style: const TextStyle(color: Colors.red)),
              SizedBox(height: AuthConstants.authFormValue),
              loading
                  ? const Center(
                      child: CircularProgressIndicator(
                      strokeWidth: 4.0,
                    ))
                  : SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: onNextButtonPressed,
                        child: Text("Next"),
                      ),
                    ),
              SizedBox(
                height: AuthConstants.authFormValue,
              ),
              if (emailConfirmationStep == true)
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: onResendConfirmationCodeButtonPressed,
                    child: Text("I didn't get the code"),
                  ),
                ),
              SizedBox(
                height: AuthConstants.authFormValue,
              ),
            ],
          ),
          Column(
            children: [
              TextButton(
                  onPressed: () => Navigator.popAndPushNamed(context, '/login'),
                  child: Text("Already have an account? Login")),
            ],
          )
        ],
      ),
    );
  }
}
