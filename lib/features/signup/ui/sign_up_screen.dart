import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/helpers/extensions.dart';
import 'package:iatestpatient/core/l10n/app_localizations.dart';
import 'package:iatestpatient/core/routing/routes.dart';
import 'package:iatestpatient/core/widgets/app_text_button.dart';
import 'package:iatestpatient/core/widgets/app_text_form_filed.dart';
import 'package:iatestpatient/features/signup/logic/signup_cubit.dart';
import 'package:iatestpatient/features/signup/ui/widgets/sign_up_bloc_listner.dart';
import 'package:iatestpatient/features/signup/ui/widgets/sign_up_widgets.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;
    final signupCubit = context.read<SignUpCubit>();

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 30.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SignUpHeader(),
                SizedBox(height: 30.h),
                Form(
                  key: signupCubit
                      .formkey, 
                  child: Column(
                    children: [
                      AppTextFormFiled(
                        controller: signupCubit.fullNameController,
                        hintText: local.full_name,
                        suffixIcon: const Icon(Icons.person_outline),
                        validator: (val) {
                          if (val == null || val.isEmpty) {
                            return 'Please enter your full name';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),
                      AppTextFormFiled(
                        controller: signupCubit.emailController,
                        hintText: local.email_hint,
                        suffixIcon: const Icon(Icons.email_outlined),
                        validator: (val) {
                          if (val == null ||
                              val.isEmpty ||
                              !val.contains('@')) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),
                      AppTextFormFiled(
                        controller: signupCubit.passwordController,
                        hintText: local.password_hint,
                        obscureText: true,
                        suffixIcon: const Icon(Icons.lock_outline),
                        validator: (val) {
                          if (val == null || val.length < 8) {
                            return 'Password must be at least 8 characters';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 30.h),
                      const CreativeTermsText(),
                      SizedBox(height: 40.h),
                      AppTextButton(
                        buttontext: local.create_account,
                        onpressed: () {
                          validateAndSubmit(context);
                        },
                      ),
                      SizedBox(height: 24.h),
                    ],
                  ),
                ),
                const SignupBlocListener(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void validateAndSubmit(BuildContext context) {
    if (context.read<SignUpCubit>().formkey.currentState!.validate()) {
      context.read<SignUpCubit>().emitSignUpState();
    }
  }
}
