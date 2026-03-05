import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/patient_profile/patient_profile_bloc.dart';
import 'package:therayu_user/blocs/patient_profile/patient_profile_event.dart';
import 'package:therayu_user/blocs/patient_profile/patient_profile_state.dart';
import 'package:therayu_user/components/assesssment_navigations.dart';
import 'package:therayu_user/components/form_components.dart';
import 'package:therayu_user/components/step_indicator.dart';
import 'package:therayu_user/models/create_user_profile.dart';
import 'package:therayu_user/utils/colors.dart';

class PatientProfileStep2Contact extends StatefulWidget {
  const PatientProfileStep2Contact({super.key});

  @override
  State<PatientProfileStep2Contact> createState() =>
      _PatientProfileStep2ContactState();
}

class _PatientProfileStep2ContactState
    extends State<PatientProfileStep2Contact> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _addressLine1Controller;
  late TextEditingController _addressLine2Controller;
  late int? _cityId;

  @override
  void initState() {
    super.initState();
    final state = context.read<PatientProfileBloc>().state;

    if (state is PatientProfileLoaded) {
      final data = state.data;
      _addressLine1Controller = TextEditingController(
        text: data.addressLine1 ?? '',
      );
      _addressLine2Controller = TextEditingController(
        text: data.addressLine2 ?? '',
      );
      _cityId = data.cityId;
    } else {
      _addressLine1Controller = TextEditingController();
      _addressLine2Controller = TextEditingController();
    }
  }

  @override
  void dispose() {
    _addressLine1Controller.dispose();
    _addressLine2Controller.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_formKey.currentState?.validate() ?? false) {
      final bloc = context.read<PatientProfileBloc>();
      bloc.add(
        UpdateContactInfo(
          UserProfileData(
            addressLine1: _addressLine1Controller.text,
            addressLine2: _addressLine2Controller.text,
            cityId: _cityId,
          ),
        ),
      );
      // bloc.add(GoToStep(2));
      bloc.add(SubmitProfile(context: context));
    }
  }

  void _onBack() {
    context.read<PatientProfileBloc>().add(GoToStep(0));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(primaryColor)),
          onPressed: _onBack,
        ),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            StepIndicator(
              currentStep: 2,
              totalSteps: 2,
              onStepTapped: (stepIndex) {
                context.read<PatientProfileBloc>().add(GoToStep(stepIndex));
              },
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Contact Information',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        letterSpacing: -0.32,
                        color: Color(primaryColor),
                      ),
                    ),
                    const SizedBox(height: 32),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 9.59,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x170A3547),
                            blurRadius: 18,
                            offset: Offset(3, 4),
                          ),
                          BoxShadow(
                            color: Color(0x170A3547),
                            blurRadius: 18,
                            offset: Offset(-3, 0),
                          ),
                        ],
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LabeledTextField(
                            label: "Address Line 1",
                            controller: _addressLine1Controller,
                          ),
                          LabeledTextField(
                            label: "Address Line 2",
                            controller: _addressLine2Controller,
                          ),
                          DropdownButtonFormField(
                            initialValue: _cityId,
                            items: [
                              DropdownMenuItem(
                                value: 104553,
                                child: Text("Mumbai Central"),
                              ),
                              DropdownMenuItem(
                                value: 101876,
                                child: Text("Pune"),
                              ),
                              DropdownMenuItem(
                                value: 101895,
                                child: Text("Shivajinagar  (Pune)"),
                              ),
                              DropdownMenuItem(
                                value: 92525,
                                child: Text("Chiplun"),
                              ),
                            ],
                            onChanged: (value) => _cityId = value,
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            AssessmentNavigation(
              onBackPressed: _onBack,
              onNextPressed: _onNext,
            ),
          ],
        ),
      ),
    );
  }
}
