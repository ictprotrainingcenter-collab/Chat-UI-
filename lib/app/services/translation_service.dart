import 'dart:ui';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ui_chat/app/data/constant/language_key.dart';

class TranslationService extends GetxService{
  final GetStorage _storage = GetStorage();
  final String _key = language_key;

  static const Locale en_US = Locale("en", "US");
  static const Locale km_KH = Locale("km", "KH");

  Locale getCurrentLanguage(){
    final language = _storage.read(_key);
    if(language == "en"){
      return en_US;
    }else{
      return km_KH;
    }
  }

  void changeLanguage(String languageCode) async {
    final Locale language = languageCode == "en" ? en_US : km_KH;
    await _storage.write(_key, language.languageCode);
    Get.updateLocale(language);
  }
}