import 'package:elize_app/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:elize_app/app/data/models/user_model.dart';
import 'package:get_storage/get_storage.dart';

class GlobalMemory {
  User? user;

  GetStorage box = GetStorage();

  static GlobalMemory get to => Get.find();

  Future<void> logout() async {
    await box.remove("user");
    user = null;
    Get.offAllNamed(Routes.LOGIN);
  }

  bool init() {
    if (box.hasData("user")) {
      user = User.fromJson(box.read("user"));
      return true;
    }
    return false;
  }

  Future<void> saveUser(User user) async {
    this.user = user;
    await box.write("user", user.toJson());
  }
}
