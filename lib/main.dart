import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/auth/login.dart';
import 'package:therayu_user/auth/signup.dart';
import 'package:therayu_user/auth/verify_otp.dart';
import 'package:therayu_user/screens/help_center_page.dart';
import 'package:therayu_user/screens/instructor_profile_screen.dart';
import 'package:therayu_user/screens/pill_list_screen.dart';
import 'package:therayu_user/screens/services_categories_screen.dart';
import 'package:therayu_user/screens/user_profile_main_screen.dart';
import 'package:therayu_user/screens/patient_profile_screen/patient_profile_screen.dart';
import 'package:therayu_user/utils/constants.dart';
import 'blocs/schedule/schedule_bloc.dart';
import 'blocs/schedule/schedule_event.dart';
import 'screens/book_appointment_screen.dart';
import 'screens/bottom_nav_bar.dart';

import 'package:therayu_user/screens/sub_catagories_screen.dart';

import 'screens/doctor_details_main_screen.dart';
import 'screens/splash_screen.dart';

import 'screens/yoga_main_components/course_details_screen.dart';
import 'screens/yoga_main_screen.dart';
import 'screens/feedback_page.dart';
import 'screens/about_app_page.dart';
import 'package:therayu_user/screens/diagnostic_centers_screen.dart';
import 'package:therayu_user/screens/cart_screen.dart';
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
      initialRoute: '/',
      routes: {
        '/': (context) => ServicesCategoriesScreen(),
        'sub_catagories':(context){
          final args=ModalRoute.of(context)!.settings.arguments
              as Map<String,String>;
          return SubCatagoriesScreen(
              categoryTitle:args['categoryTitle']!,
              categorySubtitle: args['categorySubtitle']!
          );
        },
        'diagnostic_centers': (context) {
          final args = ModalRoute.of(context)!.settings.arguments
          as Map<String, String>;
          return DiagnosticCentersScreen(
            categoryTitle: args['categoryTitle']!,
            categorySubtitle: args['categorySubtitle']!,
            testName: args['testName']!,
          );
        },
        'cart':(context) =>CartScreen(cartItems:const[]),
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
        'pill_remainder': (context) => PillReminderScreen(),
        'help_center': (context) => const HelpCenterPage(),
        

        
        // "onboarding": (context) => OnboardingScreen(),
      },
    );
  }
}
