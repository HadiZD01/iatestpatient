import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iatestpatient/core/helpers/constants.dart';
import 'package:iatestpatient/core/helpers/shared_pref_helper.dart';
import 'package:iatestpatient/core/networking/api_result.dart';
import 'package:iatestpatient/core/networking/dio_factory.dart';
import 'package:iatestpatient/features/login/data/models/login_reqeust_body.dart';
import 'package:iatestpatient/features/login/data/repos/login_repo.dart';
import 'package:iatestpatient/features/login/logic/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo _loginRepo;

  LoginCubit(this._loginRepo) : super(LoginState.initial());

  final formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void emitLoginState() async {
    emit(LoginState.loading());
    final result = await _loginRepo.login(
      LoginReqeustBody(
        email: emailController.text,
        password: passwordController.text,
      ),
    );
    result.when(
      success: (loginResponseBody) async {
        await saveUserToken(loginResponseBody.data?.accessToken);

        emit(LoginState.success(loginResponseBody));
      },
      failure: (apiErrorModel) {
        if (!isClosed) {
          emit(LoginState.failure(apiErrorModel));
        }
      },
    );
  }

  Future<void> saveUserToken(token) async {
    await SharedPrefHelper.setSecuredString(SharedPrefKeys.userToken, token);
    DioFactory.setTokenAfterLogin(token);
  }
}
