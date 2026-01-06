import 'dart:ui' as asset;
import 'package:flutter/material.dart';
import '../constance/appcolors.dart';

class ContactScreen extends StatelessWidget {
  TextEditingController searchController = TextEditingController();
  var counterArr=[
    {
      "image":"",
      "name":"Avadh",
      "lastseen":"last seen yesteday"
    },
    {
      "image":"",
      "name":"Rajeev",
      "lastseen":"Last seen 3 hours ago"
    },
    {
      "image":"",
      "name":"Rajnish",
      "lastseen":"online"
    },
    {
      "image":"",
      "name":"Ishika",
      "lastseen":"online"
    },
    {
      "image":"",
      "name":"Suggu",
      "lastseen":"offline"
    },
    {
      "image":"",
      "name":"Ram",
      "lastseen":"Last seen 30 minutes ago"
    }
  ];

  ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? AppColors.scaffolddark
            : AppColors.scaffoldlight,
        title: Text("Contacts", style: TextStyle(fontSize: 18)),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.add))],
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 30),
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
                keyboardType: TextInputType.name,
              ),
            ),
            const SizedBox(height: 30),
            Expanded(child: ListView.builder(
              itemBuilder:  (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(left:16),
                  child: ListTile(
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage(counterArr[index]["image"]!),
                    ),
                    title: Text(counterArr[index]["name"].toString(),style: TextStyle(fontSize: 18,fontWeight: FontWeight.w700),),
                    subtitle: Text(counterArr[index]["lastseen"].toString(),style: TextStyle(fontSize: 16),
                    )
                  ),
                );
              },itemCount: counterArr.length,

            ),),

          ],

        ),
      ),
    );
  }
}
