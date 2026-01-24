import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:therayu_user/components/buttons/custom_button.dart';
import 'package:therayu_user/utils/colors.dart';
import 'package:therayu_user/auth/auth_apis.dart';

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
  final AuthApis _authApis = AuthApis();

  int secondsRemaining = 59;
  Timer? _timer;
  bool _isVerifying = false;
  bool _isResending = false;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining == 0) {
        timer.cancel();
      } else {
        if (mounted) {
          setState(() {
            secondsRemaining--;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final controller in otpControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _handleVerifyOTP(Map<String, dynamic>? args) async {
    String otp = otpControllers.map((c) => c.text).join();
    
    if (otp.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter valid OTP")),
      );
      return;
    }

    setState(() {
      _isVerifying = true;
    });

    debugPrint(
      "From verify otp page: phone number ${args?["mobile"]} and purpose ${args?["purpose"]}",
    );

    if (args?["purpose"] == "SIGNIN") {
      debugPrint("Calling sign in API using mobile: ${args?["mobile"]} and otp: $otp");
      
      await _authApis.signIn(
        mobile: args!["mobile"],
        otp: otp,
        context: context,
      );
    } else {
      // Signup
      debugPrint("Calling sign up API using mobile: ${args?["mobile"]} and otp: $otp");
      
      if (args?["mobile"] != null && args!["mobile"].toString().isNotEmpty) {
        await _authApis.signUp(
          mobile: args["mobile"],
          otp: otp,
          context: context,
        );
      }
    }

    if (mounted) {
      setState(() {
        _isVerifying = false;
      });
    }
  }

  void _handleResendOTP(Map<String, dynamic>? args) async {
    setState(() {
      _isResending = true;
    });

    await _authApis.requestOTP(
      mobile: args!["mobile"],
      purpose: args["purpose"],
      context: context,
      onSuccess: () {
        if (mounted) {
          setState(() {
            secondsRemaining = 59;
            _isResending = false;
          });
          startTimer();
          // Clear OTP fields
          for (var controller in otpControllers) {
            controller.clear();
          }
        }
      },
    );

    if (mounted) {
      setState(() {
        _isResending = false;
      });
    }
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
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0A3547), Color(0xFF256D7C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            children: [
              //header and logo
              Container(
                padding: const EdgeInsets.only(top: 90),
                child: const Image(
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
                          style: const TextStyle(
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
                            Navigator.pushReplacementNamed(
                              context,
                              args?["purpose"] == 'SIGNIN' ? 'login' : 'signup',
                            );
                          },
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
                          decoration: const BoxDecoration(color: Colors.transparent),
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
                          child: _isVerifying
                              ? CustomButton(
                                  text: "Verifying...",
                                  onPressed: () {},
                                )
                              : CustomButton(
                                  text: "Verify",
                                  onPressed: () => _handleVerifyOTP(args),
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
                                    const TextSpan(text: 's'),
                                  ],
                                ),
                              )
                            : TextButton(
                                onPressed: _isResending 
                                    ? () {} 
                                    : () => _handleResendOTP(args),
                                child: Text(
                                  _isResending ? "Sending..." : "Resend OTP",
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                    color: Color(primaryColor),
                                  ),
                                ),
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