import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
/*
Step 1: Create one object on AppEngin Class
        late NetworkManager networkManager;
Step 2: Assign memory in AppEngin() like
        networkManager = NetworkManager();
How to Use in View Classes
Step 3:
 */

enum Internet_Connection {
  OFFLINE,
  ONLINE
}

class NetworkConnectionInterface {
  void interfaceNetworkStatus(Internet_Connection networkStatus){}
}

class NetworkManager {
  /// Network Status
  NetworkConnectionInterface networkConnectionInterface = NetworkConnectionInterface();

  Internet_Connection networkStatus = Internet_Connection.OFFLINE;
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;

  ConnectivityResult? connectivityResult;
  Connectivity? connectivity;

  NetworkManager()
  {
    initStatus();
  }

  initStatus() {
    initConnectivity();
    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }

  Future<void> initConnectivity() async
  {
    late List<ConnectivityResult> result;
    try {
      result = await _connectivity.checkConnectivity();
    }
    on PlatformException catch (e) {
      //developer.log('Couldn\'t check connectivity status', error: e);
      return;
    }
    return _updateConnectionStatus(result);
  }

  Future<void> _updateConnectionStatus(List<ConnectivityResult> result) async
  {
    if (kDebugMode) {
      print('Network: $result');
    }
    switch (result)
    {
      case [ConnectivityResult.wifi]:
        networkStatus = Internet_Connection.ONLINE;
        networkConnectionInterface.interfaceNetworkStatus(networkStatus);
        if (kDebugMode) {
          print('Network: $networkStatus');
        }
        break;
      case [ConnectivityResult.mobile]:
        networkStatus = Internet_Connection.ONLINE;
        networkConnectionInterface.interfaceNetworkStatus(networkStatus);
        if (kDebugMode) {
          print('Network: $networkStatus');
        }
        break;
      case [ConnectivityResult.none]:
        networkStatus = Internet_Connection.OFFLINE;
        networkConnectionInterface.interfaceNetworkStatus(networkStatus);
        if (kDebugMode) {
          print('Network: $networkStatus');
        }
        break;
      default:
        networkStatus = Internet_Connection.OFFLINE;
        networkConnectionInterface.interfaceNetworkStatus(networkStatus);
        if (kDebugMode) {
          print('Network: $networkStatus');
        }
        break;
    }
  }
  Widget offLineView(BuildContext context)
  {
    return Container(
      color: Colors.lightBlue[50],
      height: 50,
      width: MediaQuery.of(context).size.width,
      child: const Padding(
        padding: EdgeInsets.only(top: 10.0),
        child: Text( 'Waiting for network.',
          style: TextStyle(fontSize: 22,
              color: Colors.red,fontWeight: FontWeight.w900),
          textAlign: TextAlign.center,
        ),
      ) ,
    );
  }

  void dispose() {
    _connectivitySubscription.cancel();
  }

}