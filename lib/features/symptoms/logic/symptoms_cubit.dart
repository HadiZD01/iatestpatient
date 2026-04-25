import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iatestpatient/core/networking/api_result.dart';
import 'package:iatestpatient/features/symptoms/data/models/diagonise_reqeust_body.dart';
import 'package:iatestpatient/features/symptoms/data/repo/symptoms_repo.dart';
import 'package:iatestpatient/features/symptoms/logic/symptoms_state.dart';

class SymptomsCubit extends Cubit<SymptomsState> {
  final SymptomsRepo _symptomsRepo;

  SymptomsCubit(this._symptomsRepo) : super(SymptomsState.initial());

  final formKey = GlobalKey<FormState>();
  TextEditingController dataController = TextEditingController();

  void emitSymptomsState() async {
    emit(SymptomsState.loading());
    final result = await _symptomsRepo.analyzeSymptoms(
      DiagnosisRequestBody(
        symptoms: dataController.text,
      ),
    );
    result.when(
      success: (diagnosisResponseBody) {
        emit(SymptomsState.success(diagnosisResponseBody));
      },
      failure: (apiErrorModel) {
        emit(SymptomsState.failure(apiErrorModel));
      },
    );
  }
}
        