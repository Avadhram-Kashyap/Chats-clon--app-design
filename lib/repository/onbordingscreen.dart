import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../constance/appcolors.dart';
import '../cubits/themecubits.dart';
import 'login_page.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? AppColors.scaffolddark
            : AppColors.scaffoldlight,
        actions: [
          IconButton(
            onPressed: () {
              BlocProvider.of<ThemeCubits>(context).toggleTheme();
            },
            icon: const Icon(Icons.dark_mode_outlined),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              Theme.of(context).brightness == Brightness.dark
                  ? "assets/image/darkmode.png"
                  : "assets/image/lightmode.png",
              height: 300,
            ),

            const SizedBox(height: 20),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Connect with easily",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(
                    "your family and friends",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(
                    "over countries",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 100),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.buttonlightmode,
                minimumSize: const Size(350, 55),
              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute
                  (builder: (context) => LoginPage(),
                ),
                );
              },
              child: const Text(
                "Start Messaging",
                style: TextStyle(color: AppColors.textlightmode, fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
