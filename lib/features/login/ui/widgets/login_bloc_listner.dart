import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iatestpatient/core/helpers/extensions.dart';
import 'package:iatestpatient/core/routing/routes.dart';
import 'package:iatestpatient/core/theming/colors.dart';
import 'package:iatestpatient/core/theming/styles.dart';
import 'package:iatestpatient/features/login/logic/login_cubit.dart';
import 'package:iatestpatient/features/login/logic/login_state.dart';

class LoginBlocListener extends StatelessWidget {
  const LoginBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listenWhen: (previous, current) =>
          current is Loading || current is Success || current is Error,
      listener: (context, state) {
        state.whenOrNull(
          loading: () {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) => const Center(
                child: CircularProgressIndicator(color: ColorsApp.mainblue),
              ),
            );
          },
          success: (loginResponse) {
            context.pop();
            context.pushNamed(Routes.homescreen);
          },
          failure: (apiErrorModel) {
            context.pop();
            _setupErrorState(context, apiErrorModel);
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }

  void _setupErrorState(BuildContext context, apiErrorModel) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.error, color: Colors.red, size: 32),
        content: Text(
          apiErrorModel.getAllErrorsMessages(),
          style: TextStyles.font15DarkBlueMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text('Got it', style: TextStyles.font16DarkBlueBold),
          ),
        ],
      ),
    );
  }
}
