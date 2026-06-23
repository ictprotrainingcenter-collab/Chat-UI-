import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ui_chat/app/services/theme_mode_service.dart';
import 'package:ui_chat/app/services/translation_service.dart';
import 'package:ui_chat/app/translation/translate.dart';

import 'app/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  final ThemeModeService _service = Get.put(ThemeModeService(), permanent: true);
  runApp(
    GetMaterialApp(
      translations: Translate(),
      locale: TranslationService().getCurrentLanguage(),
      fallbackLocale: Locale("en", "US"),

      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _service.themeMode(),

      debugShowCheckedModeBanner: false,
      title: "Application",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    ),
  );
}
