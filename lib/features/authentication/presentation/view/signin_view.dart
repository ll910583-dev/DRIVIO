import 'package:drivio/core/utils/app_background.dart';
import 'package:flutter/material.dart';

import 'widget/signin_view_body.dart';

class SigninView extends StatelessWidget {
  const SigninView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: AppBackground(child: SigninViewBody()));
  }
}
