import 'dart:io';
import 'dart:math';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

class MemoryInfoController extends GetxController
{
  var totalPhysicalMemory = "";
  var freeMemory = "";
  var text = "";
  void onInit()
  {
    super.onInit();
    _getDeviceInfo();

  }


  String formatBytes(num bytes) {
    if (bytes <= 0) return '0 B';
    const suffixes = ['B', 'KB', 'MB', 'GB', 'TB', 'PB', 'EB', 'ZB', 'YB'];
    var i = (log(bytes) / log(1024)).floor();
    return ((bytes / pow(1024, i)).toStringAsFixed(1)) + ' ' + suffixes[i];
  }



  Future<void> _getDeviceInfo() async {
    try {
      final directory = await getExternalStorageDirectory();
      if (directory != null) {
        final totalSpace = await FileStat.stat(directory.path);
        final freeSpace = Directory(directory.path).listSync().fold<int>(
          0,
              (prev, entity) => prev + (entity is File ? entity.statSync().size : 0),
        );

        // Use totalSpace.size and freeSpace to display storage information
        print('Total Space: ${totalSpace.size} bytes');
        print('Free Space: ${freeSpace} bytes');

        // Update the state with the storage information

          totalPhysicalMemory = formatBytes(totalSpace.size);
          freeMemory = formatBytes(freeSpace);

      }
    } catch (e) {
      print('Error getting storage info: $e');
    }
  }
}