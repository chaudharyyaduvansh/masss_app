import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resize/resize.dart';

import '../../main.dart';
enum DialogAction {yes,cancel}
class DialogsBox{
  static Future<DialogAction> yesNoDialog(
      BuildContext context,
      String title,
      String alertMessage,
      String iconName,
      String cancel,
      String confirm
      ) async{
    final action = await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context){
        return Padding(
          padding: const EdgeInsets.only(top: 56.0),
          child: Material(
            type: MaterialType.transparency,
            child: Stack(
              alignment: Alignment.topRight,
              children: [
                Container(
                  margin: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: MyApp.appEngine.themeController.getCurrentTheme().scaffoldBackgroundColor,
                    border: Border.all(color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor,)
                    // gradient: boxGradient,
                  ),
                  padding: const EdgeInsets.only(top: 5, bottom: 5),
                  height: 50.vh,
                  width: 100.vw,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 5.vh,),
                      Container(
                        margin: EdgeInsets.only(left: 10.vw,right: 10.vw),
                        height: 14.vh,
                        width: 100.vw,
                       // child: Image.asset(AssetsImage.alertIconPath+iconName),
                      ),
                      SizedBox(height: 3.vh,),
                      SizedBox(
                          width: 100.vw,
                          child: Center(child: Text(title,style: TextStyle(fontSize: 16.sp,decoration: TextDecoration.none, color: MyApp.appEngine.themeController.getCurrentTheme().focusColor,fontWeight: FontWeight.bold)))),
                      SizedBox(height: 2.vh),
                      Container(
                        margin: EdgeInsets.only(left: 15.vw,right: 15.vw,bottom: 1.vh),
                        width: 100.vw,
                        child:  Center(child: Text(alertMessage,style: TextStyle(fontSize: 16.sp,decoration: TextDecoration.none, color: MyApp.appEngine.themeController.getCurrentTheme().disabledColor,),textAlign: TextAlign.center,)),
                      ),
                      SizedBox(height: 2.vh),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          GestureDetector(
                            onTap: () async {
                              Navigator.of(context).pop(DialogAction.cancel);
                              },
                            child: Container(
                              height:5.vh,
                              width: 30.vw,
                              decoration: BoxDecoration(
                                  color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow:  [BoxShadow(
                                      color: MyApp.appEngine.themeController.getCurrentTheme().focusColor.withOpacity(0.7),
                                      blurRadius: 5.0
                                  )]
                              ),
                                          child: Center(child: Text(cancel,style: TextStyle(fontSize: 12.sp,color: MyApp.appEngine.themeController.getCurrentTheme().hoverColor,),)),
                            ),
                          ),
                          GestureDetector(
                            onTap: () async {
                              Navigator.of(context).pop(DialogAction.yes);
                              },
                            child: Container(
                              height:5.vh,
                              width: 30.vw,
                              decoration: BoxDecoration(
                                             color: MyApp.appEngine.themeController.getCurrentTheme().secondaryHeaderColor,
                                             borderRadius: BorderRadius.circular(10),
                                             boxShadow:  [BoxShadow(
                                             color: MyApp.appEngine.themeController.getCurrentTheme().focusColor,
                                             blurRadius: 5.0
                                             )]

                                  ),
                                         child: Center(child: Text(confirm,style: TextStyle(fontSize: 12.sp,color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor,decoration: TextDecoration.none),)),
                                       ),
                                     ),
                                    ],
                                  ),

                    ],
                  ),
                ),
                GestureDetector(
                  onTap: (){
                    Navigator.pop(context);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Container(
                        height: 5.vh,
                        width: 5.vh,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: MyApp.appEngine.themeController.getCurrentTheme().hoverColor,
                          // gradient: boxGradient,
                        ),
                        child: Icon(Icons.close,color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor,)
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
        },

    );
    return (action != null) ? action : DialogAction.cancel;
  }

}