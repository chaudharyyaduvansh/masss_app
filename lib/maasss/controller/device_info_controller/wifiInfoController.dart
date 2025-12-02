import 'package:get/get.dart';
import 'package:network_info_plus/network_info_plus.dart';

class NetworkController extends GetxController {
  final info = NetworkInfo();

  // Reactive variables (observable)
  var wifiName = ''.obs;
  var wifiBSSID = ''.obs;
  var wifiIP = ''.obs;
  var wifiMAC = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getNetworkDetails();
  }

  Future<void> getNetworkDetails() async {
    try {
      final name = await info.getWifiName();
      final bssid = await info.getWifiBSSID();
      final ip = await info.getWifiIP();
      final mac = await info.getWifiIPv6(); // For IPv6 or MAC placeholder

      wifiName.value = name ?? "Not Connected";
      wifiBSSID.value = bssid ?? "Unavailable";
      wifiIP.value = ip ?? "Unavailable";
      wifiMAC.value = mac ?? "Unavailable";
    } catch (e) {
      print("Error getting network info: $e");
    }
  }
}
