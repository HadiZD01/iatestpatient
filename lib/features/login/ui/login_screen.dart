import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/helpers/extensions.dart';
import 'package:iatestpatient/core/l10n/app_localizations.dart';
import 'package:iatestpatient/core/routing/routes.dart';
import 'package:iatestpatient/core/theming/styles.dart';
import 'package:iatestpatient/core/widgets/app_text_button.dart';
import 'package:iatestpatient/core/widgets/app_text_form_filed.dart';
import 'package:iatestpatient/features/login/logic/login_cubit.dart';
import 'package:iatestpatient/features/login/ui/widgets/login_bloc_listner.dart';
import 'package:iatestpatient/features/login/ui/widgets/login_widgets.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 50.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const LoginHeader(),
                SizedBox(height: 40.h),
                AppTextFormFiled(
                  controller: context.read<LoginCubit>().emailController,
                  validator: (val) {},
                  hintText: local.email_hint,
                  suffixIcon: const Icon(Icons.email_outlined),
                ),
                SizedBox(height: 20.h),
                AppTextFormFiled(
                  controller: context.read<LoginCubit>().passwordController,
                  validator: (val) {},
                  hintText: local.password_hint,
                  obscureText: true,
                  suffixIcon: const Icon(Icons.visibility_off_outlined),
                ),
                SizedBox(height: 15.h),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    local.forgot_password,
                    style: TextStyles.font13GrayRegular,
                  ),
                ),
                SizedBox(height: 35.h),
                AppTextButton(
                  onpressed: () {
                    context.read<LoginCubit>().emitLoginState();
                  },
                  buttontext: local.login_button,
                  textstyle: TextStyles.font16WhiteSemiBold,
                ),
                SizedBox(height: 30.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      local.dont_have_account,
                      style: TextStyles.font13GrayRegular,
                    ),
                    TextButton(
                      onPressed: () {
                        context.pushNamed(Routes.signupscreen);
                      },
                      child: Text(
                        local.sign_up,
                        style: TextStyles.font14BlueSemiBold,
                      ),
                    ),
                  ],
                ),
                LoginBlocListener(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
