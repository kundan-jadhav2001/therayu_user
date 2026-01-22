// import 'package:flutter/material.dart';
// import 'package:therayu_doctor/doctor_app/auth/auth_apis.dart';
// import 'package:therayu_doctor/doctor_app/components/auth_header.dart';
// import 'package:therayu_doctor/doctor_app/components/mobile_input_field.dart';
// import 'package:therayu_doctor/utils/colors.dart' as colors_file;
// import '../components/custom_button.dart';

// class Signup extends StatefulWidget {
//   const Signup({super.key});

//   @override
//   State<Signup> createState() => _SignupState();
// }

// class _SignupState extends State<Signup> {
//   final TextEditingController _phoneController = TextEditingController();
//   final _formKey = GlobalKey<FormState>();
//   @override
//   void dispose() {
//     super.dispose();
//   }

//   void _signInWithGoogle() {
//     debugPrint('Sign in with Google pressed');
//   }

//   void _signInWithApple() {
//     debugPrint('Sign in with Apple pressed');
//   }

//   @override
//   Widget build(BuildContext context) {
//     Size size = MediaQuery.sizeOf(context);
//     return Scaffold(
//       backgroundColor: colors_file.white,
//       body: SingleChildScrollView(
//         child: SizedBox(
//           height: size.height,
//           child: Column(
//             children: [
//               AuthHeader(),
//               Expanded(
//                 child: Form(
//                   key: _formKey,
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 10.0),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Text(
//                           'Welcome to Therayu',
//                           style: TextStyle(
//                             fontFamily: 'Poppins',
//                             fontSize: 24,
//                             height:
//                                 21 /
//                                 24, //height = Figma Line Height / Font Size
//                             letterSpacing: -0.32,
//                             fontWeight: FontWeight.w600,
//                             color: Color(colors_file.primaryColor),
//                           ),
//                         ),
//                         Text(
//                           'Enter your phone number. We will send OTP on this phone number',
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             fontFamily: 'Poppins',
//                             fontSize: 16,
//                             height:
//                                 23 /
//                                 16, //height = Figma Line Height / Font Size
//                             letterSpacing: -0.32,
//                             fontWeight: FontWeight.w400,
//                             color: colors_file.textMediumGrey,
//                           ),
//                         ),
//                         MobileInputField(phoneController: _phoneController),
//                         SizedBox(
//                           width: 282,
//                           height: 58,
//                           child: CustomButton(
//                             text: 'Get OTP',
//                             onPressed: () {
//                               debugPrint(
//                                 "Calling request otp api from signup page using mobile : ${_phoneController.text}",
//                               );
//                               if (_formKey.currentState?.validate() ?? false) {
//                                 AuthApis().requestOTP(
//                                   mobile: _phoneController.text,
//                                   purpose: "SIGNUP",
//                                   redirectTo: () => Navigator.pushNamed(
//                                     context,
//                                     'verify_otp',
//                                     arguments: {
//                                       'purpose': "SIGNUP",
//                                       'mobile': _phoneController.text,
//                                     },
//                                   ),
//                                   context: context,
//                                 );
//                               }
//                             },
//                           ),
//                         ),
//                         Text(
//                           'or',
//                           style: TextStyle(
//                             fontFamily: 'Poppins',
//                             color: colors_file.textMediumGrey,
//                             fontSize: 16,
//                           ),
//                         ),
//                         _buildSocialLoginSection(),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text("Already have an account?"),
//                             const SizedBox(width: 10),
//                             InkWell(
//                               onTap: () {
//                                 Navigator.pushNamed(context, "login");
//                               },
//                               child: Text(
//                                 "Login",
//                                 style: TextStyle(color: Colors.blueAccent),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSocialLoginSection() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         InkWell(
//           onTap: _signInWithGoogle,
//           child: Image.asset(
//             'assets/images/google_logo.png',
//             height: 40,
//             width: 40,
//           ),
//         ),
//         const SizedBox(width: 30),
//         InkWell(
//           onTap: _signInWithApple,
//           child: Image.asset(
//             'assets/images/apple_logo.png',
//             height: 40,
//             width: 40,
//           ),
//         ),
//       ],
//     );
//   }
// }
