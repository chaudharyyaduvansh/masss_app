import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:focus_detector_v2/focus_detector_v2.dart';

class BaseUi extends StatelessWidget
{
  BaseUi({super.key}){

  }
  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
        resizeToAvoidBottomInset: false,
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

            if (kDebugMode) {
              print(
                'Focus Gained.'
                    '\nTriggered when either [onVisibilityGained] or [onForegroundGained] '
                    'is called.'
                    '\nEquivalent to onResume() on Android or viewDidAppear() on iOS.',
              );
            }
          },
          onVisibilityLost: () {
            if (kDebugMode) {
              print(
                'Visibility Lost.'
                    '\nIt means the widget is no longer visible within your app.',
              );
            }
          },
          onVisibilityGained: () {
            if (kDebugMode) {
              print(
                'Visibility Gained.'
                    '\nIt means the widget is now visible within your app.',
              );
            }
          },
          onForegroundLost: () {
            if (kDebugMode) {
              print(
                'Foreground Lost.'
                    '\nIt means, for example, that the user sent your app to the background by opening '
                    'another app or turned off the device\'s screen while your '
                    'widget was visible.',
              );
            }
          },
          onForegroundGained: () {
            if (kDebugMode) {
              print(
                'Foreground Gained.'
                    '\nIt means, for example, that the user switched back to your app or turned the '
                    'device\'s screen back on while your widget was visible.',
              );
            }
          },
          isWidgetTest: false, child: Center(
          child: Container(),
        ),
        )
    );
  }

}