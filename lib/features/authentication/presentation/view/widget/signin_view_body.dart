import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drivio/features/authentication/data/data_source/sign_in_remote_data_source.dart';
import 'package:drivio/features/authentication/data/data_source/social_auth_remote_data_source.dart';
import 'package:drivio/features/authentication/presentation/manager/auth_cubit.dart';
import 'package:drivio/features/authentication/presentation/manager/sign_in_cubit.dart';
import 'package:drivio/features/authentication/presentation/view/widget/signin_form.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SigninViewBody extends StatelessWidget {
  const SigninViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => SignInCubit(
            remoteDataSource: SignInRemoteDataSource(
              firebaseAuth: FirebaseAuth.instance,
              firestore: FirebaseFirestore.instance,
            ),
            firebaseAuth: FirebaseAuth.instance,
          ),
        ),
        BlocProvider(
          create: (context) => AuthCubit(
            remoteDataSource: SocialAuthRemoteDataSource(
              firebaseAuth: FirebaseAuth.instance,
              firestore: FirebaseFirestore.instance,
            ),
            firebaseAuth: FirebaseAuth.instance,
          ),
        ),
      ],
      child: const SigninForm(),
    );
  }
}
