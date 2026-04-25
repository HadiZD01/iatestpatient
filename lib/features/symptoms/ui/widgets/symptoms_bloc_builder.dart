import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iatestpatient/core/helpers/extensions.dart';
import 'package:iatestpatient/core/theming/styles.dart';
import 'package:iatestpatient/features/loading/ui/loading_screen.dart';
import 'package:iatestpatient/features/result/ui/results_screen.dart';
import 'package:iatestpatient/features/symptoms/logic/symptoms_cubit.dart';
import 'package:iatestpatient/features/symptoms/logic/symptoms_state.dart';

class SymptomsBlocBuilder extends StatelessWidget {
  const SymptomsBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SymptomsCubit, SymptomsState>(
      listenWhen: (previous, current) =>
          current is Loading || current is Success || current is Error,
      listener: (context, state) {
        state.whenOrNull(
          loading: () {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) =>
                  const LoadingScreen(),
            );
          },
          success: (diagnosisResponseBody) {
            context.pop();
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DiagnosisResultScreen(
                  data: diagnosisResponseBody
                      .data,
                ),
              ),
            );
          },
          failure: (apiErrorModel) {
            context.pop();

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
                    child: Text('حسناً', style: TextStyles.font16DarkBlueBold),
                  ),
                ],
              ),
            );
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
