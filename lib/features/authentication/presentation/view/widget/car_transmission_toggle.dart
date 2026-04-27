import 'package:drivio/constants.dart';
import 'package:drivio/core/utils/styles.dart';
import 'package:drivio/features/authentication/presentation/manager/transmission_type.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarTransmissionToggle extends StatelessWidget {
  const CarTransmissionToggle({
    super.key,
    required this.selectedType,
    required this.onChanged,
  });

  final TransmissionType selectedType;
  final ValueChanged<TransmissionType> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240.w,
      height: 38.h,
      decoration: BoxDecoration(
        color: const Color(0xFFD0D0D0),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: buildOption(label: 'Manual', type: TransmissionType.manual),
          ),
          Expanded(
            child: buildOption(
              label: 'Automatic',
              type: TransmissionType.automatic,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildOption({required String label, required TransmissionType type}) {
    final isSelected = selectedType == type;

    return InkWell(
      onTap: () => onChanged(type),
      borderRadius: BorderRadius.circular(8.r),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Text(
          label,
          style: Styles.textStyle14.copyWith(
            color: isSelected ? Colors.white : const Color(0xFF3B3B3B),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
