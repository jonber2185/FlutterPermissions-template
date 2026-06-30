import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  static Future<void> getPermission(
    BuildContext context,
    Permission permission,
  ) async {
    if (await permission.request().isGranted) return;
    await openAppSettings();
    Navigator.pop(context);
  }

  static Future<void> getLocationPermission(BuildContext context) async {
    if (await Permission.locationWhenInUse.request().isGranted) {
      if (await Permission.locationAlways.request().isGranted) return;
    }
    await openAppSettings();
    Navigator.pop(context);
  }
}
