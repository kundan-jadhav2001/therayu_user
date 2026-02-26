import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/auth/login.dart';
import 'package:therayu_user/auth/signup.dart';
import 'package:therayu_user/auth/verify_otp.dart';
import 'package:therayu_user/pages/screens/help_center_page.dart';
import 'package:therayu_user/pages/screens/instructor_profile_screen.dart';
import 'package:therayu_user/pages/screens/user_profile_main_screen.dart';
import 'package:therayu_user/screens/patient_profile_screen/patient_profile_screen.dart';
import 'package:therayu_user/utils/constants.dart';
import 'blocs/schedule/schedule_bloc.dart';
import 'blocs/schedule/schedule_event.dart';
import 'pages/screens/book_appointment_screen.dart';
import 'pages/screens/bottom_nav_bar.dart';
import 'pages/screens/splash_screen.dart';
import 'pages/screens/yoga_main_components/course_details_screen.dart';
import 'pages/screens/yoga_main_screen.dart';
// import 'feedback_page.dart';
// import 'about_app_page.dart';
import 'pages/screens/home_page.dart';
import 'pages/screens/feedback_page.dart';
import 'pages/screens/about_app_page.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ScheduleBloc()..add(LoadSchedule()),
          lazy: true,
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: AppConstant.themeData,
      initialRoute: "/",
      routes: {
        '/': (context) => const SplashScreen(),
        'login': (context) => const Login(),
        'signup': (context) => const Signup(),
        'verify_otp': (context) => const VerifyOtpScreen(),
        'create_user': (context) => const PatientProfileScreen(),
        'home': (context) => const BottomNavBar(),
        'yoga_main': (context) => const YogaMainScreen(),
        'instructor_profile': (context) => const InstructorProfileScreen(),
        'course_details': (context) => const CourseDetailsScreen(),
        'book_appointment': (context) => const BookAppointmentScreen(),
        'user_profile': (context) => const UserProfileMainScreen(),
        'feedback': (context) => const FeedbackPage(),
        'about_app': (context) => const AboutAppPage(),
        'home_page': (context) => const HomePage(),
        'help_center': (context) => const HelpCenterPage(),
        // "onboarding": (context) => OnboardingScreen(),
      },
    );
  }
}
