import 'package:flutter/material.dart';
import 'package:iatestpatient/features/profile/ui/widgets/profile_data_bloc_builder.dart';

class Personalinfobuild extends StatelessWidget {
  const Personalinfobuild({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: ProfileDataBlocBuilder());
  }
}
