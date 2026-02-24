import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/patient_profile/patient_profile_bloc.dart';
import 'package:therayu_user/blocs/patient_profile/patient_profile_event.dart';
import 'package:therayu_user/blocs/patient_profile/patient_profile_state.dart';
import 'package:therayu_user/components/assesssment_navigations.dart';
import 'package:therayu_user/components/form_components.dart';
import 'package:therayu_user/components/step_indicator.dart';
import 'package:therayu_user/models/patient_profile_data.dart';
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

  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _addressController;
  late TextEditingController _emergencyNameController;
  late TextEditingController _emergencyContactController;

  @override
  void initState() {
    super.initState();
    final state = context.read<PatientProfileBloc>().state;

    if (state is PatientProfileLoaded) {
      final data = state.data;
      _phoneController = TextEditingController(text: data.phoneNumber ?? '');
      _emailController = TextEditingController(text: data.emailId ?? '');
      _addressController = TextEditingController(text: data.address ?? '');
      _emergencyNameController = TextEditingController(
        text: data.emergencyContactName ?? '',
      );
      _emergencyContactController = TextEditingController(
        text: data.emergencyContactNumber ?? '',
      );
    } else {
      _phoneController = TextEditingController();
      _emailController = TextEditingController();
      _addressController = TextEditingController();
      _emergencyNameController = TextEditingController();
      _emergencyContactController = TextEditingController();
    }
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _emergencyNameController.dispose();
    _emergencyContactController.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_formKey.currentState?.validate() ?? false) {
      final bloc = context.read<PatientProfileBloc>();
      bloc.add(
        UpdateContactInfo(
          PatientProfileData(
            phoneNumber: _phoneController.text,
            emailId: _emailController.text,
            address: _addressController.text,
            emergencyContactName: _emergencyNameController.text,
            emergencyContactNumber: _emergencyContactController.text,
          ),
        ),
      );
      bloc.add(GoToStep(2));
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
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Skip',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16,
                color: Color(primaryColor),
              ),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            StepIndicator(
              currentStep: 2,
              totalSteps: 3,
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
                      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 9.59),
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
                            label: 'Phone Number',
                            controller: _phoneController,
                            hint: '1234567890',
                            keyboardType: TextInputType.phone,
                            validator: (v) => v == null || v.trim().isEmpty
                                ? "Required"
                                : null,
                          ),
                          const SizedBox(height: 20),

                          LabeledTextField(
                            label: 'Email ID',
                            controller: _emailController,
                            hint: '@gmail.com',
                            keyboardType: TextInputType.emailAddress,
                            validator: (v) {
                              if (v == null || v.isEmpty) return "Required";
                              if (!v.contains('@')) return "Invalid email";
                              return null;
                            },
                          ),
                          const SizedBox(height: 20),

                          LabeledTextField(
                            label: 'Address',
                            controller: _addressController,
                            hint: 'abcd',
                            maxLines: 2,
                            textAlignVertical: TextAlignVertical.top,
                          ),
                          const SizedBox(height: 20),

                          LabeledTextField(
                            label: 'Emergency Contact Name',
                            controller: _emergencyNameController,
                            hint: 'Name',
                          ),
                          const SizedBox(height: 20),

                          LabeledTextField(
                            label: 'Emergency Contact Number',
                            controller: _emergencyContactController,
                            hint: 'Name',
                            keyboardType: TextInputType.phone,
                          ),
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
