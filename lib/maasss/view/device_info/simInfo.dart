import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:maasss_app/maasss/controller/device_info_controller/sim_controller.dart';

class Siminfo extends StatelessWidget {
  final SimController controller = Get.put(SimController());


   Siminfo({super.key});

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
                                child: Image(image: AssetImage("assets/images/MemoryInfo/backArrowWhite.png"),height: 45,),
                              ),
                              Container(
                                height: 50,
                                width: 300,
                                // color: Colors.grey,
                                alignment: Alignment.bottomLeft,
                                child: Text("  SIM Info",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white),),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: 140,
                          width: 90,
                          // color: Colors.grey,
                          alignment:Alignment.bottomCenter,
                          child: Image(image: AssetImage("assets/images/MemoryInfo/favActiveIcon.png")),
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
                        height: 170,
                        width: 300,
                        alignment: Alignment.centerLeft,
                        // color: Colors.red,
                        child: Image(image: AssetImage("assets/images/SimInfo/SimInfoIconImg.png")),
                      ),
                    ],
                  )

                ],
              ),
            ),

            Container(
              height: 250,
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
                      "   My Sim Information",
                      style:
                      TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Container(
                      height: 35,
                      width: 350,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Carrier Company",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                                fontSize: 15),
                          ),
                          SizedBox(width: 20),
                          // Text(
                          //   controller.carrierName.value,
                          //   style: TextStyle(
                          //       fontWeight: FontWeight.bold,
                          //       color: Colors.black,
                          //       fontSize: 15),
                          // ),
                        //
                        ],
                      )
                  ),
                  Container(
                      height: 35,
                      width: 350,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Countary Code (cc)",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                                fontSize: 15),
                          ),
                          SizedBox(width: 15),
                          Text(
                            "+91",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontSize: 15),
                          ),

                        ],
                      )
                  ),
                  Container(
                      height: 35,
                      width: 350,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Mobile Countary Code (MCC)",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                                fontSize: 15),
                          ),
                          SizedBox(width: 15),
                          Text(
                            "404",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontSize: 15),
                          ),

                        ],
                      )
                  ),
                  Container(
                      height: 35,
                      width: 350,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Mobile Network Code (MCC)",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                                fontSize: 15),
                          ),
                          SizedBox(width: 15),
                          Text(
                            "75",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontSize: 15),
                          ),

                        ],
                      )
                  ),
                  Container(
                      height: 35,
                      width: 350,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "SIM Countary",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                                fontSize: 15),
                          ),
                          SizedBox(width: 15),
                          Text(
                            "india",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontSize: 15),
                          ),

                        ],
                      )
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
