import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../managers/api_manager.dart';
import '../managers/localization_manager.dart';
import '../managers/hardware_manager.dart';
import '../managers/network_manager.dart';
import '../managers/notification_manager.dart';
import '../managers/socket_manager.dart';
import '../others/others.dart';
import '../theme/themecontroller.dart';
import 'appprofile.dart';
import 'appsession.dart';

class InterfaceCommunicationResponse {
  void responseFromWebSocket(dynamic responseDic){}
}

class AppEngine implements InterfaceNotificationReceiver{
  late ApiManager apiManager;
  final localizationController = Get.put( LocalizationController());
  final themeController = Get.put(ThemeController());
  InterfaceCommunicationResponse interfaceCommunicationResponse = InterfaceCommunicationResponse();
  late NetworkManager networkManager;
  late HardwareManager hardwareManager;
  late NotificationManager notificationManager;
  //late WebSocketManager webSocketManager;

  AppEngine() {
    apiManager = ApiManager();
    apiManager.init();
    networkManager = NetworkManager();
    hardwareManager = HardwareManager();
    notificationManager = NotificationManager();
    // webSocketManager = WebSocketManager();
    notificationManager.interfaceNotificationReceiver = this;
  }

  /// Communication with web socket ///
  void sendMessageRequest(Map<String,dynamic> messageRequest, int command) {
    // webSocketManager.sendDataOnWebSocket(messageRequest,command);
  }

  @override
  void responseFromWebSocket(responseData) {
    Map<String, dynamic> responseDic = othersJsonToMap(responseData);
    int command = int.parse(responseDic['command'].toString());
    if (kDebugMode) {
      print("Response command: $command");
      print("Response data: $responseDic");
    }
  }

  void logout(){

  }

  /* void registerWithWebMessageServer(){
    Map<String,dynamic> registerDic = <String,dynamic>{};
    registerDic["ip"]=AppSession.myPublicIp;
    registerDic["access_token"]=AppSession.myJWBearerToken;
    sendMessageRequest(registerDic, Commands.userVerifyRequest);
  }*/

  void sendOrderRequest() {
    Map<String,dynamic> orderDic = <String,dynamic>{};
    Map<String,dynamic> restDic = <String,dynamic>{};
    restDic['cost_center'] = "";
    restDic['customer_name'] = "";
    restDic['delivery_date'] = "";
    restDic['email'] = "";
    restDic['hub_manager'] = "";
    List orderItemArray = [];
    for(int i=0;i<AppSession.cartArray.length;i++)
    {
      Map<String,dynamic> itemDic = <String,dynamic>{};
      itemDic['estimated_time'] = "";
      itemDic['item_code'] = "";
      itemDic['item_name'] = "";
      itemDic['ordered_price'] = "";
      itemDic['qty'] = "";
      itemDic['rate'] = "";
      itemDic['tax'] = "";
      itemDic['item_name'] = "";
      orderItemArray.add(itemDic);
    }
    restDic['item'] = orderItemArray;
    orderDic['order_listﾠ']=restDic;
  }

  double priceWithTax(double price, List taxArray) {
    double totalPrice = 0.0;
    String taxInString = taxArray[0]['custom_tax_percentage'].toString().replaceAll("%", "");
    double tax = double.parse(taxInString);
    totalPrice = price + ((price * tax) /100);
    return totalPrice;
  }

  String encodeUrl(String urlString){
    String encodedString;
    encodedString = urlString.replaceAll(" ", "%20");
    if (kDebugMode) {
      print("$encodedString<><><<>>><<><<><<><><><<<<><<<");
    }
    return encodedString;
  }

  @override
  void handleNotificationReceivedWhenAppInBackground(Map<String, dynamic> notificationResponse) {
    // TODO: implement handleNotificationReceivedWhenAppInBackground
  }

  @override
  void handleNotificationReceivedWhenAppInForeground(Map<String, dynamic> notificationResponse) {
    // TODO: implement handleNotificationReceivedWhenAppInForeground
  }

}




extension HexColor on Color {
  /// String is in the format "aabbcc" or "ffaabbcc" with an optional leading "#".
  static Color fromHex(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }}
/*
Steps For Running VIPER Architecture with the Project
1. Create one static AppEngin object in MyApp
    static AppEngine appEngine = AppEngine();

2. Import Dependencies based on your requirements
    get: any # This is very important for state management and other dependency injection
    shared_preferences: ^2.2.3
    path_provider: ^2.1.3 # This is for save and read data from internal memory,
    device_info_plus: ^9.0.3 # get device information
    flutter_secure_storage: ^8.0.0 # For save device ID in Keychain
    flutter_svg: ^1.0.0 # get display svg images
    intl: ^0.19.0 # for device date time
    web_socket_channel: ^2.4.0 # IF you need webSocket other wise no need
    focus_detector_v2: ^3.1.0+1 # from this user can manage screen life cycle based on phone os
    resize: ^1.0.0 # to make response Screen design.

3. Wrap GetMaterialApp in place of MaterialApp in My app Build function
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'app_name'.tr,
      locale: localizationController.locale,
      translations: Messages(languages: languages),
      fallbackLocale: const Locale("en","US"),
      enableLog: false,
      logWriterCallback: localLogWriter,
      theme: themeController.darkTheme ? dark: light,
      home: AppSession.userId.isNotEmpty?HomeView():const OnBoardingScreen(),
    );

4. Localization Manager (for handle multiple language in project)
   1) Declare   Map<String, Map<String, String>> languages = await initLanguage(); in main function
      Change RunApp() arguments like that:  runApp( MyApp(languages: languages,));
   2) Create On Language dictionary in MyApp like
      final Map<String, Map<String, String>> languages;
   3) TranslateMessages(languages: languages), enter in GetMaterialApp-> translations:
   4) Create On LanguageController Object in AppEngin like
      final localizationController = Get.put(LocalizationController());
   5) Add language folder in assets and add file like ar.json, en.json, hi.json
   6) Add this folder entry in pub.yaml in assets like
          - assets/language/
   7) Add all json file entry in LocalizationController class in languagesArray like that
      LanguageModel(imageUrl: "xx", languageName: 'English', countryCode: 'US', languageCode: 'en'),

5. Theme Manager

6. API_Manager (This we are using for send and received data from server by using apis.)
  1) Add Base Url based on project inn Api_Manager class like
      static const String BASE_URL_TEST = 'http://';
  2) Declare api manger class object in App Engin and you can start using in all controllers.
      apiManager = ApiManager();, apiManager.init();= it will be in constructor of AppEngin
  3) Add http:any dependency in pub.yaml and do pub get

7. Network Manager (This manager will help to find application internet connection or not.)
  1) Declare network manager in appEngin
  2) Now on where you want to observer network connectivity in there you need to use network Interface.

* */