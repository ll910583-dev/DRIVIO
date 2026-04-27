import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drivio/features/authentication/data/data_source/social_auth_remote_data_source.dart';
import 'package:drivio/features/authentication/data/model/social_auth_user.dart';
import 'package:drivio/features/authentication/presentation/manager/complete_signup_cubit.dart';
import 'package:drivio/features/authentication/presentation/view/widget/complete_signup_form.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

class CompleteSignupViewBody extends StatelessWidget {
  const CompleteSignupViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final argument = Get.arguments;
    final user = argument is SocialAuthUser
        ? argument
        : const SocialAuthUser(uid: '', email: '', displayName: '');

    return BlocProvider(
      create: (context) => CompleteSignupCubit(
        remoteDataSource: SocialAuthRemoteDataSource(
          firebaseAuth: FirebaseAuth.instance,
          firestore: FirebaseFirestore.instance,
        ),
        user: user,
      ),
      child: CompleteSignupForm(user: user),
    );
  }
}
