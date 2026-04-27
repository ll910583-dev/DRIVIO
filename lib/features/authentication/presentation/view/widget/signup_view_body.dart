import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drivio/features/authentication/data/data_source/instructor_signup_remote_data_source.dart';
import 'package:drivio/features/authentication/data/data_source/student_signup_remote_data_source.dart';
import 'package:drivio/features/authentication/presentation/manager/instructor_signup_cubit.dart';
import 'package:drivio/features/authentication/presentation/manager/student_signup_cubit.dart';
import 'package:drivio/features/authentication/presentation/view/widget/signup_form.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupViewBody extends StatelessWidget {
  const SignupViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => StudentSignupCubit(
            remoteDataSource: StudentSignupRemoteDataSource(
              firebaseAuth: FirebaseAuth.instance,
              firestore: FirebaseFirestore.instance,
            ),
          ),
        ),
        BlocProvider(
          create: (context) => InstructorSignupCubit(
            remoteDataSource: InstructorSignupRemoteDataSource(
              firebaseAuth: FirebaseAuth.instance,
              firestore: FirebaseFirestore.instance,
            ),
          ),
        ),
      ],
      child: const SignupForm(),
    );
  }
}
