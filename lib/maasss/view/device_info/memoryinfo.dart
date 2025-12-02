import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:maasss_app/maasss/controller/device_info_controller/memoryInfoController.dart';

class Memoryinfo extends StatelessWidget {
  final MemoryInfoController controller = Get.put(MemoryInfoController());
   Memoryinfo({super.key});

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
                  image: AssetImage("assets/device_info/MemoryInfo/deviceNavBg.png"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                children: [
                  Container(
                    height: 140,
                    width: 400,
                    // color: Colors.red,
                    child:Row(
                      children: [
                        Container(
                          height: 140,
                          width: 300,
                          // color: Colors.yellowAccent,
                          child:Column(
                            children: [
                              Container(
                                height: 90,
                                width: 300,
                                // color: Colors.grey,
                                alignment: Alignment.bottomLeft,
                                child: Image(image: AssetImage("assets/device_info/MemoryInfo/backArrowWhite.png"),height: 45,),
                              ),
                              Container(
                                height: 50,
                                width: 300,
                                // color: Colors.grey,
                                alignment: Alignment.bottomLeft,
                                child: Text(" Memory Info",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white),),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: 140,
                          width: 90,
                          // color: Colors.grey,
                          alignment:Alignment.bottomCenter,
                          child: Image(image: AssetImage("assets/device_info/MemoryInfo/favActiveIcon.png")),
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
                        // color: Colors.red,
                        child: Image(image: AssetImage("assets/device_info/MemoryInfo/MemoryIconImg.png")),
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
                      color: Colors.grey, blurRadius: 15, spreadRadius: 0.3)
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
                        border: Border(
                            bottom:
                            BorderSide(width: 2, color: Colors.orange))),
                    alignment: Alignment.centerLeft,
                    child: const Text(
                      "   Storage",
                      style:
                      TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                        height: 30,
                        width: 350,
                        alignment: Alignment.centerRight,
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "Storage used by app",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey,
                                  fontSize: 15),
                            ),
                            SizedBox(width: 20),
                            Text(
                              "198.195 GB",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: 15),
                            ),
                          ],
                        )),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                        height: 30,
                        width: 350,
                        alignment: Alignment.centerRight,
                        child:  Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "Free Storage",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey,
                                  fontSize: 15),
                            ),
                            SizedBox(width: 20),
                            Text(
                              controller.freeMemory,
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: 15),
                            ),
                          ],
                        )),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                        height: 30,
                        width: 350,
                        alignment: Alignment.centerRight,
                        child:  Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "Total Storage",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey,
                                  fontSize: 15),
                            ),
                            SizedBox(width: 20),
                            Text(
                              controller.totalPhysicalMemory,
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: 15),
                            ),
                          ],
                        )),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Container(
              height: 200,
              width: 350,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: Colors.pink[50],
                  boxShadow: [
                    BoxShadow(
                        color: Colors.grey, blurRadius: 15, spreadRadius: 0.3)
                  ]),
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
                      border: Border(
                          bottom:
                          BorderSide(width: 2, color: Colors.orange)),
                    ),
                    alignment: Alignment.centerLeft,
                    child: const Text(
                      "   Ram",
                      style:
                      TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                        height: 30,
                        width: 350,
                        alignment: Alignment.centerRight,
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "Used Ram",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey,
                                  fontSize: 15),
                            ),
                            SizedBox(width: 20),
                            Text(
                              "1.280 GB",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: 15),
                            ),
                          ],
                        )),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                        height: 30,
                        width: 350,
                        alignment: Alignment.centerRight,
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "Free Ram",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey,
                                  fontSize: 15),
                            ),
                            SizedBox(width: 20),
                            Text(
                              "27.258 GB",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: 15),
                            ),
                          ],
                        )),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                        height: 30,
                        width: 350,
                        alignment: Alignment.centerRight,
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "Total Ram",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey,
                                  fontSize: 15),
                            ),
                            SizedBox(width: 20),
                            Text(
                              "1.307 GB",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: 15),
                            ),
                          ],
                        )),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
