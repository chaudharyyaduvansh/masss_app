
import 'dart:convert';
import 'dart:math';
import 'package:encrypt/encrypt.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../engine/appsession.dart'; // intl: ^0.19.0




// 1. Map To JSON
// ignore: non_constant_identifier_names
String othersMapToJson(Map<String, dynamic> inputData)
{
  String mBody = jsonEncode(inputData);
  return mBody;
}

// 2. JSON to Map
// ignore: non_constant_identifier_names
Map<String, dynamic> othersJsonToMap(String jsonString)
{
  Map<String, dynamic> dataDic = json.decode(jsonString);
  return dataDic;
}

// 3. JSON to Array List
// ignore: non_constant_identifier_names
List<Map<String, dynamic>> othersJsonToArrayList(String jsonString)
{
  List<Map<String, dynamic>> dataArray = json.decode(jsonString);
  return dataArray;
}

// 4. Hex String to Color code
// ignore: non_constant_identifier_names
Color othersHexToColor(String hexString, {String alphaChannel = 'FF'})
{
  return Color(int.parse(hexString.replaceFirst('#', '0x$alphaChannel')));
}

int othersGetRandomNumberBetween2Number(int maxNumber)
{
  Random random = Random();
  int randomNumber = random.nextInt(maxNumber);
  return randomNumber;
}

double othersGetUniqueRandomNumberBetween2Number()
{
  Random random = Random();
  double randomNumber = random.nextDouble();
  return randomNumber;
}

String othersHexStringToAsciiString(String hexString)
{
  List<String> splitted = [];
  for (int i = 0; i < hexString.length; i = i + 2)
  {
    splitted.add(hexString.substring(i, i + 2));
  }
  String ascii = List.generate(splitted.length,
          (i) => String.fromCharCode(int.parse(splitted[i], radix: 16))).join();
  return ascii;
}

////////////////////////////////////
/// Date and Time Related Methods///
/// ////////////////////////////////

// 8. Get Current time from current Date in hour and minute.

String othersChangedDateFormat(String inputDateString, String inputDateFormat, String outputDateFormat)
{
  if(inputDateString.isNotEmpty)
  {
    DateTime parseDate = DateFormat(inputDateFormat).parse(inputDateString);
    var inputDate = DateTime.parse(parseDate.toString());
    var outputFormat = DateFormat(outputDateFormat);
    var outputDate = outputFormat.format(inputDate);
    return outputDate;
  }
  else{
    return 'Not Available';
  }

}

// 9. Get Current  current Year.
String othersGetCurrentYear()
{
  var inputDate = DateTime.now();
  var outputFormat = DateFormat('yyyy');
  var outputDate = outputFormat.format(inputDate);
  return outputDate;

}
// 10. Get Current  Time in 24 hour format.
String othersGetCurrentTimeIn24HourFormat(){
  var inputDate = DateTime.now();
  var outputFormat = DateFormat('HH:mm:ss');
  var outputDate = outputFormat.format(inputDate);
  return outputDate;
}
// 11. Get Current  Time in 12 hour format.
String othersGetCurrentTimeIn12HourFormat(){
  var inputDate = DateTime.now();
  var outputFormat = DateFormat('hh:mm:ss a');
  var outputDate = outputFormat.format(inputDate);
  return outputDate;
}

// 12. Get Current  Day in name.
String othersGetCurrentDayInName(){
  var inputDate = DateTime.now();
  var outputFormat = DateFormat('EEEEE', 'en_US');
  var outputDate = outputFormat.format(inputDate);
  return outputDate;
}

// 13. Get Current  Day in number.
String othersGetCurrentDayInNumber()
{
  var inputDate = DateTime.now();
  var outputFormat = DateFormat('d');
  var outputDate = outputFormat.format(inputDate);
  return outputDate;
}
// 14. Get Current  Month in name.
String othersGetCurrentMonthInName(){
  var inputDate = DateTime.now();
  var outputFormat = DateFormat('MMMM');
  var outputDate = outputFormat.format(inputDate);
  return outputDate;
}
// 15. Get Current  Month in number.
String othersGetCurrentMonthInNumber(){
  var inputDate = DateTime.now();
  var outputFormat = DateFormat('M');
  var outputDate = outputFormat.format(inputDate);
  return outputDate;
}

// 16. Get Current  week.
String othersGetCurrentDayWeek(){
  var inputDate = DateTime.now();
  var outputFormat = DateFormat('E');
  var outputDate = outputFormat.format(inputDate);
  return outputDate;
}
// 17. Get Current  Hour.
String othersGetCurrentHour(){
  var inputDate = DateTime.now();
  var outputFormat = DateFormat('Hm');
  var outputDate = outputFormat.format(inputDate);
  return outputDate;
}

// 18. Get Current  Date with all component.
String othersGetCurrentDateWithAllComponent(String format){
  //Y-m-d H:i:s //'dd MMMM yyyy h:mm:ss a'
  var inputDate = DateTime.now();
  var outputFormat = DateFormat(format);
  var outputDate = outputFormat.format(inputDate);
  return outputDate;
}

// 19. Get past and future date sepcific no of days.
String othersGetAnyPastOrFutureDate(int numberBeforeToday, bool pastDate)
{
  //dd MMMM yyyy h:mm:ss a
  var currentDate = DateTime.now();
  if(pastDate) {
    var newDate = DateTime(currentDate.year, currentDate.month , currentDate.day - numberBeforeToday);
    var outputFormat = DateFormat('dd MMMM yyyy h:mm:ss a');
    var outputDate = outputFormat.format(newDate);
    return outputDate;
  }
  else{
    var newDate = DateTime(currentDate.year, currentDate.month , currentDate.day + numberBeforeToday);
    var outputFormat = DateFormat('dd MMMM yyyy h:mm:ss a');
    var outputDate = outputFormat.format(newDate);
    return outputDate;
  }

}

// 20. Get date with past and future with specific days.
String othersGetAnyPastOrFutureManualDate(String inputDateString, String inputDateFormat, int numberBeforeToday, bool pastDate)
{
  //dd MMMM yyyy h:mm:ss a
  DateTime parseDate = DateFormat(inputDateFormat).parse(inputDateString);
  var inputDate = DateTime.parse(parseDate.toString());
  if(pastDate) {
    var newDate = DateTime(parseDate.year, parseDate.month , parseDate.day - numberBeforeToday);
    var outputFormat = DateFormat('dd MMMM yyyy h:mm:ss a');
    var outputDate = outputFormat.format(newDate);
    return outputDate;
  }
  else{
    var newDate = DateTime(parseDate.year, parseDate.month , parseDate.day + numberBeforeToday);
    var outputFormat = DateFormat('dd MMMM yyyy h:mm:ss a');
    var outputDate = outputFormat.format(newDate);
    return outputDate;
  }

}

String othersGetCurrentTimeOnlyWithGivenFormat(String timeFormat){
  var inputDate = DateTime.now().toLocal();
  var outputFormat = DateFormat(timeFormat);
  var output = outputFormat.format(inputDate);
  return output.toString();
}

// 20. Get current time in seconds.
String othersGetCurrentDateTimeInMiliSeconds(){
  var inputDate = DateTime.now().microsecondsSinceEpoch;
  var outputDate = inputDate.toString();
  return outputDate;
}

String othersGetCurrentDateTimeInSeconds(){
  var inputDate = DateTime.now().millisecondsSinceEpoch;
  var outputDate = inputDate.toString();
  return outputDate;
}

// 21 get UTC Date Time
String othersGetDateTimeUTC(){
  var inputDate = DateTime.now().toUtc();
  var outputFormat = DateFormat('dd MMMM yyyy h:mm:ss a');
  var outputDate = outputFormat.format(inputDate);
  return outputDate;
}
String othersDaysBetween2Date(String fromString, DateTime to)
{
  DateTime from = DateFormat("yyyy-MM-ddThh:mm:ss.Z").parse(fromString);
  from = DateTime(from.year, from.month, from.day);
  to = DateTime(to.year, to.month, to.day);
  int days = (to.difference(from).inHours / 24).round();
  String numberOfDays = "$days days before";
  if(days<=0){
    numberOfDays = "Today";
  }

  // days before
  return numberOfDays;
}

///check email validation
bool othersValidateEmailID(String emailString)
{
  String emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,4}";
  if(!RegExp(emailRegEx).hasMatch(emailString)) {

    return false;
  }
  else{
    return true;
  }

}

///check number validation
bool othersValidateNumber(String numString)
{
  String numberRegEx = "[0-9]{10}";
  if(!RegExp(numberRegEx).hasMatch(numString)) {

    return false;
  }
  else{
    return true;
  }

}

///check number validation
bool othersValidateAge(String ageString)
{
  String numberRegEx = "[0-9]{2}";
  if(!RegExp(numberRegEx).hasMatch(ageString)) {

    return false;
  }
  else{
    return true;
  }

}

///Default Direct Call Method
Future<void> othersDefaultPhoneDirectCall(String number)
async {
  // await FlutterPhoneDirectCaller.callNumber(number);
}

String shuffleKeyWithSeeds(String key, String seeds) {
  List<int> keyList = utf8.encode(key);
  List<int> seedsList = utf8.encode(seeds);

  String newKey = "";
  int seedsIndex = 0;

  for (int i = 0; i <key.length; i++)
  {
    //Xor each character with the current key character.
    keyList[i] = keyList[i] ^ seedsList[seedsIndex];
    String hexStr = keyList[i].toRadixString(16);
    newKey = "$newKey$hexStr";
    //loop through key.
    seedsIndex++;
    if(seedsIndex == seeds.length)
    {
      seedsIndex = 0;
    }
  }
  if(newKey.length > 64){
    newKey = newKey.substring(0,64);
  }
  return newKey;
}

String othersEncryptionAESForString(String plainText, int isBase64, String encKey, String encIV) {
 /* String encKeyShuffle = shuffleKeyWithSeeds(encKey, AppSession.myDeviceUniqueId);

  final key = KeyEnc.fromBase16(encKeyShuffle);
  final iv = IV.fromBase16(encIV);
  final encrypter = Encrypter(AES(key, mode: AESMode.cbc, padding: 'PKCS7'));

  if(plainText.isNotEmpty) {
    try{
      List<int> list = plainText.codeUnits;
      Uint8List bytesForEncrypt = Uint8List.fromList(list);
      final encryptedByte = encrypter.encryptBytes(bytesForEncrypt,iv: iv);
      if(isBase64==1){
        String base641 = encryptedByte.base64;
        base641 = base641.substring(0, base641.length - 0);
        return encryptedByte.base64;
      }
      else{
        return encryptedByte.base16;
      }
    }
    catch(e)
    {
      return '';
    }
  }
  else{
    return '';
  }*/
  return "";
}

String othersDecryptionAESForString(String encryptedString, int isBase64Input, String encKey, String encIV) {

 /* String encKeyShuffle = shuffleKeyWithSeeds(encKey, AppSession.myDeviceUniqueId);

  final key = KeyEnc.fromBase16(encKeyShuffle);
  final iv = IV.fromBase16(encIV);
  final decrypter = Encrypter(AES(key, mode: AESMode.cbc, padding: 'PKCS7'));//'PKCS7'

 if(encryptedString.isNotEmpty)
  {
    late Encrypted bytesForEncrypt;
    if(isBase64Input == 1){
      bytesForEncrypt = Encrypted.fromBase64(encryptedString);
    }else{
      bytesForEncrypt = Encrypted.fromBase16(encryptedString);
    }
    try{
      final decryptedByte = decrypter.decryptBytes(bytesForEncrypt, iv: iv);
      String plainString = utf8.decode(decryptedByte);//String.fromCharCodes(encryptedByte);
      return plainString;
    }
    catch(e){
      return '';
    }

  }
  else{
    return '';
  }*/
  return "";
}

String othersEncryptionAESForWebSocket(String plainText, int isBase64, String encKey, String encIV) {
  /*String encKeyShuffle = shuffleKeyWithSeeds(encKey, AppSession.commonWebSocketShuffleKey);

  final key = KeyEnc.fromBase16(encKeyShuffle);
  final iv = IV.fromBase16(encIV);
  final encrypter = Encrypter(AES(key, mode: AESMode.cbc, padding: 'PKCS7'));

  if(plainText.isNotEmpty)
  {
    List<int> list = plainText.codeUnits;
    Uint8List bytesForEncrypt = Uint8List.fromList(list);
    try{
      final encryptedByte = encrypter.encryptBytes(bytesForEncrypt,iv: iv);
      if(isBase64==1){
        String base641 = encryptedByte.base64;
        base641 = base641.substring(0, base641.length - 0);
        return encryptedByte.base64;
      }
      else{
        return encryptedByte.base16;
      }
    }
    catch(e)
    {
      return '';
    }
  }
  else{
    return '';
  }*/
  return "";
}

String othersDecryptionAESForWebSocket(String encryptedString, int isBase64Input, String encKey, String encIV) {
  /*String encKeyShuffle = shuffleKeyWithSeeds(encKey, AppSession.commonWebSocketShuffleKey);

  final key = KeyEnc.fromBase16(encKey);
  final iv = IV.fromBase16(encIV);
  final decrypter = Encrypter(AES(key, mode: AESMode.cbc, padding: 'PKCS7'));//'PKCS7'

  if(encryptedString.isNotEmpty)
  {
    late Encrypted bytesForEncrypt;
    if(isBase64Input == 1){
      bytesForEncrypt = Encrypted.fromBase64(encryptedString);
    }else{
      bytesForEncrypt = Encrypted.fromBase16(encryptedString);
    }
    try{
      final decryptedByte = decrypter.decryptBytes(bytesForEncrypt, iv: iv);
      String plainString = utf8.decode(decryptedByte);//String.fromCharCodes(encryptedByte);
      return plainString;
    }
    catch(e)
    {
      return '';
    }

  }
  else{
    return '';
  }*/
  return "";
}

String othersEncryptionAESForBytes(Uint8List playBytes, String encKey, String encIV)
{
 /* final key = KeyEnc.fromBase16(encKey);
  final iv = IV.fromBase16(encIV);
  final encrypter = Encrypter(AES(key, mode: AESMode.cbc, padding: 'PKCS7'));

  final encryptedByte = encrypter.encryptBytes(playBytes,iv: iv);
  return encryptedByte;*/
  return "";
}

String othersDecryptionAESForBytes(Uint8List encryptedBytes, String encKey, String encIV)
{
 /* late Uint8List plainBytes;
  final key = KeyEnc.fromUtf8(encKey);
  final iv = IV.fromUtf8(encIV);
  final decrypter = Encrypter(AES(key, mode: AESMode.cbc, padding: 'PKCS7'));

  final encryptedByte = decrypter.decryptBytes(Encrypted(encryptedBytes) , iv: iv);
  plainBytes = Uint8List. fromList(encryptedByte);
  return plainBytes;*/
  return "";
}

String convertUtcTimeInToLocalTime(String string){
  String utcTimeString = string;
  DateTime utcTime = DateTime.parse(utcTimeString);
  DateTime localTime = utcTime.toLocal();
  String formattedLocalTime = DateFormat('yyyy-MM-dd HH:mm').format(localTime);

  return formattedLocalTime;
}



///Default SMS Send By Mobile


/*///Default SMS Send Email by Mobile
Future<bool> managerActorDefaultEmailSendByMobile(String email, String subject,String body)
async {
  String? encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map((e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
        .join('&');
  }

  final Uri emailUri = Uri(
    scheme: 'mailto',
    path: email,
    query: encodeQueryParameters(
        <String, String>{'subject': subject,'body': body}),
  );
  if(await canLaunch(emailUri.toString())){
    launch(emailUri.toString());
    return true;
  }else
  {
    return false;
    // print("The action is not supported. (No Email App)");
  }
}*/



///Open URl in App
/*Future<void> managerActorOpenUrlInApp(String url)
async {
  if(await canLaunch(url)){
    await launch(
      url,
      forceSafariVC: true,
      forceWebView: true,
      enableJavaScript: true,
      enableDomStorage: true,
      webOnlyWindowName: '_self',
    );
  }
  else {
    print("The action is not supported. (No broser app)");
  }
}*/

///Open Default map app using  address
/*Future<void> managerActorDefaultMapWithAddress(String address)
async {
  final String googleMapsUrl = "http://maps.google.com/?q=$address";
  // final String appleMapsUrl = "http://maps.apple.com/?q=$address";

  if(await canLaunch(googleMapsUrl)){
    await launch(googleMapsUrl);
  }
  // if(await canLaunch(appleMapsUrl)){
  //   await launch(appleMapsUrl);
  // }
  else {
    throw "Could not Launch URL ";

  }
}*/

///Open Default map app using Lat long
/*Future<void> managerActorDefaultMapWithLatAndLong(String lat, String lng)
async {
  final String googleMapsUrl = "http://maps.google.com/maps?q=$lat,$lng";
  // final String appleMapsUrl = "http://maps.apple.com/maps?q=$lat,$lng";

  if(await canLaunch(googleMapsUrl))
  {
    await launch(googleMapsUrl);
  }
  // if(await canLaunch(appleMapsUrl)){
  //   await launch(appleMapsUrl);
  // }
  else {
    throw "Could not Launch URL ";

  }
}*/





