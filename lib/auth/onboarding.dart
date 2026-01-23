// import 'package:flutter/material.dart';
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';
// import 'package:therayu_doctor/utils/colors.dart';
// import 'package:therayu_doctor/utils/images.dart';
// import 'package:therayu_doctor/utils/util_texts.dart';

// import '../pages/screens/onboarding_page.dart';

// class Onboarding extends StatefulWidget {
//   const Onboarding({super.key});

//   @override
//   State<Onboarding> createState() => _OnboardingState();
// }

// class _OnboardingState extends State<Onboarding> {
//   final PageController _pageController = PageController();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         alignment: Alignment.center,
//         children: [
//           /// Horizontal Scrollable Pages
//           PageView(
//             controller: _pageController,
//             children: [
//               OnboardingPage(
//                 image: OnboardingImages.onboarding1,
//                 title: OnboardingTexts.onBoardingTitle1,
//                 subTitle: OnboardingTexts.onBoardingSubtitle1,
//               ),
//               OnboardingPage(
//                 image: OnboardingImages.onboarding2,
//                 title: OnboardingTexts.onBoardingTitle2,
//                 subTitle: OnboardingTexts.onBoardingSubtitle2,
//               ),
//               OnboardingPage(
//                 image: OnboardingImages.onboarding3,
//                 title: OnboardingTexts.onBoardingTitle3,
//                 subTitle: OnboardingTexts.onBoardingSubtitle3,
//               ),
//             ],
//           ),

//           /// Dot Navigation using SmoothPageIndicator
//           Positioned(
//             bottom: 160,
//             child: SmoothPageIndicator(
//               controller: _pageController,
//               count: 3,
//               effect: WormEffect(
//                 activeDotColor: Color(0XFF415A5D),
//                 dotColor: Color(0XFFD9D9D9),
//                 dotHeight: 10,
//                 dotWidth: 10,
//               ),
//             ),
//           ),

//           /// Circular Button
//           Positioned(
//             bottom: 20,
//             right: 20,
//             child: ElevatedButton(
//               onPressed: () {
//                 Navigator.pushReplacementNamed(
//                   context,
//                   'update_doctor_profile',
//                 );
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Color(secondaryColor),
//                 shape: const CircleBorder(),
//                 padding: const EdgeInsets.all(16),
//               ),
//               child: Icon(Icons.arrow_forward, color: Colors.white),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
