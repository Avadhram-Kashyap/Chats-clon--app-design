import 'package:chatappui/repository/onbordingscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'constance/apptheme.dart';
import 'cubits/themecubits.dart';
import 'cubits/themestate.dart';

void main() {
  runApp(BlocProvider(create: (_) => ThemeCubits(), child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubits, ThemeState>(
      builder: (context, themeState) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Chat App ",
          theme: themeState is LightThemeState
              ? AppTheme.lightMode
              : AppTheme.darkMode,
          home: const OnBoardingScreen(),
        );

      },

    );
  }
}
