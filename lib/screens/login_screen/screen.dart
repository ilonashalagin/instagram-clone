import 'package:flutter/material.dart';
import "package:flutter_svg/flutter_svg.dart";
import 'package:instagram_clone/components/text_input_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  final gapValue = 12.0;

  @override
  Widget build(BuildContext context){
    return Scaffold(
        body:SafeArea(
            child:Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children:[
                  Flexible(
                      child: Center(child: SvgPicture.asset('assets/app-logos/instagram-clone-logo.svg'))),
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 17.0,vertical: 20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children:[
                        Column(
                          children:[
                            TextInputField(
                                label:'Ilona'
                              ),
                            SizedBox(height:gapValue),
                            TextInputField(
                                label: 'apple',
                              ),
                            SizedBox(height:gapValue),
                              SizedBox(
                              width: double.infinity,
                              child: FilledButton(
                                  onPressed:() => print('Login'),
                                  child:Text('Log in'),),
                            ),
                            TextButton(onPressed:() => print('Forgot password'), child:Text('Forgot password'))
                          ]
                        ),
                        Column(
                          children:[
                            OutlinedButton(
                                onPressed: () => print('Click'),
                                child:Text('Create new account'),),
                            TextButton(
                                onPressed:() => print('clicked'),
                                child: Text('canshecode.com',
                            style: Theme.of(context).brightness ==
                                  Brightness.dark ?
                                  TextStyle(color:Colors.white54) :
                                  TextStyle(color:Colors.black54),))
                          ]
                        )
                      ]
                    ),
                  ),
                )

              ]
            )
        )
    );
  }
}