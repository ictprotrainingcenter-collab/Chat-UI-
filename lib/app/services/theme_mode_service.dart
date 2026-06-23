import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ui_chat/app/data/constant/theme_mode_key.dart';

class ThemeModeService extends GetxService {
  final GetStorage _storage = GetStorage();
  final String _key = theme_mode_key;
  RxBool isDark = RxBool(false);

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    isDark.value = _storage.read(_key) ?? false;
  }

  ThemeMode themeMode(){
    return isDark.value ? ThemeMode.dark : ThemeMode.light;
  }
  Future<void> changeThemeMode() async {
  //   toggle
    isDark.value = !isDark.value;
    await _storage.write(_key, isDark.value);
    Get.changeThemeMode(themeMode());
  }
}