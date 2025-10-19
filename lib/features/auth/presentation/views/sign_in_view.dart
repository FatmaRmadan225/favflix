import 'package:flutter/material.dart';
import 'package:learn_football/features/auth/presentation/views/widgets/sign_in_body.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SignInBody(),
    ) ;
  }
}