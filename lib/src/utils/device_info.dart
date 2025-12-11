import 'package:device_info_plus/device_info_plus.dart';
import 'dart:io';

import 'network_utils.dart';

Future<Map<String, dynamic>> getDeviceFingerprint() async {
  DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

  if (Platform.isAndroid) {
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    return {
      "id": androidInfo.id,
      "model": androidInfo.model,
      "manufacturer": androidInfo.manufacturer,
      "os_version": androidInfo.version.release,
      "is_physical_device": androidInfo.isPhysicalDevice,
      "screen_width": 360,
      "screen_height": 760,
      "screen_resolution": "${360 * 3}x${760 * 3}",
      "ip": await getIPAddress(),
    };
  } else if (Platform.isIOS) {
    IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
    return {
      "id": iosInfo.identifierForVendor,
      "model": iosInfo.utsname.machine,
      "manufacturer": "Apple",
      "os_version": iosInfo.systemVersion,
      "is_physical_device": iosInfo.isPhysicalDevice,
      "screen_width": 375,
      "screen_height": 812,
      "screen_resolution": "1125x2436",
      "ip": await getIPAddress(),
    };
  }
  return {};
}
