import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../engine/appsession.dart';
import '../others/others.dart';
//import 'package:web_socket_channel/web_socket_channel.dart';


enum EnumSocketConnection
{
  NOTCONNECTED,
  CONNECTING,
  CONNECTED
}

enum EnumConnectedServer
{
  REGISTER_SERVER,
  MESSAGE_SERVER
}

class InterfaceForSocketActivity
{
  void readDataFromSocket(){}
  void socketConnectionStatus(EnumSocketConnection enumSocketConnection, Map<String, dynamic> readData){}
}

class InterfaceForWebSocketActivity
{
  void responseFromWebSocket(dynamic responseData){}
}

class SocketManager extends GetConnect
{
  static String KShuffleString = "auy8888&*^jhJHh^(!fr#&@*(!FDJKLK@*MHGGdd#@(*";
  static String hostAddress = "xyz";
  static int portNumber = 7000;
  static int lengthPacketOfRandomizationBytes = 16;
  static int lengthPacketSize = 2;

  late Socket socketObject;
  List<int> randomBytesForShuffle = [];
  List<int> socketDataQueue = [];
  int socketDataQueueLength = 0;

  EnumSocketConnection enumSocketConnection = EnumSocketConnection.NOTCONNECTED;
  EnumConnectedServer enumConnectedServer = EnumConnectedServer.REGISTER_SERVER;
  InterfaceForSocketActivity interfaceForSocketActivity = InterfaceForSocketActivity();

  Future<void> connectWithSocket() async
  {
    try{

      enumSocketConnection = EnumSocketConnection.CONNECTING;
      socketObject = await Socket.connect(hostAddress, portNumber);

      if (kDebugMode)
      {
        socketDataQueue.clear();
        socketDataQueueLength = 0;
        print('connected');
        enumSocketConnection = EnumSocketConnection.CONNECTED;
      }

      List<int> tempDataToProcess = [];
      /// listen to the received data event stream
      socketObject.listen((List<int> event)
      {
        /// Socket Received Data Append
        socketDataQueue.addAll(event);
        socketDataQueueLength = socketDataQueueLength+event.length;

        /// Data to process
        int lengthToProcess = socketDataQueueLength;
        while(lengthToProcess>0)
        {
          tempDataToProcess.addAll(socketDataQueue);
          /// Data pass to process
          int processedLen =  handleAllIncomingDataFromSocket(tempDataToProcess,lengthToProcess);
          if(processedLen>0)
          {
            processedLen = processedLen + lengthPacketOfRandomizationBytes + lengthPacketSize;
            if(processedLen>0)
            {
              lengthToProcess = lengthToProcess - processedLen;
              socketDataQueueLength = lengthToProcess;
            }
          }
          else if(processedLen==-2)
          {

          }
        }

        if (kDebugMode) {
          print(event);
        }
      });

      // send hello
      //socketObject.add(utf8.encode('hello'));

      // wait 5 seconds
      //await Future.delayed(Duration(seconds: 5));

      // .. and close the socket
      //socketObject.close();
    }
    catch(e)
    {
      if (kDebugMode)
      {
        print('Error: $e');
      }
    }
  }

  void writeDataOnSocket(List<int> inputData)
  {
    try{
      socketObject.write(inputData);
    }
    catch(e){
      if (kDebugMode) {
        print('Error: $e');
      }
    }
  }

  Future<void> closeSocket()
  async {
    try{
      await socketObject.close();
    }
    catch(e){
      if (kDebugMode) {
        print('Error: $e');
      }
    }
  }

  /// ////////////////////// ////
  /// Data processing method list
  /// ////////////////////// ////

  int handleAllIncomingDataFromSocket(List<int> buffer, int len)
  {
    /// Exclude random bytes for using shuffling (16 bytes).
    if(len<lengthPacketOfRandomizationBytes){
      return -1;
    }

    /// remove shuffle ke from data and shuffle
    //List<int> processData = SecurityManager.excludeRandomBytesAndShuffle(buffer, buffer.length, lengthPacketOfRandomizationBytes);

    /// Remove 2 bytes which is length of data
    //List<int> dataWithoutLen = SecurityManager.excludeBytesByLength(processData, processData.length, lengthPacketSize);

   /* if (kDebugMode) {
      print(String.fromCharCodes(dataWithoutLen).toString());
    }

    /// Lets pass to interface and process to UI
    if(String.fromCharCodes(dataWithoutLen).toString().contains("CONNECT"))
    {
      String  responseString = String.fromCharCodes(dataWithoutLen);
      List responseArray1 = responseString.split(' ');
      List responseArray = responseArray1[1].toString().split(':');

      if(responseArray.length>2)
      {

        /// flag for success failure
        int isSuccess = int.parse(responseArray[0].toString());

        /// my public ip
        String publicIp = responseArray[1].toString();

        /// register server or message server
        int connectedServer = int.parse(responseArray[2].toString());

        if(isSuccess==1)
        {
          Map<String,dynamic> receivedData = <String,dynamic>{};
          receivedData["public_ip"] = publicIp;
          if(connectedServer==0){
            enumConnectedServer = EnumConnectedServer.REGISTER_SERVER;
          }else{
            enumConnectedServer = EnumConnectedServer.MESSAGE_SERVER;
          }
          receivedData["connected_server"] = enumConnectedServer;
          interfaceForSocketActivity.socketConnectionStatus(enumSocketConnection, receivedData);
        }else{

        }

      }

    }
    else{

    }*/
    return len;
  }

}

class WebSocketManager extends GetConnect {
  //late WebSocketChannel channel;
  InterfaceForWebSocketActivity interfaceForWebSocketActivity = InterfaceForWebSocketActivity();

  connectWithWebSocket() async {
   /* final wsUrl = Uri.parse('wss://overtmeet.com:4000'); // Test Server
    //final wsUrl = Uri.parse('ws://24.199.68.218:4000'); // Live Server

    channel = WebSocketChannel.connect(wsUrl);
    EnumWebSocketConnectionStatus.connecting;
    await channel.ready;
    channel.stream.listen((responseData) {
      handleAllResponse(responseData);
    });*/
  }

  void sendDataOnWebSocket(Map<String,dynamic> data,int command)
  {
    /*data['command'] = command;
    data['datetime'] = othersGetCurrentDateWithAllComponent('yyyy-MM-dd HH:mm:ss');
    String requestJsonString = othersMapToJson(data);
    if (kDebugMode)
    {
      print("Request inner data: $requestJsonString");
    }
    late String encData;
    if(AppSession.encryptionEnabled==true)
    {
      if(command==Commands.userVerifyRequest){
        try
        {
          encData = othersEncryptionAESForWebSocket(requestJsonString, 1,AppSession.commonEncKey, AppSession.commonEncVI);
          Map<String,dynamic> sendData = <String,dynamic>{};
          sendData['data'] = encData;
          sendData['to_verify'] = true;
          String sendJsonString = othersMapToJson(sendData);
          if (kDebugMode)
          {
            print("Request data: $sendJsonString");
          }
          channel.sink.add(sendJsonString);
        }
        catch(e){
          if (kDebugMode) {
            print("Socket Writing Error: $e");
          }
        }
      }else{
        try
        {
          encData = othersEncryptionAESForString(requestJsonString, 1,AppSession.tempEncKey, AppSession.tempEncIV);
          Map<String,dynamic> sendData = <String,dynamic>{};
          sendData['data'] = encData;
          sendData['device_id'] = AppSession.myDeviceUniqueId;
          String sendJsonString = othersMapToJson(sendData);
          if (kDebugMode)
          {
            print("Request data: $sendJsonString");
          }
          channel.sink.add(sendJsonString);
        }
        catch(e){
          if (kDebugMode) {
            print("Socket Writing Error: $e");
          }
        }
      }
      //Map<String,dynamic> finalJson = <String,dynamic>{};
      //finalJson['data'] = encData;
      //requestJsonString = othersMapToJson(finalJson);
    }*/
  }

  void handleAllResponse(dynamic responseData)
  {
   /* late String decJsonData;
    if(Commands.webSocketIsConnected==EnumWebSocketConnectionStatus.notConnected){
      decJsonData = othersDecryptionAESForWebSocket(responseData, 1,AppSession.commonEncKey, AppSession.commonEncVI);
    }else{
      decJsonData = othersDecryptionAESForString(responseData, 1,AppSession.tempEncKey, AppSession.tempEncIV);
    }

    if(decJsonData.length<=10){
      Map<String,dynamic> noDataFoundResponse = <String,dynamic>{};
      noDataFoundResponse['message'] = "decryption failed";
      noDataFoundResponse['status'] = 2000;
      //ApiManager.logoutBecauseOfApiDecryptionFailed(); // failed data encryption
    }
    else{
      interfaceForWebSocketActivity.responseFromWebSocket(decJsonData);
    }*/
  }

  void closeWebSocket() {
   /* Commands.webSocketIsConnected = EnumWebSocketConnectionStatus.notConnected;
    channel.sink.close();*/
  }

}


