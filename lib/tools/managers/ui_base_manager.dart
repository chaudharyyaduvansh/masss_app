import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:focus_detector_v2/focus_detector_v2.dart';
import 'package:get/get.dart';

import '../../main.dart';
import 'network_manager.dart';

class UiBaseManager extends StatelessWidget implements NetworkConnectionInterface
{
  final networkISConnected = true.obs;
  @override
  Widget build(BuildContext context)
  {
    MyApp.appEngine.networkManager.networkConnectionInterface = this;
    return Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(title: const Text("Good to Check")),
        body: FocusDetector(
          onFocusLost: () {
            if (kDebugMode) {
              print(
                'Focus Lost.'
                    '\nTriggered when either [onVisibilityLost] or [onForegroundLost] '
                    'is called.'
                    '\nEquivalent to onPause() on Android or viewDidDisappear() on iOS.',
              );
            }
          },
          onFocusGained: () {
            MyApp.appEngine.networkManager.networkConnectionInterface = this;

            if (kDebugMode) {
              print(
                'Focus Gained. From Base Manager',
              );
            }
          },
          onVisibilityLost: () {
            if (kDebugMode) {
              print(
                'Visibility Lost. From Base Manager',
              );
            }
          },
          onVisibilityGained: () {
            if (kDebugMode) {
              print(
                'Visibility Gained. From Base Manager',
              );
            }
          },
          onForegroundLost: () {
            if (kDebugMode) {
              print(
                'Foreground Lost. From Base Manager',
              );
            }
          },
          onForegroundGained: () {
            if (kDebugMode) {
              print(
                'Foreground Gained. From Base Manager',
              );
            }
          },
          isWidgetTest: false,
          child: Container(),
        )
    );
  }

  @override
  void interfaceNetworkStatus(Internet_Connection networkStatus)
  {
    if(Internet_Connection.ONLINE== networkStatus){
      networkISConnected.value = true;
    }
    else{
      networkISConnected.value = false;
    }
  }

}