import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:therayu_user/pages/screens/physio_ayurveda_screen.dart';
import 'package:therayu_user/pages/screens/user_home_screen.dart';
import 'package:therayu_user/pages/screens/yoga_main_components/course_details_screen.dart';
import 'package:therayu_user/pages/screens/yoga_main_screen.dart';
import 'package:therayu_user/utils/colors.dart';
import 'package:therayu_user/utils/icons.dart';
import 'doctor_details_main_screen.dart';
import 'instructor_profile_screen.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _selectedIndex = 0;

  final List<GlobalKey<NavigatorState>> _navigatorKeys = List.generate(
    5,
    (_) => GlobalKey<NavigatorState>(),
  );

  void _onItemTapped(int index) {
    if (_selectedIndex == index) return;
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _buildTabNavigator({
    required int index,
    required RouteFactory onGenerateRoute,
  }) {
    return Navigator(
      key: _navigatorKeys[index],
      onGenerateRoute: onGenerateRoute,
    );
  }

  RouteFactory _getRouteFactory(int index) {
    switch (index) {
      case 0:
        return (settings) => MaterialPageRoute(
          builder: (_) => UserHomeScreen(),
          settings: settings,
        );
      case 1:
        return (settings) {
          switch (settings.name) {
            case '/':
              return MaterialPageRoute(
                builder: (_) => const YogaMainScreen(),
                settings: settings,
              );
            case 'instructor_profile':
              return MaterialPageRoute(
                builder: (_) => const InstructorProfileScreen(),
                settings: settings,
              );
            case 'course_details':
              return MaterialPageRoute(
                builder: (_) => const CourseDetailsScreen(),
                settings: settings,
              );
            default:
              return MaterialPageRoute(
                builder: (_) => const YogaMainScreen(),
                settings: settings,
              );
          }
        };
      case 2:
      // return (settings) {
      // switch (settings.name) {
      //   case '/':
      //     return MaterialPageRoute(
      //       builder: (_) => const ExerciseLibraryPage(),
      //       settings: settings,
      //     );
      //   case 'create_custom_exercise':
      //     return MaterialPageRoute(
      //       builder: (_) => const CreateCustomExercise(),
      //       settings: settings,
      //     );
      //   case 'final_routine':
      //     return MaterialPageRoute(
      //       builder: (_) => const ExerciseFinalRoutine(),
      //       settings: settings,
      //     );
      //   default:
      //     return MaterialPageRoute(
      //       builder: (_) => const ExerciseLibraryPage(),
      //       settings: settings,
      //     );
      // }
      // };
      case 3:
        return (settings) {
          switch (settings.name) {
            case '/':
              return MaterialPageRoute(
                builder: (_) => const DoctorDetailsMainScreen(),
                settings: settings,
              );
            default:
              return MaterialPageRoute(
                builder: (_) => const DoctorDetailsMainScreen(),
                settings: settings,
              );
          }
        };
      case 4:
        return (settings) {
          switch (settings.name) {
            case '/':
              return MaterialPageRoute(
                builder: (_) => const PhysioAyurvedaScreen(),
                settings: settings,
              );
            default:
              return MaterialPageRoute(
                builder: (_) => const PhysioAyurvedaScreen(),
                settings: settings,
              );
          }
        };

      default:
        return (settings) => MaterialPageRoute(
          builder: (_) => const SizedBox(),
          settings: settings,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        final currentNav = _navigatorKeys[_selectedIndex].currentState;
        if (currentNav != null && currentNav.canPop()) {
          currentNav.pop();
        }
      },
      child: Scaffold(
        body: IndexedStack(
          index: _selectedIndex,
          children: List.generate(5, (index) {
            if (index == _selectedIndex) {
              return _buildTabNavigator(
                index: index,
                onGenerateRoute: _getRouteFactory(index),
              );
            }
            return const SizedBox.shrink();
          }),
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Color(0xFF979796).withAlpha(41),
                blurRadius: 30,
                offset: Offset(0, -5),
              ),
            ],
          ),
          child: BottomNavigationBar(
            backgroundColor: Colors.white,
            type: BottomNavigationBarType.fixed,
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: _buildIcon(BottomNavBarIcons.homeIcon, 0),
                label: "",
              ),
              BottomNavigationBarItem(
                icon: _buildIcon(BottomNavBarIcons.yogaIcon, 1),
                label: "",
              ),
              BottomNavigationBarItem(
                icon: _buildIcon(BottomNavBarIcons.calendarIcon, 2),
                label: "",
              ),
              BottomNavigationBarItem(
                icon: _buildIcon(BottomNavBarIcons.therapyIcon, 3),
                label: "",
              ),
              BottomNavigationBarItem(
                icon: _buildIcon(BottomNavBarIcons.profileIcon, 4),
                label: "",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(String iconPath, int index) {
    return SvgPicture.asset(
      iconPath,
      height: 24,
      width: 24,
      colorFilter: ColorFilter.mode(
        _selectedIndex == index
            ? const Color(activeColor)
            : const Color(inactiveColor),
        BlendMode.srcIn,
      ),
    );
  }
}
