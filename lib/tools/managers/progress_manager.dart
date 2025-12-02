
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../main.dart';
import '../engine/appsession.dart';

class ProgressManager {
  static bool progressIsDismissed = false;

  static Future<void> loadingDialog(String message, int autoDismissNeeded) async {
    progressIsDismissed = true;
    Get.dialog(
      barrierDismissible: false,
      Dialog(
        backgroundColor: Colors.transparent,
        child:Column(
            children: <Widget>[
              const Spacer(),
              Container(
                height: 120,
                width:  Get.width,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:BorderRadius.circular(15.0),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(children: <Widget>[
                    CircularProgressIndicator(
                      color: AppSession.themeColor,
                    ),
                    const SizedBox(width: 15,),
                    Text(message,style: const TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Colors.black),),
                  ]),
                ),
              ),
              const Spacer(),
            ]),
      ),
    );

    if(autoDismissNeeded==1)
    {
      Future.delayed(const Duration(milliseconds: 6000), ()
      {
        if(progressIsDismissed == true){
          progressIsDismissed = false;
          Get.back();
        }

      });
    }
  }

  static Future<void> loadingDialogDismiss() async {
    if(progressIsDismissed == true){
      progressIsDismissed = false;
      Get.back();
    }
  }

  static Future<void>snackBarMessageTop(String title, String message) async {
    Get.snackbar(
      borderRadius: 6,
      duration: const Duration(seconds: 5),
      title ,
      message,
      colorText: MyApp.appEngine.themeController.getCurrentTheme().focusColor,
     // icon:  const Icon(Icons.mobile_off, color: Colors.red),
      snackPosition: SnackPosition.TOP,
    );
  }

  static Future<void>snackBarMessageBottom(String title, String message) async {
    Get.snackbar(
      title,
      message,
      //icon: const Icon(Icons.person, color: Colors.red),
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  static snackBarMessage(String title,String message ){
    Get.snackbar(
        colorText: Colors.black,
        backgroundColor: const Color(0xFFd79a51),
        title,message,
        snackPosition: SnackPosition.TOP,
        margin: EdgeInsets.only(bottom: Get.height*10,left: Get.width*10,right: Get.width*10)
    );

  }

  static void showLoading(String message){
    Get.dialog(
        Dialog(
          backgroundColor: Colors.transparent,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset("assets/images/upload.png",height: 70,width: 70),
              // CircularProgressIndicator(),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(message,style: const TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
              ),
            ],
          ),
        )
    );
  }

  // hide loading
  static void hideLoading(){
    if(Get.isDialogOpen==true){
      Get.back();
    }

  }
}
