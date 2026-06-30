import 'package:flutter/material.dart';
import 'package:notification/service/location_service.dart';
import 'package:notification/service/permission_service.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  List<String> locationInfo = [];

  void _initState() async {
    await PermissionService.getLocationPermission(context);
    await LocationService.init(context);
    locationInfo = await LocationService.getLocationInfo();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Location")),
      body: locationInfo.isNotEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("너의 위치는"),
                  SizedBox(height: 10),
                  Text("위도 ${locationInfo[0]}"),
                  Text("경도 ${locationInfo[1]}"),
                  SizedBox(height: 150),
                ],
              ),
            )
          : Center(),
    );
  }
}
