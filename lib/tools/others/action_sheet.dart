import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resize/resize.dart';

import '../../main.dart';

class ActionSheet {
  // Static method to display the action sheet
  static void show({
    required List<ActionSheetItem> items,
    String? title,
  }) {
    Get.bottomSheet(
      Container(
         padding: EdgeInsets.only(left: 5.vw,right: 5.vw),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title of the action sheet
            if (title != null)
              Container(
                height: 7.vh,
                width: 100.vw,
                decoration: BoxDecoration(
                    color: MyApp.appEngine.themeController.getCurrentTheme().shadowColor,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),topRight: Radius.circular(10))
                ),
                child: Center(
                  child: Text(
                    title,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: MyApp.appEngine.themeController.getCurrentTheme().focusColor,),
                  ),
                ),
              ),
            // List of action items
            ...items.map((item) => Container(
            color: MyApp.appEngine.themeController.getCurrentTheme().shadowColor,
              margin: EdgeInsets.only(top: 0.5.vw),

              child: ListTile(
                leading: Icon(item.icon,color: MyApp.appEngine.themeController.getCurrentTheme().indicatorColor,),
                title: Text(item.label,style: TextStyle(color: MyApp.appEngine.themeController.getCurrentTheme().focusColor,),),
                onTap: () {
                  // Perform the action and close the sheet
                  item.onTap();
                  Get.back();
                },
              ),
            ),
            ),
            Container(
              height: 1.vh,
              width: 100.vw,
              decoration: BoxDecoration(
                  color: MyApp.appEngine.themeController.getCurrentTheme().shadowColor,
                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(10),bottomRight: Radius.circular(10))
              ),
            ),
    ListTile(
    // leading: Icon(Icons.close),
    title: Center(
        child: Container(
          width: 100.vw,
          height: 6.vh,         
            decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(10)
            ),

            child: Center(child: Text('Cancel', style: TextStyle(color: Colors.white))))),
    onTap: () {
    Get.back(); // Close the bottom sheet when Cancel is tapped
    },
    ),
          ],
        ),
      ),
      isScrollControlled: true,  // Ensures content doesn't overflow
      backgroundColor: Colors.transparent,  // Optional transparent background
    );
  }
}

// Class to represent an action sheet item
class ActionSheetItem {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  ActionSheetItem({
    required this.label,
    required this.icon,
    required this.onTap,
  });
}
