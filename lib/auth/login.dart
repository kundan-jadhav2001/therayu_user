import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:therayu_user/components/buttons/custom_button.dart';
import 'package:therayu_user/components/mobile_input_field.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _phoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    super.dispose();
  }

  void _signInWithGoogle() {
    debugPrint('Sign in with Google pressed');
  }

  void _signInWithApple() {
    debugPrint('Sign in with Apple pressed');
  }

  @override
  Widget build(BuildContext context) {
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
              // top logo part
              Container(
                padding: EdgeInsets.only(top: 90),
                child: Image(
                  image: AssetImage("assets/images/therayu_logo.png"),
                ),
              ),

              const SizedBox(height: 50),

              Expanded(
                child: Stack(
                  children: [
                    Container(
                      alignment: Alignment.center,
                      child: SvgPicture.asset(
                        "assets/icons/login_vector.svg",
                        width: size.width,
                      ),
                    ),
                    Form(
                      key: _formKey,
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: 10,
                          right: 10,
                          top: 100,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'Welcome Back to Therayu',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 24,
                                height:
                                    21 /
                                    24, //height = Figma Line Height / Font Size
                                letterSpacing: -0.32,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF0A3547),
                              ),
                            ),
                            Text(
                              'Your care, your schedule',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 16,
                                height:
                                    23 /
                                    16, //height = Figma Line Height / Font Size
                                letterSpacing: -0.32,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF939393),
                              ),
                            ),
                            const SizedBox(height: 55),
                            Text(
                              'Enter your phone number to continue as a patient',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 16,
                                height:
                                    23 /
                                    16, //height = Figma Line Height / Font Size
                                letterSpacing: -0.32,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF939393),
                              ),
                            ),
                            const SizedBox(height: 15),
                            MobileInputField(phoneController: _phoneController),
                            const SizedBox(height: 100),
                            SizedBox(
                              width: 282,
                              height: 58,
                              child: CustomButton(
                                text: 'Get OTP',
                                onPressed: () {
                                  if (_formKey.currentState?.validate() ??
                                      false) {
                                    // AuthApis().requestOTP(
                                    //   mobile: _phoneController.text,
                                    //   purpose: "SIGNIN",
                                    //   redirectTo: () => Navigator.pushNamed(
                                    //     context,
                                    //     'verify_otp',
                                    //     arguments: {
                                    //       'purpose': "SIGNIN",
                                    //       'mobile': _phoneController.text,
                                    //     },
                                    //   ),
                                    //   context: context,
                                    // );
                                  }
                                },
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'or',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                color: Color(0xFF939393),
                                fontSize: 16,
                              ),
                            ),
                            _buildSocialLoginSection(),
                            const SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("Don't have an account?"),
                                const SizedBox(width: 10),
                                InkWell(
                                  onTap: () {
                                    Navigator.pushNamed(context, "signup");
                                  },
                                  child: Text(
                                    "Signup",
                                    style: TextStyle(color: Colors.blueAccent),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialLoginSection() {
    return Row(
      spacing: 20,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        InkWell(
          onTap: _signInWithGoogle,
          child: Image.asset(
            'assets/images/google_logo.png',
            height: 40,
            width: 40,
          ),
        ),
        InkWell(
          onTap: _signInWithApple,
          child: Image.asset(
            'assets/images/apple_logo.png',
            height: 40,
            width: 40,
          ),
        ),
      ],
    );
  }
}
