import 'package:flutter/material.dart';
import 'package:location/location.dart';
import 'package:permission_handler/permission_handler.dart';

class LocationService {
  static Location location = Location();
  static late LocationData currentLocation;

  LocationService._();

  static Future<dynamic> init(context) async {
    if (!await location.serviceEnabled()) {
      if (!await location.requestService()) {
        Navigator.pop(context);
        await openAppSettings();
        return;
      }
    }

    currentLocation = await location.getLocation();
  }

  static Future<List<String>> getLocationInfo() async {
    return [
      currentLocation.latitude.toString(),
      currentLocation.longitude.toString(),
    ];
  }
}
