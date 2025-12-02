import 'dart:convert';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart'; //device_info_plus: ^9.0.3
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart'; //flutter_secure_storage: ^8.0.0
import 'package:path_provider/path_provider.dart';
import '../others/others.dart';
import 'appsession.dart';
//path_provider: ^2.1.2

class AppProfile {
  static String folderInInternalMemory ='attachments';
  static String internalMemoryDataInString = '';
  static const storage = FlutterSecureStorage();
  static final DeviceInfoPlugin deviceInfoPlugin =  DeviceInfoPlugin();
  static String directoryPath = "";

  /// Write data in keychain
  static Future<void> saveDataINKeychain() async
  {
    String myKey = 'MySecureKey';
    AppSession.myKeychainData['device_id']=AppSession.myDeviceUniqueId;
    String dataInJsonString = jsonEncode(AppSession.myKeychainData);
    await storage.write(key: myKey, value: dataInJsonString);
  }

  /// Read data from keychain
  static Future<void> readDataFromKeychain() async {
    AppSession.myKeychainData.clear();
    String myKey = 'MySecureKey';
    String? jsonDataString = await storage.read(key: myKey);
    if(jsonDataString.toString().length>10)
    {
      var keyChainReturnData = jsonDecode(jsonDataString!);
      AppSession.myKeychainData.addAll(keyChainReturnData);
      AppSession.myDeviceUniqueId=AppSession.myKeychainData['device_id'];
    }
    localPath();
  }

  static Future<void> getDeviceInfo() async {
    await readDataFromKeychain();

    String deviceName = "";
    String deviceOSVersion="";
    String deviceType="";
    String identifier = "";
    var deviceData = <String, dynamic>{};
    try {
      if (kIsWeb) {
        deviceData = _readWebBrowserInfo(await deviceInfoPlugin.webBrowserInfo);
        deviceType = "3";
        deviceOSVersion = deviceData['browserName'].toString();
        deviceName = deviceData['browserName'].toString();
        identifier = othersGetUniqueRandomNumberBetween2Number().toString();
      }
      else {
        if (Platform.isAndroid) {
          deviceData = _readAndroidBuildData(await deviceInfoPlugin.androidInfo);
          deviceType = "2";
          identifier = deviceData['id'].toString();
          deviceName = deviceData['model'].toString();
          deviceOSVersion = deviceData['version.sdkInt'].toString();

        }
        else  if (Platform.isIOS) {
          deviceData = _readIosDeviceInfo(await deviceInfoPlugin.iosInfo);
          deviceType = "1";
          identifier = deviceData['identifierForVendor'].toString();
          deviceName = deviceData['name'].toString();
          deviceOSVersion = deviceData['systemVersion'].toString();

        }
        else  if (Platform.isLinux) {
          deviceData = _readLinuxDeviceInfo(await deviceInfoPlugin.linuxInfo);
          deviceType = "6";
        }
        else  if (Platform.isWindows) {
          deviceData = _readWindowsDeviceInfo(await deviceInfoPlugin.windowsInfo);
          deviceType = "4";
        }
        else  if (Platform.isMacOS) {
          deviceData = _readMacOsDeviceInfo(await deviceInfoPlugin.macOsInfo);
          deviceType = "5";
        }
        else  if (Platform.isFuchsia) {
          deviceData = {};
          deviceType = "7";
        }
      }

      if(AppSession.myDeviceUniqueId.length<10){
        AppSession.myDeviceUniqueId = identifier;
      }
      AppSession.myDeviceType = deviceType;
      AppSession.myDeviceName = deviceName;
      AppSession.myDeviceOSVersion = deviceOSVersion;
    } on PlatformException {
      deviceData = <String, dynamic>{
        'Error:': 'Failed to get platform version.'
      };
      AppSession.myDeviceUniqueId = "";
      AppSession.myDeviceType = "0";
      AppSession.myDeviceName = "No Name";
      AppSession.myDeviceOSVersion = "No OS Found";
      deviceOSVersion = "0.0";
    }
  }

  static Map<String, dynamic> _readAndroidBuildData(AndroidDeviceInfo build)
  {
    return <String, dynamic>{
      'version.securityPatch': build.version.securityPatch,
      'version.sdkInt': build.version.sdkInt,
      'version.release': build.version.release,
      'version.previewSdkInt': build.version.previewSdkInt,
      'version.incremental': build.version.incremental,
      'version.codename': build.version.codename,
      'version.baseOS': build.version.baseOS,
      'board': build.board,
      'bootloader': build.bootloader,
      'brand': build.brand,
      'device': build.device,
      'display': build.display,
      'fingerprint': build.fingerprint,
      'hardware': build.hardware,
      'host': build.host,
      'id': build.id,
      'manufacturer': build.manufacturer,
      'model': build.model,
      'product': build.product,
      'supported32BitAbis': build.supported32BitAbis,
      'supported64BitAbis': build.supported64BitAbis,
      'supportedAbis': build.supportedAbis,
      'tags': build.tags,
      'type': build.type,
      'isPhysicalDevice': build.isPhysicalDevice,
      'systemFeatures': build.systemFeatures,
      // 'displaySizeInches': ((build.displayMetrics.sizeInches * 10).roundToDouble() / 10),
      // 'displayWidthPixels': build.displayMetrics.widthPx,
      // 'displayWidthInches': build.displayMetrics.widthInches,
      // 'displayHeightPixels': build.displayMetrics.heightPx,
      // 'displayHeightInches': build.displayMetrics.heightInches,
      // 'displayXDpi': build.displayMetrics.xDpi,
      // 'displayYDpi': build.displayMetrics.yDpi,
      // 'serialNumber': build.serialNumber,
    };
  }

  static Map<String, dynamic> _readIosDeviceInfo(IosDeviceInfo data)
  {
    return <String, dynamic>{
      'name': data.name,
      'systemName': data.systemName,
      'systemVersion': data.systemVersion,
      'model': data.model,
      'localizedModel': data.localizedModel,
      'identifierForVendor': data.identifierForVendor,
      'isPhysicalDevice': data.isPhysicalDevice,
      'utsname.sysname:': data.utsname.sysname,
      'utsname.nodename:': data.utsname.nodename,
      'utsname.release:': data.utsname.release,
      'utsname.version:': data.utsname.version,
      'utsname.machine:': data.utsname.machine,
    };
  }

  static Map<String, dynamic> _readLinuxDeviceInfo(LinuxDeviceInfo data)
  {
    return <String, dynamic>{
      'name': data.name,
      'version': data.version,
      'id': data.id,
      'idLike': data.idLike,
      'versionCodename': data.versionCodename,
      'versionId': data.versionId,
      'prettyName': data.prettyName,
      'buildId': data.buildId,
      'variant': data.variant,
      'variantId': data.variantId,
      'machineId': data.machineId,
    };
  }

  static Map<String, dynamic> _readWebBrowserInfo(WebBrowserInfo data)
  {
    return <String, dynamic>{
      'browserName': describeEnum(data.browserName),
      'appCodeName': data.appCodeName,
      'appName': data.appName,
      'appVersion': data.appVersion,
      'deviceMemory': data.deviceMemory,
      'language': data.language,
      'languages': data.languages,
      'platform': data.platform,
      'product': data.product,
      'productSub': data.productSub,
      'userAgent': data.userAgent,
      'vendor': data.vendor,
      'vendorSub': data.vendorSub,
      'hardwareConcurrency': data.hardwareConcurrency,
      'maxTouchPoints': data.maxTouchPoints,
    };
  }

  static Map<String, dynamic> _readMacOsDeviceInfo(MacOsDeviceInfo data)
  {
    return <String, dynamic>{
      'computerName': data.computerName,
      'hostName': data.hostName,
      'arch': data.arch,
      'model': data.model,
      'kernelVersion': data.kernelVersion,
      'majorVersion': data.majorVersion,
      'minorVersion': data.minorVersion,
      'patchVersion': data.patchVersion,
      'osRelease': data.osRelease,
      'activeCPUs': data.activeCPUs,
      'memorySize': data.memorySize,
      'cpuFrequency': data.cpuFrequency,
      'systemGUID': data.systemGUID,
    };
  }

  static Map<String, dynamic> _readWindowsDeviceInfo(WindowsDeviceInfo data)
  {
    return <String, dynamic>{
      'numberOfCores': data.numberOfCores,
      'computerName': data.computerName,
      'systemMemoryInMegabytes': data.systemMemoryInMegabytes,
      'userName': data.userName,
      'majorVersion': data.majorVersion,
      'minorVersion': data.minorVersion,
      'buildNumber': data.buildNumber,
      'platformId': data.platformId,
      'csdVersion': data.csdVersion,
      'servicePackMajor': data.servicePackMajor,
      'servicePackMinor': data.servicePackMinor,
      'suitMask': data.suitMask,
      'productType': data.productType,
      'reserved': data.reserved,
      'buildLab': data.buildLab,
      'buildLabEx': data.buildLabEx,
      'digitalProductId': data.digitalProductId,
      'displayVersion': data.displayVersion,
      'editionId': data.editionId,
      'installDate': data.installDate,
      'productId': data.productId,
      'productName': data.productName,
      'registeredOwner': data.registeredOwner,
      'releaseId': data.releaseId,
      'deviceId': data.deviceId,
    };
  }

  ///This function returns list of countries
  static Future<List> getArrayListFromRawFolder(BuildContext context,String filePath) async
  {
    // raw/country_codes.json' // Raw file path
    String rawData = await DefaultAssetBundle.of(context).loadString(filePath);
    var parsed = json.decode(rawData.toString());
    return parsed;
  }

  static Future<void> localPath() async
  {
    final directory = await getApplicationDocumentsDirectory();
    if (kDebugMode)
    {
      print(directory.path);
    }
    directoryPath = directory.path;
  }

  static saveDataInInternalMemory() {
    Map<String, dynamic> internalMemoryData = <String, dynamic>{};

    internalMemoryData['user_id'] =  AppSession.myUserId.toString();
    internalMemoryData['email'] =  AppSession.myEmail.toString();
    internalMemoryData['display_name'] =  AppSession.myDisplayName.toString();
    internalMemoryData['device_id'] =  AppSession.myDeviceUniqueId.toString();
    internalMemoryData['kpos_id'] =  AppSession.kPosId.toString();
    internalMemoryData['paired_Id'] =  AppSession.pairedId.value.toString();
    internalMemoryData['status'] =  AppSession.status.value.toString();
    internalMemoryData['paired_Id_Message'] =  AppSession.pairedIdMessage.value.toString();

    internalMemoryData['sid'] =  AppSession.sid.toString();
    internalMemoryData["is_login"] = AppSession.isLogin.toString();
    internalMemoryData["is_restaurant"] = AppSession.isRestaurant.toString();
    internalMemoryData["appDomain"] = AppSession.appDomain.toString();
    internalMemoryData["selectedRestorent"] = AppSession.selectedRestaurant.toString();
    internalMemoryData["theme"] = AppSession.webThemeDic;
    internalMemoryData['device_token'] = AppSession.myDeviceToken;
    String jsonString = jsonEncode(internalMemoryData);
    writeDataInFile(jsonString,'settings.txt');
    AppProfile.readDataFromInternalMemory();
  }

  static readDataFromInternalMemory() async {
    getDeviceInfo();
    String fileName = "settings.txt";
    try {
      final directory = await getApplicationDocumentsDirectory();
      final path = directory.path;
      final file = File('$path/$fileName');

      // Read the file
      final contents = await file.readAsString();
      AppProfile.internalMemoryDataInString = contents;
      if(internalMemoryDataInString.isNotEmpty)
      {
        Map<String, dynamic> internalMemoryData = othersJsonToMap(internalMemoryDataInString);
        if(internalMemoryData!=null) {
          AppSession.myUserId = internalMemoryData['user_id'].toString();
          AppSession.myEmail = internalMemoryData['email'].toString();
          AppSession.myDisplayName.value = internalMemoryData['display_name'].toString();
          AppSession.sid = internalMemoryData['sid'].toString();
          AppSession.myDeviceToken = internalMemoryData['device_token'].toString();
          AppSession.myDeviceUniqueId = internalMemoryData['device_id'].toString();
          AppSession.kPosId = internalMemoryData['kpos_id'].toString();
          AppSession.pairedId.value = internalMemoryData['paired_Id'].toString();
          AppSession.status.value = internalMemoryData['status'].toString();
          AppSession.pairedIdMessage.value = internalMemoryData['paired_Id_Message'].toString();


          AppSession.isLogin = internalMemoryData['is_login'].toString();
          AppSession.isRestaurant = internalMemoryData['is_restaurant'].toString();
          AppSession.appDomain.value = internalMemoryData["appDomain"].toString();
          AppSession.selectedRestaurant = internalMemoryData["selectedRestorent"].toString();
          AppSession.webThemeDic.value = internalMemoryData["theme"];
        }
      }
    }
    catch (e)
    {
      if (kDebugMode) {
        print(e)  ;
      }
      return '';
    }
  }


  //// Read Text File From Internal Memory
  static Future<String> readStringFromInternalMemory(String folderName, String fileName ) async {
    String readData = '';

    //Get this App Document Directory
    Directory appDocDir = await getApplicationDocumentsDirectory();
    Directory appDocDirFolder;

    if(folderName.isEmpty){
      appDocDirFolder =  Directory('${appDocDir.path}/');
    }
    else{
      appDocDirFolder =  Directory('${appDocDir.path}/$folderName/');
    }

    if(await appDocDirFolder.exists())
    {
      String filepath = appDocDirFolder.path.toString()+fileName.toString();
      late File ourFile;
      if(await File(filepath).exists()) {
        if (kDebugMode) {
          print("File Already Exist");
        }
        ourFile = File(filepath);try {
          final file = ourFile;

          // Read the file
          final contents = await file.readAsString();
          if (kDebugMode) {
            print(contents);
          }
          readData = contents;
        }
        catch (e) {
          if (kDebugMode) {
            print(e)  ;
          }
        }
      }
      else {
        if (kDebugMode) {
          print("File Not Found");
        }
      }
    }
    return readData;
  }

  //// Read Bytes File From Internal Memory
  static Future<Uint8List> readFileBytesFromInternalMemory(String folderName, String fileName ) async {
    late Uint8List readDataBytes;

    //Get this App Document Directory
    Directory appDocDir = await getApplicationDocumentsDirectory();
    Directory appDocDirFolder;
    if(folderName.isEmpty){
      appDocDirFolder =  Directory('${appDocDir.path}/');
    }
    else{
      appDocDirFolder =  Directory('${appDocDir.path}/$folderName/');
    }
    if(await appDocDirFolder.exists()) {
      String filepath = appDocDirFolder.path.toString()+fileName.toString();
      late File ourFile;
      if(await File(filepath).exists()) {
        if (kDebugMode) {
          print("File Already Exist");
        }
        ourFile = File(filepath);
        try {
          final file =  ourFile;

          // Read the file
          final contents = await file.readAsBytes();
          readDataBytes = contents.buffer.asUint8List();
        } catch (e) {
          if (kDebugMode) {
            print(e)  ;
          }
          // If encountering an error, return 0
        }
      }
      else {
        if (kDebugMode) {
          print("File Not Found");
        }
      }

    }    //get app doc  directory path
    return readDataBytes;
  }

  /// Delete Text File From Internal Memory
  static Future<String> deleteFileFromFolderInternalMemory(String folderName, String fileName ) async {
    String readData = '';

    //Get this App Document Directory
    Directory appDocDir = await getApplicationDocumentsDirectory();
    Directory appDocDirFolder;

    if(folderName.isEmpty){
      appDocDirFolder =  Directory('${appDocDir.path}/');
    }
    else{
      appDocDirFolder =  Directory('${appDocDir.path}/$folderName/');
    }
    if(await appDocDirFolder.exists()) {
      String filepath = appDocDirFolder.path.toString()+fileName.toString();
      if(await File(filepath).exists())
      {
        await File(filepath).delete();
        if (kDebugMode) {
          print("File Deleted");
        }
        readData = 'File Deleted';
      }
      else {
        if (kDebugMode) {
          print("File Not Found");
        }
        readData = 'File Not Found';
      }
    }
    else {
      if (kDebugMode) {
        print("Folder Not Available");
      }//get app doc  directory path
    }
    return readData;
  }

  /// Delete File From Internal Memory if u have full path
  static Future<bool> deleteFileFromFolderWithFullPath(String filepath) async
  {
    bool isFileDelete = false;
    if(await File(filepath).exists())
    {
      await File(filepath).delete();
      if (kDebugMode) {
        print("File Deleted");
      }
      isFileDelete = true;
    }
    else {
      if (kDebugMode) {
        print("File Not Found");
      }
      isFileDelete = false;
    }
    return isFileDelete;

  }

  /// Save Path File Inside Internal Memory
  static saveFilesFromPathInInternalMemory(String folderName, String fileName, String fileUrl) async
  {
    late Uint8List fileDataBytes;
    try{
      fileDataBytes = await File(fileUrl).readAsBytes();
    }
    catch (e){
      if (kDebugMode) {
        print(e);
      }
    }
    final buffer = fileDataBytes.buffer;
    //Get this App Document Directory
    Directory appDocDir = await getApplicationDocumentsDirectory();
    Directory appDocDirFolder;
    if(folderName.isEmpty){
      appDocDirFolder =  Directory('${appDocDir.path}/');
    }
    else{
      appDocDirFolder =  Directory('${appDocDir.path}/$folderName/');
    }

    late String filepath ;
    if(await appDocDirFolder.exists())
    { //if folder already exists return path
      if (kDebugMode) {
        print("Folder Already Exist");
      }
      filepath = appDocDirFolder.path.toString()+fileName.toString();
    }
    else
    {//if folder not exists create folder and then return its path
      Directory appDocDirNewFolder=await appDocDirFolder.create(recursive: true);
      if (kDebugMode) {
        print(appDocDirNewFolder.path);
      }
      filepath = appDocDirNewFolder.path.toString()+fileName.toString();
    }   //get app doc  directory path
    late File ourFile;
    if(await File(filepath).exists())
    {
      if (kDebugMode) {
        print("File Already Exist");
      }
      ourFile = File(filepath);
    }
    else
    {
      ourFile = File(filepath);
      appDocDir.listSync();
    }
    // Write File in byte code
    // ByteData byteData = await rootBundle.load('assets/images/imageload.png');
    // conversion in byte code

    ourFile.writeAsBytes(
        buffer.asUint8List(fileDataBytes.offsetInBytes, fileDataBytes.lengthInBytes));
  }

  static saveFilesFromBytesInInternalMemory(String folderName, String fileName, Uint8List fileDataBytes) async
  {
    final buffer = fileDataBytes.buffer;
    //Get this App Document Directory
    Directory appDocDir = await getApplicationDocumentsDirectory();
    Directory appDocDirFolder;
    if(folderName.isEmpty){
      appDocDirFolder =  Directory('${appDocDir.path}/');
    }
    else{
      appDocDirFolder =  Directory('${appDocDir.path}/$folderName/');
    }

    late String filepath ;
    if(await appDocDirFolder.exists())
    { //if folder already exists return path
      filepath = appDocDirFolder.path.toString()+fileName.toString();
      if (kDebugMode) {
        print("Folder Already Exist: $filepath");
      }

    }
    else
    {//if folder not exists create folder and then return its path
      Directory appDocDirNewFolder=await appDocDirFolder.create(recursive: true);
      if (kDebugMode) {
        print(appDocDirNewFolder.path);
      }
      filepath = appDocDirNewFolder.path.toString()+fileName.toString();
    }   //get app doc  directory path
    late File ourFile;
    if(await File(filepath).exists())
    {
      if (kDebugMode) {
        print("File Already Exist");
      }
      ourFile = File(filepath);
    }
    else
    {
      ourFile = File(filepath);
      appDocDir.listSync();
    }
// Write File in byte code
    // ByteData byteData = await rootBundle.load('assets/images/imageload.png');
    // conversion in byte code

    ourFile.writeAsBytes(
        buffer.asUint8List(fileDataBytes.offsetInBytes, fileDataBytes.lengthInBytes));
  }

  /// Read Byte File Inside Internal Memory
  static Future<File> getLocalFile(String folderName, String filename) async
  {
    String dir = (await getApplicationDocumentsDirectory()).path;
    File f = File('$dir/$folderName/$filename');
    f.readAsBytesSync();
    return f;
  }

  static Future<String> moveFileFromFolderInternalMemory(String sourceFolderName, String destinationFolderName, String fileName ) async
  {

    String readData = '';

    //Get this App Document Directory
    Directory appDocDir = await getApplicationDocumentsDirectory();
    Directory appDocDirFolder;

    Directory desDocFolder;
    desDocFolder =  Directory('${appDocDir.path}/$destinationFolderName/');
    String destFilepath = desDocFolder.path.toString();

    if(sourceFolderName.isEmpty)
    {
      appDocDirFolder =  Directory('${appDocDir.path}/');
    }
    else{
      appDocDirFolder =  Directory('${appDocDir.path}/$sourceFolderName/');
    }

    if(await appDocDirFolder.exists())
    { //if folder already exists return path

      String sourceFilepath = appDocDirFolder.path.toString()+fileName;
      if(await File(sourceFilepath).exists())
      {

        var file = File(sourceFilepath);
        file.copy('$destFilepath/$fileName');
        await File(sourceFilepath).delete();

        if (kDebugMode) {
          print("File Move Successfully");
        }
        readData = 'File Move Successfully';

      }
      else {
        if (kDebugMode) {
          print("File Not Found");
        }
        readData = 'File Not Found';
      }


    }
    else {
      if (kDebugMode) {
        print("Folder Not Available");
      }//get app doc  directory path
    }
    return readData;
  }

  static Future<String> copyFileFromFolderInternalMemory(String sourceFolderName, String destinationFolderName, String fileName ) async
  {

    String readData = '';
    //Get this App Document Directory
    Directory appDocDir = await getApplicationDocumentsDirectory();
    Directory appDocDirFolder;

    Directory desDocFolder;
    desDocFolder =  Directory('${appDocDir.path}/$destinationFolderName/');
    String destFilepath = desDocFolder.path.toString();

    if(sourceFolderName.isEmpty){
      appDocDirFolder =  Directory('${appDocDir.path}/');
    }
    else{
      appDocDirFolder =  Directory('${appDocDir.path}/$sourceFolderName/');
    }

    if(await appDocDirFolder.exists())
    { //if folder already exists return path

      String sourceFilepath = appDocDirFolder.path.toString()+fileName;
      if(await File(sourceFilepath).exists())
      {
        var file = File(sourceFilepath);
        file.copy('$destFilepath/$fileName');

        if (kDebugMode) {
          print("File Copied");
        }
        readData = 'File Copied';
      }
      else {
        if (kDebugMode) {
          print("File Not Found");
        }
        readData = 'File Not Found';
      }
    }
    else {
      if (kDebugMode) {
        print("Folder Not Available");
      }//get app doc  directory path
    }
    return readData;
  }

/*
  static Future<File> createZipOfFiles(List<PickedFile> filepathArray)
  async {
    List<File> files = [];
    const dataFilesBaseDirectoryName = "uploadImageFolder";
    for(PickedFile file in filepathArray)
    {
      files.add(File(file.path));
    }
    final storeDir = Directory("${Directory.systemTemp.path}${"/$dataFilesBaseDirectoryName"}");

    if (storeDir.existsSync())
    {
      storeDir.deleteSync(recursive: true);
    }
    storeDir.createSync();
    final filesArray = <File>[];
    for (int i=0; i<files.length;i++)
    {
      var ms = (DateTime.now()).millisecondsSinceEpoch;
      var currentTimeInSecond = (ms / 1000).round();

      String fileName = '$currentTimeInSecond$i.jpg';

      final file = File("${storeDir.path}/$fileName");
      files[i].copy("${storeDir.path}/$fileName");
      filesArray.add(file);
    }

    String zipFileName = 'uploadZipFiles.zip';
    final zipFilePath = "${Directory.systemTemp.path}/$zipFileName";
    final zipFile = File(zipFilePath);

    if (zipFile.existsSync()) {
      if (kDebugMode) {
        print("Deleting existing zip file: ${zipFile.path}");
      }
      zipFile.deleteSync();
    }

    if (kDebugMode) {
      print("Writing files to zip file: ${zipFile.path}");
    }

    try {
      await ZipFile.createFromFiles(
          sourceDir: storeDir,
          files: filesArray,
          zipFile: zipFile,
          includeBaseDirectory: true);
    } on PlatformException
    catch (e)
    {
      if (kDebugMode)
      {
        print(e);
      }
    }

    return zipFile;
  }*/

  static Future<List> fetchArrayFromAssetsJsonFile(String jsonFileName) async {
    String jsonStringValues =  await rootBundle.loadString('assets/json/$jsonFileName');
    List mappedArray = jsonDecode(jsonStringValues);
    return mappedArray;
  }

  static Future<Map<String,dynamic> > fetchMapFromAssetsJsonFile(String jsonFileName) async {
    String jsonStringValues =  await rootBundle.loadString('assets/json/$jsonFileName');
    Map<String,dynamic> map = jsonDecode(jsonStringValues);
    return map;
  }

  static Future<List> fetchArrayFromAnyJsonFile(String filePath) async {
    File jsonFile = await File(filePath);
    String jsonStringValues = await jsonFile.readAsString();
    List mappedArray = jsonDecode(jsonStringValues);
    return mappedArray;
  }

  static Future<Map<String,dynamic> > fetchMapFromAnyJsonFile(String filePath) async
  {
    File jsonFile = await File(filePath);
    String jsonStringValues = await jsonFile.readAsString();
    Map<String,dynamic> map = jsonDecode(jsonStringValues);
    return map;
  }

  static Future<String> get _localPath async
  {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  static Future<File> writeDataInFile(String dataInString, String fileName) async
  {
    final path = await _localPath;
    final file = File('$path/$fileName');
    // Write the file
    return file.writeAsString(dataInString);
  }

  static Future<File> writeDataInFileWithDirectory(String dataInString, String fileName,String folderName) async
  {
    final path = await _localPath;
    final file =  File("$path/$folderName/$fileName");
    if (kDebugMode) {
      print("filepath:----- $path/$folderName/$fileName");
    }
    // Write the file
    return file.writeAsString(dataInString);
  }

  static Future readDataFromFile(String fileName) async
  {
    try {
      final path = await _localPath;
      final file = File('$path/$fileName');

      // Read the file
      final contents = await file.readAsString();
      AppProfile.internalMemoryDataInString = contents;
      AppProfile.readDataFromInternalMemory();
    }
    catch (e)
    {
      // If encountering an error, return 0
      return '';
    }
  }

  static Future<List> listOfFilesInGivenDirectory(String folderName) async
  {
    final path = await _localPath;
    List files = Directory("$path/$folderName/").listSync();  //use your folder name insted of resume.
    return files;
  }

}




