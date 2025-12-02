/*
Setup 1 add dependency in pubspac.
  flutter_local_notifications: ^9.5.2  // get pubget.

Setup 2
 */
import 'dart:async';
import 'dart:convert';
import 'dart:io' show File, Platform;
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';

import '../engine/appsession.dart';

class InterfaceNotificationReceiver {
  void handleNotificationReceivedWhenAppInForeground(Map<String,dynamic> notificationResponse) {}
  void handleNotificationReceivedWhenAppInBackground(Map<String,dynamic> notificationResponse) {}
}

// Some command need to do in terminal for activate device token
// 1. dart pub global activate flutterfire_cli
// 2. export PATH="$PATH":"$HOME/.pub-cache/bin"
// 3. flutterfire configure
// 4. firebase login
// 5. firebase logout

class NotificationManager {
  InterfaceNotificationReceiver interfaceNotificationReceiver = InterfaceNotificationReceiver();
  //late FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  //FlutterLocalNotificationsPlugin();

  static const String _channelName = "ae.ernd.falconforce/notifications";
  static const MethodChannel _channel = MethodChannel(_channelName);

  NotificationManager() {
    //_requestIOSPermission();
    //initializePlatformSpecifics();
    // initPushNotification();
    //_firebaseMessagingBackgroundHandler();
  }



  /*_requestIOSPermission() {
    flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
      alert: false,
      badge: true,
      sound: true,
    );
  }

  initializePlatformSpecifics() async {
    var initializationSettingsAndroid =
    const AndroidInitializationSettings('ic_launcher.png');
    var initializationSettingsIOS = IOSInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: false,
      onDidReceiveLocalNotification: (id, title, body, payload) async
      {
        interfaceNotificationReceiver.surpriseNotificationReceived();
      },
    );
    var initializationSettings = InitializationSettings(
        android: initializationSettingsAndroid, iOS: initializationSettingsIOS);

    flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onSelectNotification: localNotificationClickCallback(),
    );
  }

  Future<void> showDailyNotificationAtTime(String title, String body) async {
    var time = const Time(11,59,50); // final time 11:30:00

    var androidChannelSpecifics = const AndroidNotificationDetails(
      'CHANNEL_ID 4',
      'CHANNEL_NAME 4',
      importance: Importance.high,
      priority: Priority.high,
      enableVibration: true,
      channelShowBadge: true,
      sound: UriAndroidNotificationSound('assets/audio/local_notification_sound.mp3'),
    );
    var iosChannelSpecifics = const IOSNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      badgeNumber:1,
      sound: ('assets/audio/local_notification_sound.wav'),
    );
    var platformChannelSpecifics =
    NotificationDetails(android: androidChannelSpecifics, iOS: iosChannelSpecifics);

    await flutterLocalNotificationsPlugin.showDailyAtTime(
      1,
      title,
      body, //null
      time,
      platformChannelSpecifics,
      payload: 'Falcon',
    );
  }

  Future<void> showLocalNotificationNow(String title, String body) async {
    AndroidNotificationDetails androidChannelSpecifics = const AndroidNotificationDetails(
      '1001',
      'Falcon',
      importance: Importance.high,
      priority: Priority.high,
      enableVibration: true,
      channelShowBadge: true,
      sound: UriAndroidNotificationSound('assets/audio/local_notification_sound.mp3'),
    );

    var iosChannelSpecifics = const IOSNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      badgeNumber:1,
      sound: ('assets/audio/local_notification_sound.wav'),
    );
    var platformChannelSpecifics =
    NotificationDetails(android: androidChannelSpecifics, iOS: iosChannelSpecifics);

    await flutterLocalNotificationsPlugin.show(
      1,
      title,
      body, //null
      platformChannelSpecifics,
      payload: 'Falcon',
    );
  }*/

  localNotificationClickCallback() {
    Map<String,dynamic> data= <String,dynamic>{};

    interfaceNotificationReceiver.handleNotificationReceivedWhenAppInForeground(data);
  }

  /// /////////////////////// ///
  /// Push Notification Setup ///
  /// /////////////////////// ///
  ///   firebase_core: ^1.17.1 need to add in pubsprc.yaml
  ///     firebase_messaging: ^11.4.1


  /// For iOS Extra Work ///
  /// ////////////////// ///

  /// Import in AppDelegate Class in iOS Folder ///
  // import Firebase
  // import FirebaseMessaging
  // import UserNotifications
  /// //////// Copy In didFinishLaunching Fucntion in AppDelegete ///
  //   Messaging.messaging().delegate = self;
  //   FirebaseApp.configure()
  //   GeneratedPluginRegistrant.register(with: self)
  //   Messaging.messaging().isAutoInitEnabled = true;
  //   self.registerForFirebaseNotification(application: application);
  ///  Copy these Function on App Delegete Class
  /*
      override func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken : Data)
    {
        print("X__APNS: \(String(describing: deviceToken))")
           Messaging.messaging().apnsToken = deviceToken;
        Messaging.messaging().setAPNSToken(deviceToken, type:MessagingAPNSTokenType.prod )
        }

    override func application(_ application: UIApplication, didFailToRegisterForRemoteNotificationsWithError error: Error) {
        print("X_ERR",error);
    }

    func registerForFirebaseNotification(application : UIApplication){
    //    Messaging.messaging().delegate     = self;
        if #available(iOS 10.0, *) {
            //UNUserNotificationCenter.current().delegate = self ;
            let authOpt : UNAuthorizationOptions = [.alert, .badge, .sound];
            UNUserNotificationCenter.current().requestAuthorization(options: authOpt, completionHandler: {_, _ in})
            UNUserNotificationCenter.current().delegate = self ;
        }else{
            let settings : UIUserNotificationSettings = UIUserNotificationSettings(types: [.alert, .badge, .sound], categories: nil)
            application.registerUserNotificationSettings(settings);
        }
        application.registerForRemoteNotifications();
    }
   */
  ///  Copy this Extension Function outside of App Delegete Class
  /*
  extension AppDelegate : MessagingDelegate{
        func messaging(_messagin : Messaging, didRecieveRegistrationToken fcmToken : String){
            self.firebaseToken = fcmToken;
            print("X__FCM: \(String(describing: fcmToken))")
        }
        func messaging(_messagin : Messaging, didRecieve remoteMessage : Any){
            //self.firebaseToken = fcmToken;
            print("REMOTE__MSG: \(remoteMessage)")
        }
        func application(_ application : UIApplication,didRecieveRemoteNotification uinfo: [AnyHashable : Any], fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void){
            print("WITH__APN: \(uinfo)")
        }
    }

  */
  /// Create GoogleService-info file firbase and import in project.

  /// /////////////////////// ///
  /// For Android ///
  /// /////////////////////// ///
  /*
  Enter In Android/build.gradle:
  dependencies {
           classpath 'com.google.gms:google-services:4.3.10'
    }
  */
  /* Register Android app On Firebase and import json file on project.*/
  /*
    Enter In Android/App/build.gradle:

    dependencies {
    implementation 'com.google.firebase:firebase-messaging:23.0.5'
  }
  */

/*  Future<void> initPushNotification() async {
    await Firebase.initializeApp();
    FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;

    // request permissions for showing notification in iOS
    firebaseMessaging.requestPermission(alert: true, badge: true, sound: true);

    FirebaseMessaging.instance.getInitialMessage().then((remoteMessage)
    {
      if (remoteMessage != null) {
        // App was opened from terminated state via notification
        //receivedMessageFormation(remoteMessage,true);
        // Navigate or handle logic
      }
    });

    // add listener for foreground push notifications
    FirebaseMessaging.onMessage.listen((RemoteMessage remoteMessage)
    {
      receivedMessageFormation(remoteMessage,false);
    });

    // When user click on push notification and app will open
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage remoteMessage)
    {
      receivedMessageFormation(remoteMessage,true);
    });

    // set listener for push notifications, which will be received when app in background or killed
    String? token;
    if (Platform.isAndroid || kIsWeb) {
      token = await firebaseMessaging.getToken();
    } else if (Platform.isIOS || Platform.isMacOS) {
      token = await firebaseMessaging.getAPNSToken();
    }
    AppSession.myDeviceToken = token.toString();
    if (kDebugMode) {
      print("Device Token: ${token.toString()}");
    }
    firebaseMessaging.onTokenRefresh.listen((newToken)
    {
      token = newToken;
    });

    RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {

    }

    // set method channel call back function.
    handlerIOSPushNotificationData();
  }

  receivedMessageFormation(RemoteMessage remoteMessage,bool inBackground)
  {
    Map<String,dynamic> notificationData = <String,dynamic>{};
    if(remoteMessage.data.isNotEmpty){
      notificationData = remoteMessage.data;
    }

    if (remoteMessage.notification != null)
    {
      notificationData['title']=remoteMessage.notification!.title.toString();
      notificationData['body']=remoteMessage.notification!.body.toString();
    }
    if (kDebugMode)
    {
      print('Notification data: $notificationData');
    }
    if(inBackground==true){
      interfaceNotificationReceiver.handleNotificationReceivedWhenAppInBackground(notificationData);
    }
    else {
      interfaceNotificationReceiver.handleNotificationReceivedWhenAppInForeground(notificationData);
    }
  }*/

  handlerIOSPushNotificationData() async
  {
    _channel.setMethodCallHandler((call) async
    {
      if (call.method == "onPushNotification")
      {
        if (kDebugMode) {
          print("onPushNotification: ${call.arguments}");
        }

        try{
          Map<String,dynamic> notificationData = <String,dynamic>{};

          Map checksForDataKey = call.arguments['data'];

          if (kDebugMode) {
            print("onPushNotification checksForDataKey ---- : $checksForDataKey");
          }
          if(checksForDataKey.isNotEmpty){
            notificationData =
                checksForDataKey.map((key, value) => MapEntry(key, value?.toString()));
          }
          else{
            checksForDataKey = call.arguments["aps"]['data'];
            notificationData =  checksForDataKey.map((key, value) => MapEntry(key, value?.toString()));
          }
          notificationData['title'] = call.arguments["aps"]["alert"]["title"];
          notificationData['message']= call.arguments["aps"]["alert"]["body"];

          if (kDebugMode) {
            print("onPushNotification notificationData: $notificationData");
          }

          interfaceNotificationReceiver.handleNotificationReceivedWhenAppInForeground(notificationData);

          /*if(inBackground==true){
          interfaceNotificationReceiver.handleNotificationReceivedWhenAppInBackground(notificationData);
        }else{
          interfaceNotificationReceiver.handleNotificationReceivedWhenAppInForeground(notificationData);
        }*/
        }
        catch(e){
          if (kDebugMode) {
            print("onPushNotification Error ---- : $e");
          }
        }
      }
    });
  }
}

class Sprung extends Curve {
  factory Sprung([double damping = 20]) => Sprung.custom(damping: damping);
  Sprung.custom({
    double damping = 20,
    double stiffness = 180,
    double mass = 1.0,
    double velocity = 0.0,
  }) : this._sim = SpringSimulation(
    SpringDescription(
      damping: damping,
      mass: mass,
      stiffness: stiffness,
    ),
    0.0,
    1.0,
    velocity,
  );

  final SpringSimulation _sim;

  @override
  double transform(double t) => _sim.x(t) + t * (1 - _sim.x(1.0));
}
