import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../constance/appcolors.dart';

class MoreScreen extends StatelessWidget {
  var listArr = [
    {"icon": Icons.person, "name": "Account"},
    {"icon": CupertinoIcons.chat_bubble_fill, "name": "Chats"},
    {"icon": Icons.sunny, "name": "Appereance"},
    {"icon": Icons.notifications, "name": "Notification"},
    {"icon": Icons.privacy_tip_outlined, "name": "Privacy"},
    {"icon": Icons.folder, "name": "Data Usage"},
    {"icon": Icons.help, "name": "Help"},
    {"icon": Icons.mail, "name": "Invite Your Friends"},
  ];

  MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? AppColors.scaffolddark
            : AppColors.scaffoldlight,
        title: Text(
          "More",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(width: 20),
              Image.asset(
                Theme.of(context).brightness == Brightness.dark
                    ? "assets/image/userdark.png"
                    : "assets/image/userlight.png",
              ),
              const SizedBox(width: 25),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Avadh Ram Kashyap",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 5),
                  Text("+91 78009595011"),
                ],
              ),
              const Spacer(),
              IconButton(onPressed: () {}, icon: Icon(Icons.chevron_right)),
              const SizedBox(width: 20),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: ListTile(
                    leading: Icon(listArr[index]["icon"] as IconData?),
                    title: Text(
                      listArr[index]["name"].toString(),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    trailing: Icon(Icons.chevron_right),
                  ),
                );
              }, itemCount: listArr.length,
            ),
          ),
        ],
      ),
    );
  }
}
