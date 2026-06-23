import 'package:get/get.dart';
import 'package:ui_chat/app/translation/languages/en_us.dart';
import 'package:ui_chat/app/translation/languages/km_kh.dart';

class Translate extends Translations{
  @override
  // TODO: implement keys
  Map<String, Map<String, String>> get keys => {
    "en_US" : EnUs.en_US,
    "km_KH" : KmKh.km_KH
  };
}