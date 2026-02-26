import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:therayu_user/blocs/patient_profile/patient_profile_bloc.dart';
import 'package:therayu_user/blocs/patient_profile/patient_profile_event.dart';
import 'package:therayu_user/blocs/patient_profile/patient_profile_state.dart';
import 'package:therayu_user/components/assesssment_navigations.dart';
import 'package:therayu_user/components/form_components.dart';
import 'package:therayu_user/components/step_indicator.dart';
import 'package:therayu_user/models/create_user_profile.dart';
import 'package:therayu_user/utils/colors.dart';

class PatientProfileStep1Personal extends StatefulWidget {
  const PatientProfileStep1Personal({super.key});

  @override
  State<PatientProfileStep1Personal> createState() =>
      _PatientProfileStep1PersonalState();
}

class _PatientProfileStep1PersonalState
    extends State<PatientProfileStep1Personal> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _firstNameController;
  late TextEditingController _middleNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _dobController;
  String? _gender;
  DateTime? _dateOfBirth;
  File? _profileImage;

  Future<File?> _pickImage() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );

      if (image != null) {
        return File(image.path);
      }
    } catch (e) {
      if (!mounted) return null;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error picking image: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }

    return null;
  }

  @override
  void initState() {
    super.initState();
    final state = context.read<PatientProfileBloc>().state;

    if (state is PatientProfileLoaded) {
      final data = state.data;
      _firstNameController = TextEditingController(text: data.firstName ?? '');
      _middleNameController = TextEditingController(
        text: data.middleName ?? '',
      );
      _lastNameController = TextEditingController(text: data.lastName ?? '');
      _dobController = TextEditingController(
        text: data.dob != null ? data.dob.toString() : '',
      );
      _gender = data.gender;
    } else {
      _firstNameController = TextEditingController();
      _middleNameController = TextEditingController();
      _lastNameController = TextEditingController();
      _dobController = TextEditingController();
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _middleNameController.dispose();
    _lastNameController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_formKey.currentState?.validate() ?? false) {
      final bloc = context.read<PatientProfileBloc>();
      bloc.add(
        UpdatePersonalInfo(
          UserProfileData(
            firstName: _firstNameController.text,
            middleName: _middleNameController.text,
            lastName: _lastNameController.text,
            dob: _dateOfBirth,
            gender: _gender,
          ),
        ),
      );
      bloc.add(GoToStep(1));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Color(primaryColor)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            StepIndicator(
              currentStep: 1,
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
                    //header
                    const Text(
                      'Personal Information',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        letterSpacing: -0.32,
                        color: Color(primaryColor),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Profile Image
                    // Center(
                    //   child: Column(
                    //     children: [
                    //       GestureDetector(
                    //         onTap: () {
                    //           // implement image picker
                    //           // final imagePath = await ImagePicker...
                    //           // context.read<PatientProfileBloc>().add(
                    //           //   UpdateProfileImage(imagePath)
                    //           // );
                    //         },
                    //         child: Container(
                    //           width: 121,
                    //           height: 121,
                    //           decoration: BoxDecoration(
                    //             color: const Color(0xFFF0F0F0),
                    //             shape: BoxShape.circle,
                    //             border: Border.all(
                    //               color: const Color(0xFFE0E0E0),
                    //               width: 2,
                    //             ),
                    //           ),
                    //           child: const Icon(
                    //             Icons.image_outlined,
                    //             size: 27.75,
                    //             color: Colors.black,
                    //           ),
                    //         ),
                    //       ),

                    //       // add image label
                    //       Row(
                    //         mainAxisAlignment: MainAxisAlignment.center,
                    //         children: [
                    //           const Text(
                    //             'Add image',
                    //             style: TextStyle(
                    //               fontFamily: 'Poppins',
                    //               fontWeight: FontWeight.w400,
                    //               fontSize: 15,
                    //               letterSpacing: -0.32,
                    //               color: Color(primaryColor),
                    //             ),
                    //           ),
                    //           const SizedBox(width: 4),
                    //           //add imae icon
                    //           Container(
                    //             width: 15.83,
                    //             height: 15.83,
                    //             decoration: BoxDecoration(
                    //               color: Colors.white,
                    //               shape: BoxShape.circle,
                    //               border: Border.all(
                    //                 color: Colors.black,
                    //                 width: 1,
                    //               ),
                    //             ),
                    //             child: const Icon(
                    //               Icons.add,
                    //               size: 14,
                    //               color: Colors.black,
                    //             ),
                    //           ),
                    //         ],
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    Center(
                      child: Column(
                        children: [
                          CircleAvatar(
                            backgroundColor: const Color(0xFFD9D9D9),
                            radius: 60,
                            backgroundImage: _profileImage != null
                                ? FileImage(_profileImage!)
                                : null,
                            child: _profileImage == null
                                ? const Icon(
                                    Icons.image_outlined,
                                    size: 50,
                                    color: Colors.black,
                                  )
                                : null,
                          ),
                          InkWell(
                            onTap: () async {
                              final File? imageFile = await _pickImage();
                              if (imageFile != null) {
                                setState(() {
                                  _profileImage = imageFile;
                                });
                              }
                            },
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Add image",
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                    height: 15 / 22,
                                  ),
                                ),
                                SizedBox(width: 3),
                                Icon(Icons.add_circle_outline_outlined),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    //container for form fields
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
                          // Form Fields
                          LabeledTextField(
                            label: 'First Name',
                            controller: _firstNameController,
                            hint: 'Name',
                            validator: (v) => v == null || v.trim().isEmpty
                                ? "Required"
                                : null,
                          ),
                          const SizedBox(height: 20),

                          LabeledTextField(
                            label: 'Middle Name',
                            controller: _middleNameController,
                            hint: 'Middle Name',
                          ),
                          const SizedBox(height: 20),

                          LabeledTextField(
                            label: 'Last Name',
                            controller: _lastNameController,
                            hint: 'Last Name',
                            validator: (v) => v == null || v.trim().isEmpty
                                ? "Required"
                                : null,
                          ),
                          const SizedBox(height: 20),

                          // DOB selector
                          InkWell(
                            onTap: () async {
                              final date = await showDatePicker(
                                context: context,
                                initialDate: _dateOfBirth ?? DateTime.now(),
                                firstDate: DateTime(1900),
                                lastDate: DateTime.now(),
                              );
                              if (date != null) {
                                setState(() {
                                  _dateOfBirth = date;
                                  _dobController.text =
                                      '${_dateOfBirth?.day}/${_dateOfBirth?.month}/${_dateOfBirth?.year}';
                                });
                              }
                            },
                            child: LabeledTextField(
                              label: "Date of Birth",
                              controller: _dobController,
                              hint: 'Select Date',
                              enabled: false,
                              validator: (v) => v == null || v.trim().isEmpty
                                  ? "Required"
                                  : null,
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Gender Selector
                          SexSelector(
                            value: _gender,
                            onChanged: (val) => setState(() => _gender = val),
                            title: "Gender",
                            labelColor: const Color(primaryColor),
                            selectedColor: const Color(secondaryColor),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            AssessmentNavigation(onNextPressed: _onNext),
          ],
        ),
      ),
    );
  }
}
