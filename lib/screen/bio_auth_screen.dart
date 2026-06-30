import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notification/service/bio_auth_service.dart';

class BioAuthScreen extends StatefulWidget {
  const BioAuthScreen({super.key});

  @override
  State<BioAuthScreen> createState() => _BioAuthScreenState();
}

class _BioAuthScreenState extends State<BioAuthScreen> {
  bool isAuthenticated = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Auth")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: isAuthenticated
                  ? null
                  : () async {
                      isAuthenticated = await BioAuthService.authenticate();
                      setState(() {});
                    },
              icon: Icon(
                isAuthenticated
                    ? CupertinoIcons.lock_open
                    : CupertinoIcons.lock,
                size: 60,
              ),
            ),
            SizedBox(height: 20),
            isAuthenticated
                ? Text("인증 완료", style: TextStyle(color: Colors.green))
                : Text("인증 안됨", style: TextStyle(color: Colors.red)),
            SizedBox(height: 150),
          ],
        ),
      ),
    );
  }
}
