import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:battery_plus/battery_plus.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../controller/device_info_controller/otherinfocontroller.dart';

class Otherinfo extends StatelessWidget {
  final OtherinfoController controller = Get.put(OtherinfoController());
  Otherinfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: 800,
        width: 400,
        color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 340,
              width: 400,
              alignment: Alignment.topCenter,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/MemoryInfo/deviceNavBg.png"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                children: [
                  Container(
                    height: 140,
                    width: 400,
                    child: Row(
                      children: [
                        Container(
                          height: 140,
                          width: 300,
                          child: Padding(
                            padding:  EdgeInsets.only(left: 15),
                            child: Column(
                              children: [
                                Container(
                                  height: 90,
                                  width: 300,
                                  alignment: Alignment.bottomLeft,
                                  child: Image(
                                    image: AssetImage(
                                        "assets/images/MemoryInfo/backArrowWhite.png"),
                                    height: 45,
                                  ),
                                ),
                                Container(
                                  height: 50,
                                  width: 300,
                                  alignment: Alignment.bottomLeft,
                                  child: const Text(
                                    " My IP Address",
                                    style: TextStyle(
                                        fontSize: 25,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          height: 140,
                          width: 90,
                          alignment: Alignment.bottomCenter,
                          child: Image(
                            image: AssetImage(
                                "assets/images/MemoryInfo/favActiveIcon.png"),
                          ),
                        )
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        height: 150,
                        width: 60,
                      ),
                      Container(
                        height: 150,
                        width: 300,
                        alignment: Alignment.centerLeft,
                        child: Image(
                          image: AssetImage(
                              "assets/images/MyIPAddress/MyIPAddressIconImg.png"),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            Container(
              height: 200,
              width: 350,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: Colors.pink[50],
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey,
                    blurRadius: 15,
                    spreadRadius: 0.3,
                  )
                ],
              ),
              child: Column(
                children: [
                  Container(
                    height: 50,
                    width: 350,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30)),
                      color: Colors.pink[50],
                      border: const Border(
                        bottom: BorderSide(width: 2, color: Colors.orange),
                      ),
                    ),
                    alignment: Alignment.centerLeft,
                    child: const Text(
                      "   Other Information",
                      style: TextStyle(
                          fontSize: 25, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Container(
                    height: 50,
                    width: 350,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children:  [
                        Text(
                          "OS version",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                              fontSize: 20),
                        ),
                        SizedBox(width: 20),
                        Obx(()=>
                            Text(
                              controller.osVersion.value,
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: 20),
                            ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 50,
                    width: 350,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Battery Percentage",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                              fontSize: 20),
                        ),
                        const SizedBox(width: 20),
                        Obx(()=>
                            Text(
                              controller.batteryLevel.value == 0
                                  ? "Fetching..."
                                  : "${controller.batteryLevel.value} %",
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: 20),
                            ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: controller.getBatteryLevel,
        child: const Icon(Icons.refresh),
      ),
    );
  }


}


