import 'package:chatappui/constance/appcolors.dart';
import 'package:flutter/material.dart';

import 'otpscreen.dart';

class LoginPage extends StatelessWidget {
  TextEditingController phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? AppColors.scaffolddark
            : AppColors.scaffoldlight,
        title: Text("Login Page"),

      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Enter Your Phone Number", style: TextStyle(fontSize: 30)),
              const SizedBox(height: 15),
              Center(
                child: Column(
                  children: [
                    Text(
                      "Please confirm your country code and enter",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "your phone number",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 50),
              SizedBox(
                width: 350,
                child: TextField(
                  controller: phoneController,
                  style: TextStyle(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white
                        : Colors.black,
                  ),

                  cursorColor: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black,

                  decoration: InputDecoration(
                    filled: true,

                    fillColor: Theme.of(context).brightness == Brightness.dark
                        ? Colors.grey.shade900   // 🌙 dark background
                        : Colors.white,          // ☀️ light background

                    hintText: "Phone Number",

                    hintStyle: TextStyle(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white70
                          : Colors.black54,
                    ),

                    prefixIcon: Icon(
                      Icons.phone,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white
                          : Colors.black,
                    ),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(height: 85),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.buttonlightmode,
                  minimumSize: const Size(350, 55),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => OtpScreen()),
                  );
                },
                child: const Text("Continue"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
