import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:get/get.dart';
import 'package:ui_chat/app/data/chat/chat_data.dart';
import 'package:ui_chat/app/data/constant/color.dart';
import 'package:ui_chat/app/model/chat_model.dart';
import 'package:ui_chat/app/modules/profile/views/profile_view.dart';
import 'package:ui_chat/app/services/theme_mode_service.dart';
import 'package:ui_chat/app/services/translation_service.dart';

class ChatView extends StatelessWidget {
  ChatView({super.key});
  final TranslationService _service = TranslationService();
  final ThemeModeService _themeModeService = Get.find<ThemeModeService>();
  final AdvancedDrawerController _advancedDrawerController =
      AdvancedDrawerController();

  @override
  Widget build(BuildContext context) {
    return AdvancedDrawer(
      controller: _advancedDrawerController,
      drawer: SafeArea(
        child: Container(
          child: Column(
            children: [
              UserAccountsDrawerHeader(
                currentAccountPicture: CircleAvatar(
                  backgroundImage: NetworkImage(
                    "https://a.storyblok.com/f/191576/2400x1260/fd054dca6a/round_profile_picture_og_image.webp",
                  ),
                ),
                accountName: Text("Houy Sour"),
                accountEmail: Text("Houysour@gmail.com"),
              ),
            ],
          ),
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          leading: ValueListenableBuilder<AdvancedDrawerValue>(
            valueListenable: _advancedDrawerController,
            builder: (context, value, child) {
              return IconButton(
                onPressed: () {
                  _advancedDrawerController.showDrawer();
                },
                icon: Icon(value.visible ? Icons.close : Icons.menu),
              );
            },
          ),
          title: Text(
            "chat".tr,
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: _themeModeService.isDark.value
              ? Colors.transparent
              : color1,
          actions: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                onPressed: () {
                  Get.bottomSheet(
                    Container(
                      height: 100,
                      width: Get.width,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TextButton(
                            onPressed: () {
                              _service.changeLanguage("en");
                              Get.back();
                            },
                            style: const ButtonStyle(
                              foregroundColor: WidgetStatePropertyAll(
                                Colors.blue,
                              ),
                            ),
                            child: Text("English"),
                          ),
                          TextButton(
                            onPressed: () {
                              _service.changeLanguage("km");
                              Get.back();
                            },
                            style: const ButtonStyle(
                              foregroundColor: WidgetStatePropertyAll(
                                Colors.blue,
                              ),
                            ),
                            child: Text("Khmer"),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                icon: Icon(Icons.translate, color: Colors.black),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: _themeModeService.isDark.value
                    ? Colors.transparent
                    : color1,
              ),
              child: Row(
                children: [
                  TextButton(
                    onPressed: () {},
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.white),
                    ),
                    child: Text("all".tr),
                  ),
                  TextButton(
                    onPressed: () {},
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(color3),
                    ),
                    child: Text("unread".tr),
                  ),
                  TextButton(
                    onPressed: () {},
                    style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(color3),
                    ),
                    child: Text("favorite".tr),
                  ),
                  TextButton(onPressed: () {}, child: Icon(Icons.add)),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: ChatData.chatLists.length,
                itemBuilder: (context, index) {
                  final ChatModel _data = ChatData.chatLists[index];
                  return GestureDetector(
                    onTap: () {
                      Get.to(
                        () => ProfileView(),
                        arguments: {
                          "id": _data.id,
                          "imageUrl": _data.imageUrl,
                          "username": _data.username,
                          "text": _data.text,
                          "hours": _data.hours,
                          "unread": _data.unread,
                          "isActive": _data.isActive,
                          "index": index,
                        },
                        duration: const Duration(milliseconds: 2000),
                        curve: Curves.easeIn,
                        transition: Transition.leftToRight,
                      );
                    },
                    child: ListTile(
                      leading: Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          Hero(
                            tag: "image-${index}",
                            child: CircleAvatar(
                              backgroundImage: NetworkImage(_data.imageUrl),
                            ),
                          ),
                          _data.isActive
                              ? CircleAvatar(
                                  backgroundColor: Colors.blue,
                                  radius: 5,
                                )
                              : CircleAvatar(
                                  backgroundColor: Colors.white,
                                  radius: 5,
                                ),
                        ],
                      ),
                      title: Text(
                        _data.username,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(_data.text),
                      trailing: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(_data.hours),
                          _data.unread == null
                              ? SizedBox()
                              : CircleAvatar(
                                  backgroundColor: Colors.orangeAccent,
                                  radius: 15,
                                  child: Text(_data.unread.toString()),
                                ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}