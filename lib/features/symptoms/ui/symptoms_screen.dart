import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/helpers/extensions.dart';
import 'package:iatestpatient/core/l10n/app_localizations.dart';
import 'package:iatestpatient/core/theming/colors.dart';
import 'package:iatestpatient/core/theming/styles.dart';
import 'package:iatestpatient/core/widgets/app_text_button.dart';
import 'package:iatestpatient/features/symptoms/logic/symptoms_cubit.dart';
import 'package:iatestpatient/features/symptoms/ui/widgets/symptoms_bloc_builder.dart';

class SymptomsScreen extends StatefulWidget {
  const SymptomsScreen({super.key});

  @override
  State<SymptomsScreen> createState() => _SymptomsScreenState();
}

class _SymptomsScreenState extends State<SymptomsScreen> {
  bool isTyping = false;

  @override
  void initState() {
    super.initState();
    context.read<SymptomsCubit>().dataController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    final text = context.read<SymptomsCubit>().dataController.text;
    if (mounted) {
      setState(() => isTyping = text.isNotEmpty);
    }
  }

  @override
  void dispose() {
    context.read<SymptomsCubit>().dataController.removeListener(_onTextChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    return Scaffold(
      body: Stack(
        children: [
          _buildBackgroundGradient(),
          
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20.h),
                  _buildHeader(context, local),
                  SizedBox(height: 30.h),
                  
                  Expanded(
                    child: _buildInputCard(context, local),
                  ),

                  SizedBox(height: 20.h),
                  _buildQuickTips(local),
                  SizedBox(height: 20.h),

                  AppTextButton(
                    buttontext: local.start_smart_analysis,
                    onpressed: isTyping 
                        ? () => context.read<SymptomsCubit>().emitSymptomsState()
                        : null,
                  ),
                  
                  SizedBox(height: 10.h),
                  
                  const SymptomsBlocBuilder(),
                  
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackgroundGradient() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            ColorsApp.mainblue.withOpacity(0.06),
            Colors.white,
            ColorsApp.mainblue.withOpacity(0.03),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppLocalizations local) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _circularIconButton(Icons.close, () => context.pop()),
        Text(local.smart_diagnosis, style: TextStyles.font18DarkBlueSemiBold),
        SizedBox(width: 40.w),
      ],
    );
  }

  Widget _circularIconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Icon(icon, size: 20.sp, color: Colors.black),
      ),
    );
  }

  Widget _buildInputCard(BuildContext context, AppLocalizations local) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: isTyping 
                ? ColorsApp.mainblue.withOpacity(0.12) 
                : Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 10),
          )
        ],
        border: Border.all(
          color: isTyping ? ColorsApp.mainblue : Colors.grey[100]!,
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.edit_note, color: ColorsApp.mainblue, size: 26.sp),
              SizedBox(width: 10.w),
              Text(local.your_private_space, style: TextStyles.font16DarkBlueBold),
            ],
          ),
          const Divider(height: 30, thickness: 0.8),
          Expanded(
            child: TextField(
              controller: context.read<SymptomsCubit>().dataController,
              maxLines: null,
              style: TextStyles.font16DarkBlueMedium.copyWith(height: 1.6),
              decoration: InputDecoration(
                hintText: local.describe_symptoms_hint,
                hintStyle: TextStyles.font14GrayRegular,
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickTips(AppLocalizations local) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: ColorsApp.mainblue.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: ColorsApp.mainblue.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Icon(Icons.tips_and_updates_outlined, color: Colors.orange[600], size: 22.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              local.quick_tip_desc,
              style: TextStyles.font12BlueRegular.copyWith(height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}