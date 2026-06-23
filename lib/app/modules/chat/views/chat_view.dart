import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ui_chat/app/data/chat/chat_data.dart';
import 'package:ui_chat/app/data/constant/color.dart';
import 'package:ui_chat/app/model/chat_model.dart';
import 'package:ui_chat/app/modules/profile/views/profile_view.dart';
import 'package:ui_chat/app/services/translation_service.dart';

class ChatView extends StatelessWidget {
  ChatView({super.key});
  final TranslationService _service = TranslationService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "chat".tr,
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: color1,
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
                        borderRadius: BorderRadius.circular(20)
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        TextButton(onPressed: (){
                          _service.changeLanguage("en");
                          Get.back();
                        }, style: const ButtonStyle(
                          foregroundColor: WidgetStatePropertyAll(Colors.blue),
                        ), child: Text("English"),),
                        TextButton(onPressed: (){
                          _service.changeLanguage("km");
                          Get.back();
                        }, style: const ButtonStyle(
                          foregroundColor: WidgetStatePropertyAll(Colors.blue),
                        ), child: Text("Khmer"),)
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
            decoration: BoxDecoration(color: color1),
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
                  onTap: (){
                    Get.to(() => ProfileView(), arguments: {
                      "id" : _data.id,
                      "imageUrl" : _data.imageUrl,
                      "username" : _data.username,
                      "text" : _data.text,
                      "hours" : _data.hours,
                      "unread" : _data.unread,
                      "isActive" : _data.isActive
                    });
                  },
                  child: ListTile(
                    leading: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        CircleAvatar(
                          backgroundImage: NetworkImage(_data.imageUrl),
                        ),
                        _data.isActive ? CircleAvatar(backgroundColor: Colors.blue, radius: 5,) : CircleAvatar(backgroundColor: Colors.white, radius: 5,)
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
                        _data.unread == null ? SizedBox() : CircleAvatar(
                          backgroundColor: Colors.orangeAccent,
                          radius: 15,
                          child: Text(_data.unread.toString()),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
