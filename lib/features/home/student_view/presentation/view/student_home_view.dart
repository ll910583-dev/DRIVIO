import 'package:drivio/core/utils/styles.dart';
import 'package:flutter/material.dart';

class StudentHomeView extends StatelessWidget {
  const StudentHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('Hello Learner', style: Styles.textStyle24)),
    );
  }
}
