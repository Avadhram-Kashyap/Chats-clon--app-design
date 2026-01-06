import 'package:chatappui/constance/appcolors.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

import '../profile_screen/profilescreen.dart';

class OtpScreen extends StatelessWidget {
  TextEditingController otpController = TextEditingController();

  OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: TextStyle(
        fontSize: 20,
        color: Theme.of(context).brightness == Brightness.dark
            ? Colors.white
            : Colors.black,
        fontWeight: FontWeight.w600,
      ),

      decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
    );
    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      color: Theme.of(context).brightness == Brightness.dark
          ? AppColors.otpdarkmode
          : AppColors.otplightmode,
      borderRadius: BorderRadius.circular(15),


    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration?.copyWith(
        color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.otpdarkmode
            : AppColors.otplightmode,
      ),
    );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? AppColors.scaffolddark
            : AppColors.scaffoldlight,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Enter Code",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Text(
              "We have sent you an SMS with the code ",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 15),
            Text(
              "to +91 1309 - 1710 - 1920",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 35),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Pinput(
                onCompleted: (value) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ProfileScreen()),
                  );
                },
                autofocus: true,
                controller: otpController,
                length: 4,
                defaultPinTheme: defaultPinTheme,
                focusedPinTheme: focusedPinTheme,
                submittedPinTheme: submittedPinTheme,

              ),
            ),
            const SizedBox(height: 35),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: EdgeInsets.fromLTRB(0, 0, 0, 150),
        child: TextButton(
          onPressed: () {},
          child: Text(
            "Resend Code",
            style: TextStyle(
              fontSize: 16,
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.otptextdark
                  : AppColors.otptextlight,
            ),
          ),
        ),
      ),
    );
  }
}
