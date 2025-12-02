import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:network_info_plus/network_info_plus.dart';

class MyIpAddressController extends GetxController {
  var ip = "".obs  ;
  @override
  void onInit() {
    super.onInit();
    getLocalIp(); // optional: call automatically when initialized
  }

  Future<void> getLocalIp() async {
    final info = NetworkInfo();
     ip.value = (await info.getWifiIP())!;
    print("Local IP Address: $ip");
  }
}
