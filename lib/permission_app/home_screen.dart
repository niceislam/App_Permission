import 'package:flutter/material.dart';
import 'package:untitled14/permission_app/permission_setting/permission.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: const Text(
          "Permission",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: [
            ElevatedButton(
              onPressed: PermissionSeting().cameraPermission,
              child: Text("Camera permission"),
            ),
            ElevatedButton(
              onPressed: PermissionSeting().microphonePermission,
              child: Text("Mic permission"),
            ),
            ElevatedButton(
              onPressed: PermissionSeting().locationPermission,
              child: Text("Location permission"),
            ),
          ],
        ),
      ),
    );
  }
}
