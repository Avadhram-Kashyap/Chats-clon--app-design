import 'package:chatappui/constance/appcolors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../repository/bottomnavigation.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? AppColors.scaffolddark
            : AppColors.scaffoldlight,
        title: Text("Your Profile"),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.keyboard_backspace_sharp),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              Theme.of(context).brightness == Brightness.dark
                  ? "assets/image/profiledark.png"
                  : "assets/image/profilelight.png",
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: 350,
              child: TextField(
                controller: firstNameController,
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppColors.textlightmode
                      : AppColors.textdarkmode,
                ),
                cursorColor: Theme.of(context).brightness == Brightness.dark
                    ? AppColors.textlightmode
                    : AppColors.textdarkmode,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.person),
                  hintText: "First Name (Required)",
                  filled: true,
                  fillColor: Theme.of(context).brightness == Brightness.dark
                      ? AppColors.textfielddarkmode
                      : AppColors.textfieldlightmode,

                  hintStyle: TextStyle(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white
                        : Colors.black,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
                keyboardType: TextInputType.text,
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: 350,
              child: TextField(
                controller: lastNameController,
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppColors.textlightmode
                      : AppColors.textdarkmode,

                ),
                cursorColor: Theme.of(context).brightness == Brightness.dark
                    ? AppColors.textlightmode
                    : AppColors.textdarkmode,
                decoration: InputDecoration(
                  prefixIcon: Icon(CupertinoIcons.person_2),
                  hintText: "Last Name (Optional)",
                  filled: true,
                  fillColor: Theme.of(context).brightness == Brightness.dark
                      ? AppColors.textfielddarkmode
                      : AppColors.textfieldlightmode,
                  hintStyle: TextStyle(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.textfieldlightmode
                        : AppColors.textfielddarkmode,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
                keyboardType: TextInputType.text,
              ),
            ),
            const SizedBox(height: 50),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.buttonlightmode,
                minimumSize: const Size(350, 55),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => BottomNavigationScreen()),
                );
              },
              child: const Text("Save",style: TextStyle(fontSize: 20),),
            ),
          ],
        ),
      ),
    );
  }
}
