import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:project_lens/features/auth/login_screen.dart';
import 'package:project_lens/features/home/home_screen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();
  int currentIndex = 0;

  final List<Map<String, String>> pages = [
    {
      "image": "assets/images/onboarding1.png",
      "title": "Start Your Project Journey",
      "desc": "Upload your academic project and receive instant AI insights."
    },
    {
      "image": "assets/images/onboarding2.jpg",
      "title": "Smart AI Analysis",
      "desc": "ProjectLens scans and analyzes your document in seconds."
    },
    {
      "image": "assets/images/onboarding3.jpg",
      "title": "Improve Your Work",
      "desc": "Get summaries, insights and suggestions to improve your research."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        //  LOADING
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        //  USER ALREADY LOGGED IN
        if (snapshot.hasData) {
          return const HomeScreen();
        }

        //  NOT LOGGED IN → SHOW ONBOARDING UI
        return Scaffold(
          body: Stack(
            children: [
              /// Page View
              PageView.builder(
                controller: controller,
                itemCount: pages.length,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  final page = pages[index];
                  return Stack(
                    children: [
                      /// Background Image
                      SizedBox.expand(
                        child: Image.asset(
                          page["image"]!,
                          fit: BoxFit.cover,
                        ),
                      ),
                      /// Gradient
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.center,
                            colors: [
                              Colors.black,
                              Colors.black.withOpacity(0.8),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                      /// Text Content
                      Padding(
                        padding: const EdgeInsets.fromLTRB(24, 0, 24, 140),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              page["title"]!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              page["desc"]!,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  );
                },
              ),

              /// Skip Button
              Positioned(
                top: 50,
                right: 20,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  },
                  child: const Text(
                    "Skip",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              /// Bottom Controls
              Positioned(
                bottom: 40,
                left: 24,
                right: 24,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SmoothPageIndicator(
                      controller: controller,
                      count: pages.length,
                      effect: const WormEffect(
                        dotHeight: 8,
                        dotWidth: 8,
                        activeDotColor: Colors.green,
                      ),
                    ),
                    FloatingActionButton(
                      backgroundColor: Colors.green,
                      onPressed: () {
                        if (currentIndex == pages.length - 1) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const LoginScreen()),
                          );
                        } else {
                          controller
                              .nextPage(
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.easeInOut,
                              )
                              .then((_) {
                            // This is the most reliable way to sync state
                            setState(() {
                              currentIndex = controller.page?.round() ?? currentIndex;
                            });
                          });
                        }
                      },
                      child: const Icon(Icons.arrow_forward),
                    )
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}