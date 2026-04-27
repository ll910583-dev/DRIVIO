import 'package:drivio/core/utils/styles.dart';
import 'package:flutter/material.dart';

class InstructorHomeView extends StatelessWidget {
  const InstructorHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('Hello Instructor', style: Styles.textStyle24)),
    );
  }
}
