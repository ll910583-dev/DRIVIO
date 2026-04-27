import 'package:flutter/material.dart';
import 'role_toggle_pills.dart';

class RoleToogle extends StatelessWidget {
  const RoleToogle({
    super.key,
    required this.isStudent,
    required this.onChanged,
  });

  final bool isStudent;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RoleTogglePills(
        role: isStudent ? SignupRole.student : SignupRole.instructor,
        onRoleChanged: (role) {
          onChanged(role == SignupRole.student);
        },
      ),
    );
  }
}
