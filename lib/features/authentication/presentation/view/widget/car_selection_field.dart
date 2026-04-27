import 'package:drivio/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CarSelectionField extends StatelessWidget {
  const CarSelectionField({
    super.key,
    required this.label,
    required this.hintText,
    required this.value,
    required this.items,
    required this.onChanged,
    this.enabled = true,
  });

  final String label;
  final String hintText;
  final String? value;
  final List<String> items;
  final ValueChanged<String> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      validator: (_) {
        if (value == null || value!.trim().isEmpty) {
          return '$label is required';
        }
        return null;
      },
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: Styles.textStyle18),
            SizedBox(height: 8.h),
            InkWell(
              onTap: enabled ? () => showSelectionSheet(context, field) : null,
              borderRadius: BorderRadius.circular(8.r),
              child: Container(
                height: 54.h,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: field.hasError
                        ? Colors.red
                        : const Color(0xFF4A4A4A),
                  ),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        value ?? hintText,
                        style: Styles.textStyle18.copyWith(
                          color: value == null
                              ? const Color(0xFF8A8A8A)
                              : const Color(0xFF1D1C1C),
                        ),
                      ),
                    ),
                    Icon(
                      Icons.keyboard_arrow_down,
                      color: enabled
                          ? const Color(0xFF1D1C1C)
                          : const Color(0xFF8A8A8A),
                    ),
                  ],
                ),
              ),
            ),
            if (field.hasError)
              Padding(
                padding: EdgeInsets.only(left: 12.w, top: 6.h),
                child: Text(
                  field.errorText ?? '',
                  style: Styles.textStyle12.copyWith(color: Colors.red),
                ),
              ),
          ],
        );
      },
    );
  }

  void showSelectionSheet(BuildContext context, FormFieldState<String> field) {
    final searchController = TextEditingController();
    var filteredItems = List<String>.from(items);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 16.w,
                right: 16.w,
                top: 16.h,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16.h,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      hintText: 'Search $label',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    onChanged: (searchText) {
                      setModalState(() {
                        filteredItems = items
                            .where(
                              (item) => item.toLowerCase().contains(
                                searchText.toLowerCase(),
                              ),
                            )
                            .toList();
                      });
                    },
                  ),
                  SizedBox(height: 12.h),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: 320.h),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: filteredItems.length,
                      itemBuilder: (context, index) {
                        final item = filteredItems[index];
                        return ListTile(
                          title: Text(item, style: Styles.textStyle16),
                          onTap: () {
                            onChanged(item);
                            field.didChange(item);
                            Get.back();
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    ).whenComplete(searchController.dispose);
  }
}
