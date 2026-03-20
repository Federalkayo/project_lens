import 'package:flutter/material.dart';
import '../core/theme.dart';
import 'router.dart';

class ProjectLensApp extends StatelessWidget {
  const ProjectLensApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      title: "ProjectLens",

      debugShowCheckedModeBanner: false,

      /// Main Theme
      theme: AppTheme.darkTheme,

      /// Router
      onGenerateRoute: AppRouter.generateRoute,

      /// First Screen
      initialRoute: "/",

    );
  }
}