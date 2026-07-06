import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ui_chat/app/data/constant/switch_button_key.dart';

class ProfileController extends GetxController {
  RxBool isChoose = RxBool(false);
  final String _key = switch_botton_key;
  final GetStorage _storage = GetStorage();
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    isChoose.value = _storage.read(_key) ?? false;
  }

  Future<void> changeSwitchButton(bool value) async {
    isChoose.value = value;
    await _storage.write(_key, isChoose.value);
  }
}
