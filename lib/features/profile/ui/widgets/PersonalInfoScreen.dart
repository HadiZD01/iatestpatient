import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/helpers/extensions.dart';
import 'package:iatestpatient/core/l10n/app_localizations.dart';
import 'package:iatestpatient/core/theming/colors.dart';
import 'package:iatestpatient/core/theming/styles.dart';
import 'package:iatestpatient/core/widgets/app_text_button.dart';
import 'package:iatestpatient/features/profile/data/models/profile_data_response_body.dart';
import 'package:iatestpatient/features/profile/logic/profile_cubit.dart';
import 'package:iatestpatient/features/profile/logic/profile_state.dart';

class PersonalInfoScreen extends StatefulWidget {
  final ProfileResponse? profileResponse;

  const PersonalInfoScreen({super.key, this.profileResponse});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  bool isEditing = false;

  // تعريف القائمة المنسدلة لفصائل الدم
  final List<String> bloodTypes = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];

  late TextEditingController nameController;
  late TextEditingController ageController;
  late TextEditingController bloodTypeController;

  @override
  void initState() {
    super.initState();
    final data = widget.profileResponse?.data;
    nameController = TextEditingController(text: data?.fullName);
    ageController = TextEditingController(text: data?.age?.toString());
    bloodTypeController = TextEditingController(text: data?.bloodType);
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    bloodTypeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;
    final profileDataResponseBody = widget.profileResponse?.data;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => context.pop(),
        ),
        title: Text(
          local.personal_information,
          style: TextStyles.font18DarkBlueSemiBold,
        ),
        centerTitle: true,
      ),
      body: BlocListener<ProfileCubit, ProfileState>(
        listenWhen: (previous, current) =>
            current is ProfileUpdateLoading ||
            current is ProfileUpdateSuccess ||
            current is ProfileUpdateError,
        listener: (context, state) {
          state.maybeWhen(
            updateLoading: () {
              const CircularProgressIndicator(color: ColorsApp.mainblue);
            },
            updateSuccess: (updatedData) {
              setState(() => isEditing = false);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(local.profile_updated_success),
                  backgroundColor: Colors.green,
                ),
              );
            },
            updateError: (apiErrorModel) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(apiErrorModel.message ?? local.error_occurred),
                  backgroundColor: Colors.red,
                ),
              );
            },
            orElse: () {},
          );
        },
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              children: [
                SizedBox(height: 30.h),
                _buildProfileImageSection(profileDataResponseBody),
                SizedBox(height: 40.h),

                _buildInfoTile(
                  icon: Icons.person_outline,
                  label: local.full_name,
                  value: nameController.text,
                  controller: nameController,
                  isEditable: false,
                ),

                _buildInfoTile(
                  icon: Icons.email_outlined,
                  label: local.email,
                  value: '${profileDataResponseBody?.email}',
                  controller: TextEditingController(),
                  isEditable: false,
                ),

                _buildInfoTile(
                  icon: Icons.calendar_today_outlined,
                  label: local.age,
                  value: "${ageController.text} ${local.years_old}",
                  controller: ageController,
                  isEditable: true,
                  keyboardType: TextInputType.number,
                ),

                _buildInfoTile(
                  icon: Icons.bloodtype_outlined,
                  label: local.bloodType,
                  value: bloodTypeController.text,
                  controller: bloodTypeController,
                  isEditable: true,
                  isBloodType: true,
                ),

                SizedBox(height: 50.h),

                AppTextButton(
                  buttontext: isEditing ? "Save Changes" : local.edit_profile,
                  onpressed: () {
                    if (isEditing) {
                      FocusScope.of(context).unfocus();
                      context.read<ProfileCubit>().updateProfile(
                        age: int.tryParse(ageController.text),
                        bloodType: bloodTypeController.text,
                      );
                    } else {
                      setState(() => isEditing = true);
                    }
                  },
                ),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileImageSection(profileDataResponseBody) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: ColorsApp.mainblue, width: 2),
            ),
            child: CircleAvatar(
              radius: 60.r,
              backgroundColor: Colors.grey[200],
            ),
          ),
          Text(
            '${profileDataResponseBody?.fullName?.substring(0, 1).toUpperCase() ?? ""}',
            style: TextStyles.font28DarkBlueBold.copyWith(fontSize: 50.sp),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String label,
    required String value,
    required TextEditingController controller,
    required bool isEditable,
    bool isBloodType = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: ColorsApp.mainblue.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(icon, color: ColorsApp.mainblue, size: 22.sp),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyles.font12BlueRegular.copyWith(
                    color: Colors.grey[500],
                  ),
                ),
                SizedBox(height: 4.h),
                if (isEditing && isEditable)
                  isBloodType
                      ? DropdownButtonFormField<String>(
                          value: bloodTypes.contains(controller.text)
                              ? controller.text
                              : null,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                          ),
                          items: bloodTypes.map((String type) {
                            return DropdownMenuItem<String>(
                              value: type,
                              child: Text(
                                type,
                                style: TextStyles.font14DarkBlueMedium,
                              ),
                            );
                          }).toList(),
                          onChanged: (newValue) {
                            setState(() {
                              controller.text = newValue!;
                            });
                          },
                        )
                      : TextField(
                          controller: controller,
                          keyboardType: keyboardType,
                          style: TextStyles.font14DarkBlueMedium,
                          decoration: const InputDecoration(
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: ColorsApp.mainblue),
                            ),
                          ),
                        )
                else
                  Text(value, style: TextStyles.font14DarkBlueMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
