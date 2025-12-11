import 'dart:io';

Future<String> getIPAddress() async {
  try {
    final interfaces = await NetworkInterface.list();
    for (var interface in interfaces) {
      for (var addr in interface.addresses) {
        if (!addr.isLoopback && addr.type == InternetAddressType.IPv4) {
          return addr.address;
        }
      }
    }
  } catch (e) {
    // Return localhost if unable to get IP
    return '127.0.0.1';
  }
  return '127.0.0.1';
}