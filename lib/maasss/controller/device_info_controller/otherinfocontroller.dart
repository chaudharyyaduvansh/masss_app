import 'dart:io';

import 'package:battery_plus/battery_plus.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class OtherinfoController extends GetxController
{
  final Battery _battery = Battery();
  var batteryLevel = 0.obs;
  var osVersion = "".obs;

  @override
  void onInit()
  {
    super.onInit();
    getBatteryLevel();
    getOsVersion();
  }
  void  getOsVersion() {
    if (Platform.isAndroid) {
      // Android specific code
      osVersion.value= "Android ${Platform.version.split(' ').first}";
    } else if (Platform.isIOS) {
      // iOS specific code
      osVersion.value ="iOS ${Platform.operatingSystemVersion}";
    } else {
      osVersion.value= "Unknown";
    }
  }


  Future<void> getBatteryLevel() async {
    final level = await _battery.batteryLevel;
    batteryLevel= level.obs;
    update();
  }





}