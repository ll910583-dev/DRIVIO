import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drivio/features/splash-boarding/data/data_source/app_start_remote_data_source.dart';
import 'package:drivio/features/splash-boarding/data/data_source/onboarding_local_data_source.dart';
import 'package:drivio/features/splash-boarding/presentation/manager/app_start_cubit.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'splash_logo_animation.dart';

class SplashViewBody extends StatelessWidget {
  const SplashViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AppStartCubit(
        onboardingLocalDataSource: const OnboardingLocalDataSource(),
        remoteDataSource: AppStartRemoteDataSource(
          firestore: FirebaseFirestore.instance,
        ),
        firebaseAuth: FirebaseAuth.instance,
      ),
      child: const SplashLogoAnimation(),
    );
  }
}
