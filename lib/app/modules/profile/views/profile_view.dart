import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ui_chat/app/data/constant/color.dart';
import 'package:ui_chat/app/modules/details_profile/views/details_profile_view.dart';
import 'package:ui_chat/app/modules/profile/controllers/profile_controller.dart';
import 'package:ui_chat/app/services/theme_mode_service.dart';

class ProfileView extends StatelessWidget {
  ProfileView({super.key});
  final ProfileController _controller = Get.put(ProfileController());
  final ThemeModeService _service = Get.find<ThemeModeService>();

  @override
  Widget build(BuildContext context) {
    final int id = Get.arguments["id"];
    final int index = Get.arguments["index"];
    final String username = Get.arguments["username"];
    final String imageUrl = Get.arguments["imageUrl"];
    final String text = Get.arguments["text"];
    final String hours = Get.arguments["hours"];
    final int? unread = Get.arguments["unread"];
    final bool isActive = Get.arguments["isActive"];
    print("id $id");
    return Obx(
      () => Scaffold(
        appBar: AppBar(
          title: Text(
            "Profile",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: Icon(Icons.arrow_back_ios),
          ),
          backgroundColor: _service.isDark.value ? Colors.transparent : color1,
          actions: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                onPressed: () {
                  Get.to(
                    () => DetailsProfileView(),
                    arguments: {
                      "id": id,
                      "imageUrl": imageUrl,
                      "username": username,
                      "text": text,
                      "hours": hours,
                      "unread": unread,
                      "isActive": isActive,
                    },
                  );
                },
                icon: Icon(Icons.notifications_none_rounded),
              ),
            ),
          ],
        ),
        body: Container(
          width: Get.width,
          height: Get.height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                _service.isDark.value ? Colors.transparent : color1,
                _service.isDark.value ? Colors.transparent : color2,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.only(top: 50, left: 20, right: 20, bottom: 0),
            child: ListView(
              scrollDirection: Axis.vertical,
              children: [
                Container(
                  width: Get.width,
                  alignment: Alignment.topCenter,
                  child: Hero(
                    tag: "image-${index}",
                    child: CircleAvatar(
                      backgroundImage: NetworkImage(imageUrl),
                      radius: 50,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  width: Get.width,
                  alignment: Alignment.topCenter,
                  child: Text(
                    username,
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  width: Get.width,
                  alignment: Alignment.topCenter,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_location_outlined,
                        size: 20,
                        color: Colors.grey,
                      ),
                      Text(
                        "Sterling, Brooklyn",
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Text("AVG. rating"),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.yellow),
                            SizedBox(width: 5),
                            Text("4.5"),
                          ],
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text("Cument rank Top 15% Total"),
                        Row(
                          children: [
                            Icon(Icons.badge, color: Colors.yellow),
                            SizedBox(width: 5),
                            Text("Top 15%"),
                          ],
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text("Total Job"),
                        Row(
                          children: [
                            Icon(Icons.work, color: Colors.green),
                            SizedBox(width: 5),
                            Text("20"),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Container(
                  color: Colors.grey[200],
                  child: ListTile(
                    leading: Icon(Icons.sync, size: 22),
                    title: Text("Switch to Hire Mode"),
                    trailing: Obx(
                      () => Transform.scale(
                        scale: 0.7,
                        child: Switch(
                          value: _controller.isChoose.value,
                          onChanged: (value) async {
                            await _controller.changeSwitchButton(value);
                            _service.changeThemeMode();
                          },
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 35),
                Container(
                  child: Text(
                    "General",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.person_2_outlined, size: 30),
                  title: Text(
                    "Profile Setting",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
                ),
                SizedBox(height: 10),
                ListTile(
                  leading: Icon(Icons.location_on_outlined, size: 30),
                  title: Text(
                    "Location",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
                ),
                ListTile(
                  leading: Icon(Icons.home_repair_service_outlined, size: 30),
                  title: Text(
                    "Manage Withdrawals",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
