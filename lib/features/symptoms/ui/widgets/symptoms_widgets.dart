import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/theming/colors.dart';
import 'package:iatestpatient/core/theming/styles.dart';

class SymptomCategoryItem extends StatelessWidget {
  final String categoryName;
  final bool isSelected;
  final VoidCallback onTap;

  const SymptomCategoryItem({
    super.key,
    required this.categoryName,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? ColorsApp.mainblue : Colors.grey[100],
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Text(
          categoryName,
          style: isSelected
              ? TextStyles.font14BlueSemiBold.copyWith(
                  color: Colors.white,
                ) 
              : TextStyles.font14GrayMedium,
        ),
      ),
    );
  }
}

class SymptomCheckboxTile extends StatelessWidget {
  final String symptomName;
  final bool isSelected;
  final ValueChanged<bool?> onChanged;

  const SymptomCheckboxTile({
    super.key,
    required this.symptomName,
    required this.isSelected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      title: Text(
        symptomName, 
        style: TextStyles.font14BlueSemiBold.copyWith(color: Colors.black87),
      ),
      value: isSelected,
      onChanged: onChanged,
      activeColor: ColorsApp.mainblue,
      controlAffinity:
          ListTileControlAffinity.trailing, 
    );
  }
}
