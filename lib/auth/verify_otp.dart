import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:therayu_user/components/buttons/custom_button.dart';
import 'package:therayu_user/utils/colors.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final List<TextEditingController> otpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );

  int secondsRemaining = 59;
  Timer? _timer; // 1. Store the timer

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining == 0) {
        timer.cancel();
      } else {
        if (mounted) {
          // 3. Check mounted
          setState(() {
            secondsRemaining--;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // 2. Cancel timer
    for (final controller in otpControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic>? args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    Size size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: size.height,
          width: size.width,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0A3547), Color(0xFF256D7C)],
              begin: Alignment.topLeft,
              end: AlignmentGeometry.bottomRight,
            ),
          ),
          child: Column(
            children: [
              //header and logo
              Container(
                padding: EdgeInsets.only(top: 90),
                child: Image(
                  image: AssetImage("assets/images/therayu_logo.png"),
                ),
              ),
              const SizedBox(height: 50),

              //  OTP Input Area
              Stack(
                children: [
                  Container(
                    alignment: Alignment.center,
                    child: SvgPicture.asset(
                      "assets/icons/login_vector.svg",
                      width: size.width,
                    ),
                  ),
                  Container(
                    width: size.width,
                    padding: const EdgeInsets.only(top: 100.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text(
                          'Verify OTP',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            fontSize: 24,
                            height: 21 / 24,
                            letterSpacing: -0.32,
                            color: Color(0xFF0A3547),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "We've sent a 6-digit code to +91 XXXXX ${args?["mobile"].substring(5, 10) ?? "67890"}",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            height: 21 / 16,
                            letterSpacing: -0.32,
                            color: Color(0xFF939393),
                          ),
                        ),

                        GestureDetector(
                          onTap: () {
                            //after click on button navigate to
                            Navigator.pushReplacementNamed(
                              context,
                              args?["purpose"] == 'SIGNIN' ? 'login' : 'signup',
                            );
                          },

                          //change number for sending OTP
                          child: Container(
                            width: 167,
                            height: 45,
                            padding: const EdgeInsets.all(10),
                            alignment: Alignment.center,
                            child: const Text(
                              'Change number',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                                height: 1.3125,
                                letterSpacing: -0.32,
                                color: Color(primaryColor),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        //input boxes for OTP
                        Container(
                          width: 383,
                          height: 64,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(color: Colors.transparent),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(6, (index) {
                              return Container(
                                margin: const EdgeInsets.only(right: 10),
                                width: 45,
                                height: 45,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: const Color(0xFF939393),
                                    width: 1,
                                  ),
                                ),
                                child: TextField(
                                  controller: otpControllers[index],
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                  maxLength: 1,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 24,
                                    height: 21 / 24,
                                    color: Color(0xFF0A3547),
                                  ),
                                  decoration: const InputDecoration(
                                    counterText: '',
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.symmetric(
                                      vertical: 10.5,
                                      horizontal: 14,
                                    ),
                                    isDense: true,
                                  ),
                                  onChanged: (value) {
                                    if (value.length == 1 &&
                                        index < otpControllers.length - 1) {
                                      FocusScope.of(context).nextFocus();
                                    } else if (value.isEmpty && index > 0) {
                                      FocusScope.of(context).previousFocus();
                                    }
                                  },
                                ),
                              );
                            }),
                          ),
                        ),
                        const SizedBox(height: 100),
                        //verify button
                        SizedBox(
                          width: 282,
                          height: 58,
                          child: CustomButton(
                            text: "Verify",
                            onPressed: () async {
                              String otp = "";
                              for (var otpController in otpControllers) {
                                otp += otpController.text;
                              }
                              if (otp.length < 6) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text("Please enter valid OTP"),
                                  ),
                                );
                                return;
                              }
                              debugPrint(
                                "From verify otp page : phone number ${args?["mobile"]} and purpose ${args?["purpose"]}",
                              );
                              if (args?["purpose"] == "SIGNIN") {
                                debugPrint(
                                  "Calling sign in api using mobile : ${args?["mobile"]} and otp : $otp",
                                );
                                // AuthApis().signIn(
                                //   mobile: args?["mobile"],
                                //   otp: otp,
                                //   redirectTo: () => Navigator.pushNamedAndRemoveUntil(
                                //     context,
                                //     '/',
                                //     (Route<dynamic> route) => false,
                                //   ),
                                //   context: context,
                                // );
                              }
                              // Signup
                              else {
                                // String? role = await FlutterSecureStorage().read(
                                //   key: "role",
                                // );
                                // if (args?["mobile"] != null &&
                                //     (args?["mobile"].toString().isNotEmpty ??
                                //         false) &&
                                //     role != null) {
                                //   AuthApis().signUp(
                                //     mobile: args!["mobile"],
                                //     email: "",
                                //     otp: otp,
                                //     redirectTo: () =>
                                //         Navigator.pushNamedAndRemoveUntil(
                                //           context,
                                //           role.toUpperCase() == "DOCTOR"
                                //               ? 'onboarding'
                                //               : "yoga_onboarding",
                                //           (Route<dynamic> route) => false,
                                //         ),
                                //     context: context,
                                //   );
                                // }
                              }
                            },
                          ),
                        ),

                        const SizedBox(height: 30),
                        secondsRemaining > 0
                            ? RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16,
                                    height: 1.3125,
                                    letterSpacing: -0.32,
                                    color: Color(0xFF939393),
                                  ),
                                  children: [
                                    const TextSpan(text: 'Resend OTP in '),
                                    TextSpan(
                                      text: '$secondsRemaining',
                                      style: const TextStyle(
                                        color: Color(0xFF0A3547),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : TextButton(
                                onPressed: () {
                                  setState(() {
                                    secondsRemaining = 59;
                                    startTimer();
                                  });
                                },
                                child: Text("Resend OTP"),
                              ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
