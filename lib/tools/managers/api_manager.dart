import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:maasss_app/tools/managers/progress_manager.dart';
import '../engine/appprofile.dart';
import '../engine/appsession.dart';
import '../others/others.dart';


class ApiManager extends GetConnect {
  //static const String BASE_URL_TEST = "https://grillerorder.kleopos.com/api/method/";//'http://24.199.68.218/api/v1';//'http://192.168.100.57:8081/api/'; //lcoal url
  //static const String BASE_URL_TEST = "https://kleotestnode.kleopos.com/apis/kleotest/";

  static const String BASE_URL_STAGE = 'https://'; //stage url//Live url
  static late final String BASE_URL_LIVE = "https://${AppSession.appDomain.value}/api/method/"; //Live url

  static  String BASE_URL_APPLY=  BASE_URL_LIVE;
  late final GetConnect getConnect = Get.put(GetConnect());

  void init() async {
    Get.put <GetConnect> (GetConnect()); //initializing GetConnect
  }

  Future < dynamic > apiByGet(String apiURL, String apiName) async {
    apiURL = "$BASE_URL_APPLY$apiURL";

    if (kDebugMode) {
      print("Request API_NAME: $apiName");
      print("Request API_URL: $apiURL");
    }

    /* Map<String,String> headers = {
      "Access-Control-Allow-Origin": "*", // Required for CORS support to work
      "Access-Control-Allow-Credentials": "true", // Required for cookies, authorization headers with HTTPS
      "Access-Control-Allow-Headers": "Origin,Content-Type,X-Amz-Date,Authorization,X-Api-Key,X-Amz-Security-Token,locale",
      "Access-Control-Allow-Methods": "POST, OPTIONS"
    };*/
    /*final headers = {
      "Accept": "application/json",
      'Authorization': 'Bearer ${AppSession.myJWBearerToken}',
      'Device-Id': AppSession.myDeviceUniqueId,
      "content-type": "application/json"
    };*/
    final headers = {
      "Access-Control-Allow-Origin": "*",
      'Content-Type': 'application/json',
      'Accept': '*/*'
    };

    Response response = await getConnect.get(apiURL,headers: headers);

    if (kDebugMode)
    {
      print("Response API_NAME: $apiName");
      print("Response Data: ${response.body}");
    }
    if (response.statusCode == 200) {
      return response.body;
    }
    else {
      return <String,dynamic>{};
    }
  }
  Future<dynamic> apiByPostByForm(Map<String,dynamic> data, String apiURL, String apiName) async
  {
    apiURL = "$BASE_URL_APPLY$apiURL";

    if (kDebugMode) {
      print("Request API_NAME: $apiName");
      print("Request API_URL: $apiURL");
      print("Request API_DATA: $data");
    }

    FormData formData = FormData(data);
    Response response = await getConnect.post(apiURL, formData);

    if (kDebugMode) {
      print("Response API_NAME: $apiName");
      print("Response Status Code: ${response.statusCode} Status: ${response.statusText}");
      print("Response Data: ${response.body}");
    }
    if (response.statusCode == 200) {
      return response.body;
    } else {
      return <String,dynamic>{};
    }
  }

  Future<dynamic> apiPostByDynamicSendOrder(dynamic data, String apiURL, String apiName, bool isJson, String eneKey, String encIV) async {
    apiURL = "https://kleotest.kleopos.com/api/method/$apiURL";;
//"content-type": "application/x-protobuf",
    String requestJsonString = "";
/* final headers = {
"Accept": "application/json",
'Authorization': 'Bearer ${AppSession.myJWBearerToken}',
'Device-Id': AppSession.myDeviceUniqueId,
"content-type": "application/json"
};
data['date_time'] = othersGetCurrentDateWithAllComponent('yyyy-MM-dd HH:mm:ss');
data['api'] = apiName;*/
    Map<String,dynamic> finalDic = <String,dynamic>{};
    finalDic['data'] = data;
    finalDic['date_time'] = othersGetCurrentDateWithAllComponent('yyyy-MM-dd HH:mm:ss');
    finalDic['api'] = apiName;
    if(isJson==true){
      requestJsonString = othersMapToJson(finalDic);
    }
    if (kDebugMode) {
      print("Request API_NAME: $apiName");
      print("Request API_URL: $apiURL");
      print("Request API_DATA: $requestJsonString");
    }

    if(AppSession.encryptionEnabled==true)
    {
      String encData = othersEncryptionAESForString(requestJsonString, 1,eneKey, encIV);
      Map<String,dynamic> finalJson = <String,dynamic>{};
      finalJson['data'] = encData;
      requestJsonString = othersMapToJson(finalJson);
    }

    Response response = await getConnect.post(apiURL, requestJsonString, contentType: "application/json");
    if (kDebugMode)
    {
      print("Response API_NAME: $apiName");
      print("Response Status Code: ${response.statusCode} Status: ${response.statusText}");
    }

    if (response.statusCode == 200) {
      String responseString = response.bodyString.toString();
      if(AppSession.encryptionEnabled==true)
      {
        String decData = othersDecryptionAESForString(responseString, 1,eneKey, encIV);
        responseString = decData;
        if(decData.length<=10){
          Map<String,dynamic> noDataFoundResponse = <String,dynamic>{};
          noDataFoundResponse['message'] = response.statusText;
          noDataFoundResponse['status'] = 2000;
          logoutBecauseOfApiDecryptionFailed(); // failed data encryption
          return noDataFoundResponse;
        }
      }
      if (kDebugMode) {
        print("decData --- $responseString");
      }
      return json.decode(responseString);
    }
    else {
      Map<String,dynamic> errorResponse = <String,dynamic>{};
      errorResponse['message'] = response.statusText;
      errorResponse['status'] = 201;
      return errorResponse;
    }
  }

  Future<dynamic> apiPostByJson(Map data, String apiURL, String apiName) async
  {
    /// Append base url with api url.
    if(!apiURL.contains('https://')){
      apiURL = "$BASE_URL_APPLY$apiURL";
    }



    final headers =
    {
      "cookie": "full_name= ${AppSession.myDisplayName}; sid=${AppSession.sid}; system_user=yes; user_id=${AppSession.myEmail}; user_image= "

    };
    /// Add api and datetime in map
    Map finalMap = data;
    finalMap['api']=apiName;
    finalMap['date_time']=DateTime.now().toString();

    // Convert Dic to JSON
    String jsonString = jsonEncode(finalMap);

    if (kDebugMode)
    {
      print("Request API_NAME: $apiName");
      print("Request API_URL: $apiURL");
      print("Request Data: $jsonString");
    }
    Response response = await getConnect.post(apiURL, jsonString,headers: headers);

    if (kDebugMode)
    {
      print("requestData: $jsonString");
      print("Response Data: ${response.body}");
      print("Response Error: ${response.statusCode}");
    }
    /// Response handle
    if (response.statusCode == 200) {
      return response.body;
    } else {
      return <String,dynamic>{};
    }
  }
  Future<dynamic> apiPostByDynamic(dynamic data, String apiURL, String apiName, bool isJson, String eneKey, String encIV) async {
    apiURL = "$BASE_URL_APPLY$apiURL";
    //"content-type": "application/x-protobuf",
    String requestJsonString = "";
    final headers = {
      "Accept": "application/json",
      'Authorization': 'Bearer ${AppSession.myJWBearerToken}',
      'Device-Id': AppSession.myDeviceUniqueId,
      "content-type": "application/json"
    };
    Map<String,dynamic> finalDic = <String,dynamic>{};
    finalDic['data'] = data;
    finalDic['date_time'] = othersGetCurrentDateWithAllComponent('yyyy-MM-dd HH:mm:ss');
    finalDic['api'] = apiName;
    if(isJson==true){
      requestJsonString = othersMapToJson(finalDic);
    }



    if(AppSession.encryptionEnabled==true)
    {
      String encData = othersEncryptionAESForString(requestJsonString, 1,eneKey, encIV);
      Map<String,dynamic> finalJson = <String,dynamic>{};
      finalJson['data'] = encData;
      requestJsonString = othersMapToJson(finalJson);
    }
    if (kDebugMode) {
      print("Request API_NAME: $apiName");
      print("Request API_URL: $apiURL");
      print("Request API_DATA: $requestJsonString");
    }

    Response response = await getConnect.post(apiURL, requestJsonString, headers: headers,contentType: "application/json");
    if (kDebugMode)
    {
      print("Response API_NAME: $apiName");
      print("Response Status Code: ${response.statusCode} Status: ${response.statusText}");
    }

    if (response.statusCode == 200) {
      String responseString =  response.bodyString.toString();
      if(AppSession.encryptionEnabled==true)
      {
        String decData = othersDecryptionAESForString(responseString, 1,eneKey, encIV);
        responseString = decData;
        if(decData.length<=10){
          Map<String,dynamic> noDataFoundResponse = <String,dynamic>{};
          noDataFoundResponse['message'] = response.statusText;
          noDataFoundResponse['status'] = 2000;
          logoutBecauseOfApiDecryptionFailed(); // failed data encryption
          return noDataFoundResponse;
        }
      }
      if (kDebugMode) {
        print("decData --- $responseString");
      }
      return json.decode(responseString);
    }
    else {
      Map<String,dynamic> errorResponse = <String,dynamic>{};
      errorResponse['message'] = response.statusText;
      errorResponse['status'] = 201;
      return errorResponse;
    }
  }
  Future<dynamic> apiPostByDynamic1(dynamic data, String apiURL, String apiName, bool isJson, String eneKey, String encIV) async {
    apiURL = "$BASE_URL_APPLY$apiURL";
    //"content-type": "application/x-protobuf",
    String requestJsonString = "";
    final headers = {
      "Accept": "application/json",
      'Authorization': 'Bearer ${AppSession.myJWBearerToken}',
      'Device-Id': AppSession.myDeviceUniqueId,
      "content-type": "application/json"
    };
    data['date_time'] = DateTime.now().toString();
    data['api'] = apiName;
    if(isJson==true){
      requestJsonString = othersMapToJson(data);
    }
    if (kDebugMode) {
      print("Request API_NAME: $apiName");
      print("Request API_URL: $apiURL");
      print("Request API_DATA: $data");
    }

    if(AppSession.encryptionEnabled==true)
    {
      String encData = othersEncryptionAESForString(requestJsonString, 1,eneKey, encIV);
      Map<String,dynamic> finalJson = <String,dynamic>{};
      finalJson['data'] = encData;
      requestJsonString = othersMapToJson(finalJson);
    }

    Response response = await getConnect.post(apiURL, requestJsonString, headers: headers,contentType: "application/json");
    if (kDebugMode)
    {
      print("Response API_NAME: $apiName");
      print("Response Status Code: ${response.statusCode} Status: ${response.statusText}");
    }

    if (response.statusCode == 200) {
      String responseString =  response.bodyString.toString();
      if(AppSession.encryptionEnabled==true)
      {
        String decData = othersDecryptionAESForString(responseString, 1,eneKey, encIV);
        responseString = decData;
        if(decData.length<=10){
          Map<String,dynamic> noDataFoundResponse = <String,dynamic>{};
          noDataFoundResponse['message'] = response.statusText;
          noDataFoundResponse['status'] = 2000;
          logoutBecauseOfApiDecryptionFailed(); // failed data encryption
          return noDataFoundResponse;
        }
      }
      if (kDebugMode) {
        print("decData --- $responseString");
      }
      return json.decode(responseString);
    }
    else {
      Map<String,dynamic> errorResponse = <String,dynamic>{};
      errorResponse['message'] = response.statusText;
      errorResponse['status'] = 201;
      return errorResponse;
    }
  }

  Future<dynamic> apiByMultipartByGetx(Map<String,dynamic> data, String apiURL, String apiName, String filepath, String filename, String fileType) async {
    apiURL = "$BASE_URL_APPLY$apiURL";

    if(filepath.isNotEmpty) {
      final fileData = await File(filepath).readAsBytes();
      data['file'] = MultipartFile(fileData, filename: filename);
    }
    FormData formData = FormData(data);
    Response response = await getConnect.post(apiURL, formData);
    if (kDebugMode) {
      print("Response API_NAME: $apiName");
      print("Response Status Code: ${response.statusCode} Status: ${response.statusText}");
      print("Response Data: ${response.body}");
    }
    if (response.statusCode == 200) {
      return response.body;
    }
    else {
      return <String,dynamic>{};
    }
  }

  Future<dynamic> apiByMultipartWithHeader(Map<String,dynamic> data, String apiURL, String apiName, String filepath, String filename, bool isJson, String eneKey, String encIV) async {
    apiURL = "$BASE_URL_APPLY$apiURL";
    String requestJsonString = "";
    var request = http.MultipartRequest(
        "POST", Uri.parse(apiURL));

    final fileData = await File(filepath).readAsBytes();

    request.headers["Accept"] = "application/json";
    request.headers["Authorization"] = 'Bearer ${AppSession.myJWBearerToken}';
    request.headers["Device-Id"] = AppSession.myDeviceUniqueId;
    request.headers["content-type"] = "application/json";

    data['date_time'] = othersGetCurrentDateWithAllComponent('yyyy-MM-dd HH:mm:ss');
    data['api'] = apiName;

    if(isJson==true){
      requestJsonString = othersMapToJson(data);
    }
    if (kDebugMode) {
      print("Request API_NAME: $apiName");
      print("Request API_URL: $apiURL");
      print("Request API_DATA: $requestJsonString");
    }
    Map<String,dynamic> finalData = <String,dynamic>{};
    if(AppSession.encryptionEnabled==true)
    {
      String encData = othersEncryptionAESForString(requestJsonString, 1,eneKey, encIV);
      finalData['data'] = encData;
    }
    else{
      finalData['data'] = data;
    }

    for (dynamic key in finalData.keys)
    {
      request.fields[key] = finalData[key].toString();
    }
    if(filepath.isEmpty)
    {
      request.files.add(http.MultipartFile.fromBytes(filename, fileData));
    }
    else {
      request.files.add(await http.MultipartFile.fromPath(filename, filepath));
    }
    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (kDebugMode) {
      print("Response API_NAME: $apiName");
      print("Response API_URL: ${response.body}");
    }
    if (response.statusCode == 200)
    {
      String responseString =  response.body.toString();
      if(AppSession.encryptionEnabled==true)
      {
        String decData = othersDecryptionAESForString(responseString, 1,eneKey, encIV);
        responseString = decData;
        if(decData.length<=10){
          Map<String,dynamic> noDataFoundResponse = <String,dynamic>{};
          noDataFoundResponse['message'] = response.statusCode;
          noDataFoundResponse['status'] = 2000;
          logoutBecauseOfApiDecryptionFailed(); // failed data encryption
          return noDataFoundResponse;
        }
      }
      if (kDebugMode) {
        print("decData --- $responseString");
      }
      return json.decode(responseString);
    }
    else {
      Map<String,dynamic> errorResponse = <String,dynamic>{};
      errorResponse['message'] = response.statusCode;
      errorResponse['status'] = 201;
      return errorResponse;
    }
  }

  // for this you need to import http dependency
  apiHandleHTTPClientByPost(dynamic data, String url, String apiName, String sendTo ) async {
    url = "$BASE_URL_APPLY$url";

    if (kDebugMode)
    {
      print("Request API_NAME: $apiName");
      print("Request API_URL: $url");
      print("Request API_DATA: $data");
    }

    //"content-type": "application/x-protobuf",
    final headers = {
      "Accept": "application/json",
      'Authorization': 'Bearer ${AppSession.myJWBearerToken}',
      'Device-Id': AppSession.myDeviceUniqueId,
      "content-type": "application/json"
    };
    //var mBody = jsonEncode(data);
    final response = await http.post(Uri.parse(url), headers:
    headers, body:data);

    if (kDebugMode)
    {
      print("Response API_NAME: $apiName");
      print("Response Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");
    }
    if (response.statusCode == 200)
    {
      final String responseBody = response.body;
      if (kDebugMode) {
        print(response.body);
      }
    }
    else
    {
      // response error handler
    }
  }

  Future<dynamic> apiByMultipart(Map<String,dynamic> data, String apiURL, String apiName, String filepath, String filename, String fileType,String filenameApi) async {
    data['api']=apiName;
    data['date_time']=DateTime.now().toString();
    apiURL = "$BASE_URL_APPLY$apiURL";

    if (kDebugMode) {
      print("Request API_NAME: $apiName");
      print("Request API_URL: $apiURL");
      print("Request API_DATA: $data");
    }

    final headers = {
      "device_id":  AppSession.myDeviceUniqueId,
    };

    if(filepath.isNotEmpty){
      final fileData = await File(filepath).readAsBytes();
      data[filenameApi] = MultipartFile(fileData, filename: filename);
    }

    FormData formData = FormData(data);
    Response response = await getConnect.post(apiURL, formData,headers: headers);
    if (kDebugMode) {
      print("Response API_NAME: $apiName");
      print("Response API_URL: ${response.body}");
    }
    if (response.statusCode == 200)
    {
      return response.body;
    }
    else {
      ProgressManager.snackBarMessage("Alert", "Something went wrong, Please try again.");
      return <String,dynamic>{};
    }
  }

  static logoutBecauseOfApiDecryptionFailed() {
    AppSession.userToken = "";
    AppSession.myEmail = "";
    AppSession.myMobileNumber = "";
    AppSession.myDisplayName.value = "";
    AppSession.isActiveUser = "";
    AppSession.isActiveUserLabel = "";
    AppSession.myJWBearerToken = "";
    AppSession.profilePic = "";
    AppSession.myDepartmentName = "";
    AppSession.myDesignationName = "";
    AppProfile.saveDataInInternalMemory();
    // Get.offAll(LoginView());
  }
}
