import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:iatestpatient/core/networking/api_service.dart';
import 'package:iatestpatient/core/networking/dio_factory.dart';
import 'package:iatestpatient/features/login/data/repos/login_repo.dart';
import 'package:iatestpatient/features/login/logic/login_cubit.dart';
import 'package:iatestpatient/features/profile/data/repos/profile_data_repo.dart';
import 'package:iatestpatient/features/profile/logic/profile_cubit.dart';
import 'package:iatestpatient/features/signup/data/repo/signup_repo.dart';
import 'package:iatestpatient/features/signup/logic/signup_cubit.dart';
import 'package:iatestpatient/features/symptoms/data/repo/symptoms_repo.dart';
import 'package:iatestpatient/features/symptoms/logic/symptoms_cubit.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupDependencyInjection() async {
  // Register your dependencies here

  //for dio and api service
  Dio dio = DioFactory.getDio();
  getIt.registerSingleton<ApiService>(ApiService(dio));
  //for login
  getIt.registerSingleton<LoginRepo>(LoginRepo(getIt()));
  getIt.registerFactory<LoginCubit>(() => LoginCubit(getIt()));

  //for login

  //for signup
  getIt.registerSingleton<SignUpRepo>(SignUpRepo(getIt()));
  getIt.registerFactory<SignUpCubit>(() => SignUpCubit(getIt()));

  //for Symptoms
  getIt.registerSingleton<SymptomsRepo>(SymptomsRepo(getIt()));
  getIt.registerFactory<SymptomsCubit>(() => SymptomsCubit(getIt()));

  //for Profile
  getIt.registerSingleton<ProfileDataRepo>(ProfileDataRepo(getIt()));
  getIt.registerFactory<ProfileCubit>(() => ProfileCubit(getIt()));
}
