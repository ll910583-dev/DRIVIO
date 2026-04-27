import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drivio/features/authentication/data/data_source/email_verification_remote_data_source.dart';
import 'package:drivio/features/authentication/presentation/manager/email_verification_cubit.dart';
import 'package:drivio/features/authentication/presentation/view/widget/verify_email_content.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VerifyEmailViewBody extends StatelessWidget {
  const VerifyEmailViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EmailVerificationCubit(
        remoteDataSource: EmailVerificationRemoteDataSource(
          firebaseAuth: FirebaseAuth.instance,
          firestore: FirebaseFirestore.instance,
        ),
      )..startCooldown(),
      child: const VerifyEmailContent(),
    );
  }
}
