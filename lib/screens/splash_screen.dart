import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:therayu_user/auth/auth_apis.dart';
import 'package:therayu_user/services/user_service.dart';
import 'package:therayu_user/utils/colors.dart';
import 'package:therayu_user/utils/icons.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _vectorController;
  late AnimationController _logoController;

  late Animation<Offset> _topVectorAnimation;
  late Animation<Offset> _bottomVectorAnimation;
  late Animation<double> _logoOpacity;
  late Animation<double> _logoScale;

  @override
  void initState() {
    super.initState();

    _vectorController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );

    _logoController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Top vector slides from covering screen to top-right corner
    _topVectorAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0.47, -0.47),
    ).animate(CurvedAnimation(parent: _vectorController, curve: Curves.linear));

    // Bottom vector slides from covering screen to bottom-left corner
    _bottomVectorAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(-0.47, 0.47),
    ).animate(CurvedAnimation(parent: _vectorController, curve: Curves.linear));

    // Logo fade in
    _logoOpacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _logoController, curve: Curves.linear));

    // Logo scale up
    _logoScale = Tween<double>(
      begin: 0.7,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _logoController, curve: Curves.linear));

    _startAnimation();
  }

  void _startAnimation() async {
    // Wait 1 second, then start vector animation
    await Future.delayed(const Duration(seconds: 1));
    _vectorController.forward();

    // Start logo animation while vectors are moving
    await Future.delayed(const Duration(milliseconds: 100));
    _logoController.forward();

    // Navigate after total 3 seconds
    await Future.delayed(const Duration(milliseconds: 2000));

    redirectLogic();
  }

  void redirectLogic() async {
    FlutterSecureStorage storage = FlutterSecureStorage();
    debugPrint((await storage.readAll()).toString());
    String? tokenExpiry = await storage.read(key: 'expiresIn');
    debugPrint("token expiry : $tokenExpiry");

    if (tokenExpiry == null) {
      if (mounted) {
        Navigator.pushReplacementNamed(context, 'login');
      }
      return;
    }

    // token is available and is valid
    if (await UserService().isTokenValid()) {
      debugPrint("token is valid");

      String? userId = await storage.read(key: "userId");

      // request server for user id from token
      if (userId == null) {
        debugPrint("requesting for user id");
        int userIdResponse = await AuthApis().requestUserId(
          accessToken: await storage.read(key: "accessToken") ?? "",
        );
        debugPrint("response from user id : $userIdResponse");

        if (userIdResponse == 200) {
          // Redirect to home page
          if (context.mounted) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              'home',
              (Route<dynamic> route) => false,
            );
          }
        }
        // user is sign up but not created profile
        else if (userIdResponse == 400) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            'create_user',
            (Route<dynamic> route) => false,
          );
        }
      }

      if (mounted) {
        Navigator.pushReplacementNamed(
          context,
          userId != null ? 'home' : 'create_user',
        );
      }
      return;
    }

    String? refreshToken = await storage.read(key: "refreshToken");

    // get new access token from refresh token and check redirectLogic again
    if (refreshToken != null) {
      if (await AuthApis().getNewAccessToken(context: context) == 200) {
        redirectLogic();
        return;
      }
    }
    if (mounted) {
      Navigator.pushReplacementNamed(context, 'login');
    }
  }

  @override
  void dispose() {
    _vectorController.dispose();
    _logoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.maxFinite,
        height: double.infinity,
        decoration: const BoxDecoration(color: Color(primaryColor)),
        child: Stack(
          children: [
            // Background pattern
            Positioned.fill(
              child: Image.asset(
                SplashImages.splashBgPattern,
                fit: BoxFit.cover,
              ),
            ),

            // Top animated vector - covers top portion initially
            AnimatedBuilder(
              animation: _topVectorAnimation,
              builder: (context, child) {
                final screenSize = MediaQuery.of(context).size;
                final dx = _topVectorAnimation.value.dx * screenSize.width;
                final dy = _topVectorAnimation.value.dy * screenSize.height;
                return Transform.translate(
                  offset: Offset(dx, dy),
                  child: Center(
                    child: SizedBox(
                      width: screenSize.width * 1.0,
                      height: screenSize.height * 0.8,
                      child: Image.asset(
                        SplashImages.splashAnimatedVector,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                );
              },
            ),

            // Bottom vector - covers bottom portion initially
            AnimatedBuilder(
              animation: _bottomVectorAnimation,
              builder: (context, child) {
                final screenSize = MediaQuery.of(context).size;
                final dx = _bottomVectorAnimation.value.dx * screenSize.width;
                final dy = _bottomVectorAnimation.value.dy * screenSize.height;
                return Transform.translate(
                  offset: Offset(dx, dy),
                  child: Center(
                    child: SizedBox(
                      width: screenSize.width * 1.0,
                      height: screenSize.height * 0.8,
                      child: Image.asset(
                        SplashImages.splashAnimatedVector,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                );
              },
            ),

            // Logo and name tag - animated
            Center(
              child: AnimatedBuilder(
                animation: _logoController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _logoOpacity.value,
                    child: Transform.scale(
                      scale: _logoScale.value,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            SplashImages.splashLogo,
                            fit: BoxFit.contain,
                            height: 100,
                          ),
                          const SizedBox(height: 16),
                          Image.asset(
                            SplashImages.splashNameTag,
                            width: 200,
                            height: 60,
                            fit: BoxFit.contain,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
