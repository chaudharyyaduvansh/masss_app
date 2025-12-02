import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSession {
  static String appVersion = "1.0.0";
  static String packageName = "ae.ernd.falconforce";
  static String myDeviceName = "Device";
  static String myMobileNumber = "";
  static String myJWBearerToken = "";
  static String myDeviceType = "";
  static String myDeviceUniqueId = "";
  static String myDeviceOSVersion = "";
  static String myDeviceToken = "53635635637637373t37367373673637736";
  static String userToken = "";
  static String myEmail = "";
  static final myDisplayName = ''.obs;
  static String myDepartmentName = '';
  static String myDesignationName = '';
  static String isActiveUser = '';
  static String isActiveUserLabel = '';
  static String profilePic = "";
  static bool darkThemeIsSelected = false;
  static final webThemeDic = <String, dynamic>{}.obs;
  static String myUserId = "";
  static String isLogin = "";
  static String isRestaurant = "0";
  static String ipAddress = "";
  static String myCountry = "";
  static String isOnline = "1";
  static final profilePhoto = "".obs;
  static String myCity = "";
  static String userStatus = "";
  static String emailStatus = "";
  static String shareCode = "";
  static final cartArray = [].obs;
  static String baseUrl = "https://kleotest.kleopos.com";
  static String source = "POS";
  static String hubManager = "hssozi@erpchampions.org";
  static final modeOfPayment = "".obs;
  static final orderSource = "WEB".obs;
  static String type = "Takeaway";
  static int parkOrder = 0;
  static String sid = "";
  static final appDomain = "".obs;
  static String report = "";
  static String kPosId = "";
  static String selectedRestaurant = "";
  static final selectedCustomerList = [].obs;
  static var myTerminalId = 0.obs;
  static var sessionPin = "".obs;
  static var merchantPinEnable = "".obs;
  static var merchantPinSet = "".obs;
  static final isPin = "0".obs;
  static final pairedId = "".obs;
  static final status = "".obs;
  static String domainStatus = "0";
  static final pairedIdMessage = "".obs;
  static final webNewThemeDic = <String, dynamic>{"button_color": "75C4C4"}.obs;


  static const appliedFontRegular = TextStyle(
    fontFamily: 'Urbanist',
    fontWeight: FontWeight.w400,
  );

  static const appliedFontMedium = TextStyle(
    fontFamily: 'Urbanist',
    fontWeight: FontWeight.w500,
  );

  static const appliedFontBoldItalic = TextStyle(
    fontFamily: 'Urbanist',
    fontWeight: FontWeight.w600,
  );

  static const appliedFontBold = TextStyle(
    fontFamily: 'Urbanist',
    fontWeight: FontWeight.w700,
  );

  static const appliedFontBoldInter = TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w700,
  );

  static const appliedFontMediumInter = TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w500,
  );

  static const appliedFontRegularInter = TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
  );

  static const appliedFontSemiBoldInter = TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w600,
  );


  static String authTokenUrl =
      "https://demo-accounts.vivapayments.com"; //"https://accounts.vivapayments.com";//"https://accounts.vivapayments.com";
  static String clientId =
      "uoax6o6llwros26i5qal8g50etczydjn880g8t0dda3y3.apps.vivapayments.com"; //toxuybhomzomrkvugqs5rkm5mk31e756qd66423q3zhv2.apps.vivapayments.com";// 'uoax6o6llwros26i5qal8g50etczydjn880g8t0dda3y3.apps.vivapayments.com';//"toxuybhomzomrkvugqs5rkm5mk31e756qd66423q3zhv2.apps.vivapayments.com";
  static String clientSecret =
      "p2937K444YOOLkFKkoiWm5u7phckDJ"; //"y624mH8P5N27iU1p8AZggpv1X3zQFA";//"WLZ0C0S3W1UVUvV739xsE6y5w6Z86L";
  static String basePaymentUrl =
      "https://demo-api.vivapayments.com"; //"https://api.vivapayments.com";
  static String countryCode = "GB";
  static String requestLang = "en-GB";
  static String customerTrans = "payment description";
  static String checkoutUrl =
      "https://demo.vivapayments.com"; //"https://www.vivapayments.com";//"https://www.vivapayments.com";
  static int sourceCode = 9415; // 8842;//1686;
  static String merchantId =
      "a5fce7d4-a892-45d8-b92d-90fd6777100d"; //"de530f75-a734-4f23-ae1f-56f330cf2272";//"de530f75-a734-4f23-ae1f-56f330cf2272";
  static String isvPercentage = "0.4"; // "WEB 0.4";//"0.4";
  static final totalAmount = 0.0.obs;
  static String appSubDomain = "KleoTest";
  static final newOrderId = "1407250342".obs;
  static String currencyText = "£";

  static bool encryptionEnabled = false;
  static Color themeColor = const Color.fromRGBO(71, 68, 49, 1.0);
  static Map<String, dynamic> myKeychainData = <String, dynamic>{};
  static late SharedPreferences sharedPreferences;
  static String privacyPolicyUrl = 'https://www.kleocloud.com/privacy';
  static String termAndConditionUrl =
      'https://www.kleocloud.com/terms-and-condition';


  static const appliedFontItalic = TextStyle(
    fontFamily: 'ABeeZee',
    fontWeight: FontWeight.w400,
  );
}

enum EnumWebSocketConnectionStatus { notConnected, connecting, connected }
