import 'package:drivio/core/utils/app_router.dart';
import 'package:drivio/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'constants.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const Drivio());
}

class Drivio extends StatelessWidget {
  const Drivio({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      splitScreenMode: true,
      minTextAdapt: true,
      designSize: const Size(375, 812),
      child: GetMaterialApp(
        initialRoute: '/',
        getPages: AppRoutes.routes,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(useMaterial3: true, fontFamily: kRoboto),
      ),
    );
  }
}
