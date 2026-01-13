import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:therayu_user/blocs/active_courses/active_courses_bloc.dart';
import 'package:therayu_user/blocs/active_courses/active_courses_event.dart';
import 'package:therayu_user/blocs/courses/courses_bloc.dart';
import 'package:therayu_user/blocs/courses/courses_event.dart';
import 'package:therayu_user/pages/screens/yoga_main_components/active_courses_screen.dart';
import 'package:therayu_user/pages/screens/yoga_main_components/courses_screen.dart';
import 'package:therayu_user/services/courses_service.dart';
import 'package:therayu_user/services/instructor_service.dart';
import 'package:therayu_user/utils/colors.dart';

class YogaMainScreen extends StatelessWidget {
  const YogaMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              CoursesBloc(CoursesService(), InstructorService())
                ..add(LoadCoursesScreen()),
        ),
        BlocProvider(
          create: (_) =>
              ActiveCoursesBloc(CoursesService())
                ..add(LoadActiveCoursesScreen()),
        ),
      ],
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text(
              "Yoga",
              style: TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(primaryColor),
                fontWeight: FontWeight.w700,
                fontSize: 16,
                letterSpacing: -0.32,
              ),
            ),
            actionsPadding: const EdgeInsets.symmetric(horizontal: 16),
            actions: [
              SvgPicture.asset(
                "assets/icons/search_outlined_icon.svg",
                height: 18,
                width: 18,
              ),
            ],
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(kTextTabBarHeight),
              child: TabBar(
                indicatorWeight: 2,
                tabs: [
                  Tab(text: "Courses"),
                  Tab(text: "Active Courses"),
                ],
              ),
            ),
          ),
          body: TabBarView(
            children: [const CoursesScreen(), const ActiveCoursesScreen()],
          ),
        ),
      ),
    );
  }
}
