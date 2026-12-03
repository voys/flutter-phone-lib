import 'dart:io';

import 'package:permission_handler/permission_handler.dart';

/// Only shows a prompt for permissions that haven't been granted or
/// permanently denied yet. Returns whether calls can have audio.
Future<bool> requestCallingPermissions() async {
  final permissions = Platform.isAndroid
      ? [
          Permission.microphone,
          // The Android library refuses to start without CALL_PHONE.
          Permission.phone,
          Permission.bluetoothConnect,
          Permission.contacts,
        ]
      : [Permission.microphone];

  final statuses = await permissions.request();

  return statuses[Permission.microphone]?.isGranted ?? false;
}
