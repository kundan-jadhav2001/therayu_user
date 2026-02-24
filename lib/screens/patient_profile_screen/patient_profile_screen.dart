import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/patient_profile/patient_profile_bloc.dart';
import 'package:therayu_user/blocs/patient_profile/patient_profile_state.dart';
import 'package:therayu_user/screens/patient_profile_screen/patient_profile_step1.dart';
import 'package:therayu_user/screens/patient_profile_screen/patient_profile_step2.dart';
import 'package:therayu_user/screens/patient_profile_screen/patient_profile_step3.dart';

class PatientProfileScreen extends StatelessWidget {
  const PatientProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PatientProfileBloc(),
      child: const _PatientProfileBody(),
    );
  }
}

class _PatientProfileBody extends StatelessWidget {
  const _PatientProfileBody();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PatientProfileBloc, PatientProfileState>(
      listener: (context, state) {
        if (state is PatientProfileError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
        
        if (state is PatientProfileSubmitted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Profile submitted successfully!'),
              backgroundColor: Colors.green,
            ),
          );
          // Navigate to next screen or pop
          Navigator.of(context).pop();
        }
      },
      builder: (context, state) {
        if (state is PatientProfileLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is PatientProfileLoaded) {
          switch (state.stepIndex) {
            case 0:
              return PatientProfileStep1Personal();
            case 1:
              return PatientProfileStep2Contact();
            case 2:
              return PatientProfileStep3Medical();
            default:
              return const Center(child: Text('Profile Complete'));
          }
        }

        return const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}

