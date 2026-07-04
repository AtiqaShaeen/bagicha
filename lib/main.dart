import 'dart:async';

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:provider/provider.dart'; // Add this import
import 'screen/login.dart';
import 'screen/signup.dart';
import 'screen/watering.dart';
import 'screen/fertilizer.dart';
import 'screen/misting.dart';
import 'screen/cleaning.dart';
import 'screen/repotting.dart';
import 'screen/sunlight.dart';
import 'screen/temperature.dart';
import 'screen/hardiness.dart';
import 'screen/premium.dart';
import 'app_theme.dart'; // Add this import

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  // Handle background message here
  print('Handling a background message: ${message.messageId}');
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  runApp(
    ChangeNotifierProvider(
      create: (context) => AppThemeController(),
      child: const BagichaApp(),
    ),
  );
}

class BagichaApp extends StatelessWidget {
  const BagichaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppThemeController>(
      builder: (context, themeController, child) {
        return MaterialApp(
          title: 'Bagicha',
          debugShowCheckedModeBanner: false,
          theme: AppThemeController.lightTheme,
          darkTheme: AppThemeController.darkTheme,
          themeMode: themeController.themeMode,
          home: const SplashScreenFlow(),
          routes: {
            '/watering': (context) => const WateringScreen(),
            '/fertilizer': (context) => const FertilizerScreen(),
            '/misting': (context) => const MistingScreen(),
            '/cleaning': (context) => const CleaningScreen(),
            '/repotting': (context) => const RepottingScreen(),
            '/sunlight': (context) => const SunlightScreen(),
            '/temperature': (context) => const TemperatureScreen(),
            '/hardiness': (context) => const HardinessScreen(),
            '/premium': (context) => const PremiumScreen(),
          },
        );
      },
    );
  }
}

class SplashScreenFlow extends StatefulWidget {
  const SplashScreenFlow({super.key});

  @override
  State<SplashScreenFlow> createState() => _SplashScreenFlowState();
}

class _SplashScreenFlowState extends State<SplashScreenFlow>
    with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  // late Timer _timer;

  // Animation controllers for the first splash screen
  AnimationController? _logoController;
  AnimationController? _titleController;
  AnimationController? _subtitleController;
  AnimationController? _buttonController;

  // Animations
  Animation<double>? _logoScaleAnimation;
  Animation<double>? _logoRotationAnimation;
  Animation<Offset>? _titleSlideAnimation;
  Animation<double>? _titleOpacityAnimation;
  Animation<Offset>? _subtitleSlideAnimation;
  Animation<double>? _subtitleOpacityAnimation;
  Animation<double>? _buttonScaleAnimation;
  Animation<double>? _buttonOpacityAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    // Initialize animation controllers with longer durations
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 2500), // Increased from 1500
      vsync: this,
    );

    _titleController = AnimationController(
      duration: const Duration(milliseconds: 1500), // Increased from 1000
      vsync: this,
    );

    _subtitleController = AnimationController(
      duration: const Duration(milliseconds: 1500), // Increased from 1000
      vsync: this,
    );

    _buttonController = AnimationController(
      duration: const Duration(milliseconds: 1200), // Increased from 800
      vsync: this,
    );

    // Setup animations
    _logoScaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _logoController!, curve: Curves.elasticOut),
    );

    _logoRotationAnimation = Tween<double>(
      begin: -2.0, // Start from -2 full rotations
      end: 0.0, // End at 0 (straight position)
    ).animate(
      CurvedAnimation(parent: _logoController!, curve: Curves.easeOutBack),
    );

    _titleSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _titleController!, curve: Curves.easeOutBack),
    );

    _titleOpacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _titleController!, curve: Curves.easeIn));

    _subtitleSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _subtitleController!, curve: Curves.easeOutBack),
    );

    _subtitleOpacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _subtitleController!, curve: Curves.easeIn),
    );

    _buttonScaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _buttonController!, curve: Curves.bounceOut),
    );

    _buttonOpacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _buttonController!, curve: Curves.easeIn),
    );

    // Start animations with delays
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAnimations();
    });
  }

  void _startAnimations() {
    if (_logoController != null) {
      _logoController!.forward();
    }

    Timer(const Duration(milliseconds: 800), () {
      // Increased delay
      if (_titleController != null) {
        _titleController!.forward();
      }
    });

    Timer(const Duration(milliseconds: 1200), () {
      // Increased delay
      if (_subtitleController != null) {
        _subtitleController!.forward();
      }
    });

    Timer(const Duration(milliseconds: 1800), () {
      // Increased delay
      if (_buttonController != null) {
        _buttonController!.forward();
      }
    });
  }

  @override
  void dispose() {
    _logoController?.dispose();
    _titleController?.dispose();
    _subtitleController?.dispose();
    _buttonController?.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int page) {
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
    setState(() {
      _currentPage = page;
    });
  }

  void _skipToLast() {
    _goToPage(2);
  }

  Widget _buildSkipButton() {
    return Positioned(
      top: 30,
      right: 15,
      child: TextButton(
        onPressed: _skipToLast,
        child: Text(
          'Skip',
          style: TextStyle(
            color:
                Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Positioned(
      bottom: 20,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(3, (index) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 6),
            width: _currentPage == index ? 20 : 12,
            height: 12,
            decoration: BoxDecoration(
              color:
                  _currentPage == index
                      ? Theme.of(context).primaryColor
                      : Theme.of(context).primaryColor.withOpacity(0.5),
              borderRadius: BorderRadius.circular(6),
            ),
          );
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            physics: const AlwaysScrollableScrollPhysics(),
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            children: [
              // First splash screen with animations
              Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/22.png"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  color: Colors.black.withOpacity(0.4),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Animated Logo with more dramatic effect
                          AnimatedBuilder(
                            animation:
                                _logoController ??
                                AnimationController(
                                  duration: Duration.zero,
                                  vsync: this,
                                ),
                            builder: (context, child) {
                              return Transform.scale(
                                scale: _logoScaleAnimation?.value ?? 1.0,
                                child: Transform.rotate(
                                  angle:
                                      (_logoRotationAnimation?.value ?? 0.0) *
                                      2 *
                                      3.14159, // Full rotations in radians
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Theme.of(
                                            context,
                                          ).primaryColor.withOpacity(0.3),
                                          blurRadius: 20,
                                          spreadRadius: 5,
                                        ),
                                      ],
                                    ),
                                    child: Image.asset(
                                      "assets/images/logo.png",
                                      height: screenHeight * 0.25,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 20),

                          // Animated Title
                          SlideTransition(
                            position:
                                _titleSlideAnimation ??
                                AlwaysStoppedAnimation(Offset.zero),
                            child: FadeTransition(
                              opacity:
                                  _titleOpacityAnimation ??
                                  AlwaysStoppedAnimation(1.0),
                              child: ShaderMask(
                                shaderCallback:
                                    (bounds) => const LinearGradient(
                                      colors: [
                                        Colors.white,
                                        Colors.green,
                                        Colors.white,
                                      ],
                                    ).createShader(bounds),
                                child: const Text(
                                  "Bagicha",
                                  style: TextStyle(
                                    fontSize: 36,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),

                          // Animated Subtitle
                          SlideTransition(
                            position:
                                _subtitleSlideAnimation ??
                                AlwaysStoppedAnimation(Offset.zero),
                            child: FadeTransition(
                              opacity:
                                  _subtitleOpacityAnimation ??
                                  AlwaysStoppedAnimation(1.0),
                              child: const Text(
                                "Because Plants Deserve Love Too.",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontStyle: FontStyle.italic,
                                  color: Colors.white70,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                          const SizedBox(height: 40),

                          // Animated Button
                          ScaleTransition(
                            scale:
                                _buttonScaleAnimation ??
                                AlwaysStoppedAnimation(1.0),
                            child: FadeTransition(
                              opacity:
                                  _buttonOpacityAnimation ??
                                  AlwaysStoppedAnimation(1.0),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                child: ElevatedButton(
                                  onPressed: () => _goToPage(1),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        Theme.of(context).primaryColor,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 32,
                                      vertical: 12,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    elevation: 8,
                                    shadowColor: Theme.of(
                                      context,
                                    ).primaryColor.withOpacity(0.5),
                                  ),
                                  child: const Text(
                                    "Next",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Second splash screen
              Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/18.png"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  color: Colors.black.withOpacity(0.4),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Main Features",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 20),
                          FeatureItem(
                            icon: Icons.local_florist,
                            text: "Take care of your Plants",
                          ),
                          FeatureItem(
                            icon: Icons.healing,
                            text: "Detect Plant Diseases",
                          ),
                          FeatureItem(
                            icon: Icons.search,
                            text: "Search Plants",
                          ),
                          FeatureItem(
                            icon: Icons.nature_people,
                            text: "Your Digital Personal Garden",
                          ),
                          const SizedBox(height: 40),
                          ElevatedButton(
                            onPressed: () => _goToPage(2),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(context).primaryColor,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              "Next",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Third splash screen
              Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/20.png"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  color: Colors.black.withOpacity(0.4),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(30.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Join Bagicha Today!",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            "Grow your Digital Garden and nurture your plants with us.",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white70,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 40),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const SignupScreen(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(context).primaryColor,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              "Sign Up",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),
                          TextButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const LoginScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              "Log In",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          _buildSkipButton(),
          _buildPageIndicator(),
        ],
      ),
    );
  }
}

class FeatureItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const FeatureItem({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: Theme.of(context).primaryColor.withOpacity(0.8),
            size: 28,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }
}
