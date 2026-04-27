import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'role_pill.dart';

enum SignupRole { student, instructor }

class RoleTogglePills extends StatelessWidget {
  const RoleTogglePills({
    super.key,
    required this.role,
    required this.onRoleChanged,
  });

  final SignupRole role;
  final ValueChanged<SignupRole> onRoleChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 34.h,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 35.w,
            top: 0,
            width: 154.w,
            height: 34.h,
            child: RolePill(
              active: role == SignupRole.student,
              text: 'Student',
              onTap: () {
                onRoleChanged(SignupRole.student);
              },
            ),
          ),
          Positioned(
            left: 160.w,
            top: 0,
            width: 154.w,
            height: 34.h,
            child: RolePill(
              active: role == SignupRole.instructor,
              text: 'Instructor',
              onTap: () {
                onRoleChanged(SignupRole.instructor);
              },
            ),
          ),
        ],
      ),
    );
  }
}
