import 'package:get/get.dart';

import '../controllers/details_profile_controller.dart';

class DetailsProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DetailsProfileController>(
      () => DetailsProfileController(),
    );
  }
}
