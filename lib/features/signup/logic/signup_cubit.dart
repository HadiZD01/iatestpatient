import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iatestpatient/core/helpers/constants.dart';
import 'package:iatestpatient/core/helpers/shared_pref_helper.dart';
import 'package:iatestpatient/core/networking/api_error_handler.dart';
import 'package:iatestpatient/core/networking/api_result.dart';
import 'package:iatestpatient/core/networking/dio_factory.dart';
import 'package:iatestpatient/features/signup/data/model/signup_reqeust_body.dart';
import 'package:iatestpatient/features/signup/data/repo/signup_repo.dart';
import 'package:iatestpatient/features/signup/logic/signup_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final SignUpRepo _signUpRepo;
  SignUpCubit(this._signUpRepo) : super(const SignUpState.initial());

  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final formkey = GlobalKey<FormState>();

  void emitSignUpState() async {
    emit(SignUpState.signUploading());
    try {
      final response = await _signUpRepo.signUp(
        SignupReqeustBody(
          email: emailController.text,
          password: passwordController.text,
          fullName: fullNameController.text,
        ),
      );

      response.when(
        success: (signUpResponse) {
          saveUserToken(signUpResponse.data?.accessToken);
          emit(SignUpState.signUpSuccess(signUpResponse));
        },
        failure: (apiErrorModel) {
          emit(SignUpState.signUpFailure(apiErrorModel));
        },
      );
    } catch (e) {
      emit(SignUpState.signUpFailure(ApiErrorHandler.handle("error")));
    }
  }
}

Future<void> saveUserToken(token) async {
  await SharedPrefHelper.setSecuredString(SharedPrefKeys.userToken, token);
  DioFactory.setTokenAfterLogin(token);
}
