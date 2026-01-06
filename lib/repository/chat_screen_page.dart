import 'package:flutter/material.dart';

import '../constance/appcolors.dart';

class ChatScreen extends StatelessWidget {
  TextEditingController searchController = TextEditingController();
  var listArr = [
    {
      "image": "",
      "name": "Avadh",
      "lastseen": "Good morning, did you sleep well?",
    },
    {"image": "", "name": "Rajeev", "lastseen": "How is it going?"},
    {"image": "", "name": "Rajnish", "lastseen": "How are you?"},
    {
      "image": "",
      "name": "Ishika",
      "lastseen": "Good morning, did you sleep well?",
    },
    {"image": "", "name": "Suggu", "lastseen": "Aight, noted"},
  ];

  ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? AppColors.scaffolddark
            : AppColors.scaffoldlight,
        title: Text(
          "Chats",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.mark_chat_read_outlined),
          ),
          IconButton(onPressed: () {}, icon: Icon(Icons.more_vert_rounded)),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 20),
          Row(
            children: [
              const SizedBox(width: 20),
              Image.asset(
                Theme.of(context).brightness == Brightness.dark
                    ? "assets/image/Avatar (3).png"
                    : "assets/image/Avatar (4).png",
              ),
              const SizedBox(width: 20),
              Image.asset("assets/image/Avatar (1).png"),
              const SizedBox(width: 20),
              Image.asset("assets/image/Avatar (2).png"),
            ],
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              const SizedBox(width: 15),
              Text("Your Story", style: TextStyle(fontWeight: FontWeight.w400)),
              const SizedBox(width: 20),
              Text("Avadh", style: TextStyle(fontWeight: FontWeight.w500)),
              const SizedBox(width: 40),
              Text("Rajiv", style: TextStyle(fontWeight: FontWeight.w500)),
              const SizedBox(width: 20),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            height: 2,
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.textfielddarkmode
                : AppColors.textfieldlightmode,
            width: 400,
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: 350,
            child: TextField(
              style: TextStyle(
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppColors.textlightmode
                    : AppColors.textdarkmode,
              ),
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search",
                prefixIcon: Icon(Icons.search),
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
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: ListTile(
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage(listArr[index]["image"]!),
                    ),
                    title: Text(
                      listArr[index]["name"].toString(),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: Text(
                      listArr[index]["lastseen"].toString(),
                      style: TextStyle(fontSize: 16),
                    ),
                    trailing: CircleAvatar(
                      radius: 12,
                      backgroundColor: Colors.green,
                      child: Text(
                        "1",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
              itemCount: listArr.length,
            ),
          ),
        ],
      ),
    );
  }
}
