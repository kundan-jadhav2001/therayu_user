// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:therayu_user/blocs/patient_profile/patient_profile_bloc.dart';
// import 'package:therayu_user/blocs/patient_profile/patient_profile_event.dart';
// import 'package:therayu_user/blocs/patient_profile/patient_profile_state.dart';
// import 'package:therayu_user/components/assesssment_navigations.dart';
// import 'package:therayu_user/components/form_components.dart';
// import 'package:therayu_user/components/step_indicator.dart';
// import 'package:therayu_user/models/create_user_profile.dart';
// import 'package:therayu_user/utils/colors.dart';

// class PatientProfileStep3Medical extends StatefulWidget {
//   const PatientProfileStep3Medical({super.key});

//   @override
//   State<PatientProfileStep3Medical> createState() =>
//       _PatientProfileStep3MedicalState();
// }

// class _PatientProfileStep3MedicalState
//     extends State<PatientProfileStep3Medical> {
//   final _formKey = GlobalKey<FormState>();

//   late TextEditingController _bloodGroupController;
//   late TextEditingController _heightController;
//   late TextEditingController _weightController;
//   late TextEditingController _bmiController;
//   late TextEditingController _medicationController;
//   late TextEditingController _surgeriesController;

//   @override
//   void initState() {
//     super.initState();
//     final state = context.read<PatientProfileBloc>().state;

//     if (state is PatientProfileLoaded) {
//       final data = state.data;
//       _bloodGroupController = TextEditingController(
//         text: data.bloodGroup ?? '',
//       );
//       _heightController = TextEditingController(
//         text: data.heightCm != null ? data.heightCm.toString() : '',
//       );
//       _weightController = TextEditingController(
//         text: data.weightKg != null ? data.weightKg.toString() : '',
//       );
//       _bmiController = TextEditingController(
//         text: data.bmi != null ? data.bmi!.toStringAsFixed(1) : '',
//       );
//       _medicationController = TextEditingController(
//         text: data.currentMedication ?? '',
//       );
//       _surgeriesController = TextEditingController(
//         text: data.pastSurgeries ?? '',
//       );
//     } else {
//       _bloodGroupController = TextEditingController();
//       _heightController = TextEditingController();
//       _weightController = TextEditingController();
//       _bmiController = TextEditingController();
//       _medicationController = TextEditingController();
//       _surgeriesController = TextEditingController();
//     }

//     // Listen to height and weight changes to update BMI
//     _heightController.addListener(_calculateBMI);
//     _weightController.addListener(_calculateBMI);
//   }

//   @override
//   void dispose() {
//     _bloodGroupController.dispose();
//     _heightController.dispose();
//     _weightController.dispose();
//     _bmiController.dispose();
//     _medicationController.dispose();
//     _surgeriesController.dispose();
//     super.dispose();
//   }

//   void _calculateBMI() {
//     final height = double.tryParse(_heightController.text);
//     final weight = double.tryParse(_weightController.text);

//     if (height != null && weight != null && height > 0) {
//       final heightM = height / 100;
//       final bmi = weight / (heightM * heightM);
//       setState(() {
//         _bmiController.text = bmi.toStringAsFixed(1);
//       });
//     }
//   }

//   void _onSubmit() {
//     if (_formKey.currentState?.validate() ?? false) {
//       final bloc = context.read<PatientProfileBloc>();
//       bloc.add(
//         UpdateMedicalInfo(
//           UserProfileData(
//             bloodGroup: _bloodGroupController.text,
//             heightCm: double.tryParse(_heightController.text),
//             weightKg: double.tryParse(_weightController.text),
//             currentMedication: _medicationController.text,
//             pastSurgeries: _surgeriesController.text,
//           ),
//         ),
//       );
//       bloc.add(SubmitProfile());
//     }
//   }

//   void _onBack() {
//     context.read<PatientProfileBloc>().add(GoToStep(1));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFFFFFF),
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Color(primaryColor)),
//           onPressed: _onBack,
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text(
//               'Skip',
//               style: TextStyle(
//                 fontFamily: 'Poppins',
//                 fontSize: 16,
//                 color: Color(primaryColor),
//               ),
//             ),
//           ),
//         ],
//       ),
//       body: Form(
//         key: _formKey,
//         child: Column(
//           children: [
//             StepIndicator(
//               currentStep: 3,
//               totalSteps: 3,
//               onStepTapped: (stepIndex) {
//                 context.read<PatientProfileBloc>().add(GoToStep(stepIndex));
//               },
//             ),
//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(24),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Medical Background / Lifestyle',
//                       style: TextStyle(
//                         fontFamily: 'Poppins',
//                         fontWeight: FontWeight.w600,
//                         fontSize: 15,
//                         letterSpacing: -0.32,
//                         color: Color(primaryColor),
//                       ),
//                     ),
//                     const SizedBox(height: 32),
//                     Container(
//                       padding: const EdgeInsets.all(24),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(16),
//                         boxShadow: const [
//                           BoxShadow(
//                             color: Color(0x170A3547),
//                             blurRadius: 18,
//                             offset: Offset(3, 4),
//                           ),
//                           BoxShadow(
//                             color: Color(0x170A3547),
//                             blurRadius: 18,
//                             offset: Offset(-3, 0),
//                           ),
//                         ],
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           LabeledTextField(
//                             label: 'Blood Group',
//                             controller: _bloodGroupController,
//                             hint: 'B+',
//                           ),
//                           const SizedBox(height: 20),

//                           LabeledTextField(
//                             label: 'Height [cm]',
//                             controller: _heightController,
//                             hint: '160cm',
//                             keyboardType: TextInputType.number,
//                           ),
//                           const SizedBox(height: 20),

//                           LabeledTextField(
//                             label: 'Weight [Kg]',
//                             controller: _weightController,
//                             hint: '52',
//                             keyboardType: TextInputType.number,
//                           ),
//                           const SizedBox(height: 20),

//                           // BMI - Auto calculated
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Text(
//                                 'BMI',
//                                 style: TextStyle(
//                                   fontFamily: 'Poppins',
//                                   fontWeight: FontWeight.w400,
//                                   fontSize: 16,
//                                   color: Color(0xff6F7482),
//                                 ),
//                               ),
//                               const SizedBox(height: 8),
//                               TextFormField(
//                                 controller: _bmiController,
//                                 enabled: false,
//                                 style: const TextStyle(
//                                   fontFamily: 'Poppins',
//                                   fontSize: 14,
//                                   color: Color(primaryColor),
//                                 ),
//                                 decoration: InputDecoration(
//                                   hintText: 'Auto-calculated',
//                                   hintStyle: const TextStyle(
//                                     fontFamily: 'Poppins',
//                                     fontWeight: FontWeight.w400,
//                                     fontSize: 14,
//                                     color: Color(0xFF939393),
//                                   ),
//                                   filled: true,
//                                   fillColor: const Color(0xFFF5F5F5),
//                                   contentPadding: const EdgeInsets.symmetric(
//                                     vertical: 16,
//                                     horizontal: 16,
//                                   ),
//                                   disabledBorder: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(8),
//                                     borderSide: const BorderSide(
//                                       color: Color(0xFFEBEBEB),
//                                       width: 1,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 20),

//                           LabeledTextField(
//                             label: 'Current Medivation',
//                             controller: _medicationController,
//                             hint: 'Type',
//                           ),
//                           const SizedBox(height: 20),

//                           LabeledTextField(
//                             label: 'Past Surgeries',
//                             controller: _surgeriesController,
//                             hint: 'Type',
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             Container(
//               color: Colors.white,
//               padding: const EdgeInsets.all(16),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: OutlinedButton(
//                       onPressed: _onBack,
//                       style: OutlinedButton.styleFrom(
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         side: const BorderSide(
//                           color: Color(secondaryColor),
//                           width: 1,
//                         ),
//                       ),
//                       child: const Text(
//                         'Back',
//                         style: TextStyle(
//                           fontFamily: 'Poppins',
//                           fontWeight: FontWeight.w500,
//                           fontSize: 14,
//                           color: Color(secondaryColor),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 16),

//                   AssessmentNavigation(
//                     // onBackPressed: _onBack,
//                     onNextPressed: _onSubmit,
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
