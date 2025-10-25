import 'package:permission_handler/permission_handler.dart';
import 'package:fluttertoast/fluttertoast.dart';

class PermissionSeting {
  Future<void> cameraPermission() async {
    PermissionStatus status = await Permission.camera.request();
    if (status == PermissionStatus.granted) {
      Fluttertoast.showToast(msg: "Permission Granted");
    } else if (status == PermissionStatus.denied) {
      Fluttertoast.showToast(msg: "Permission Denied");
    } else if (status == PermissionStatus.permanentlyDenied) {
      Fluttertoast.showToast(msg: "Permission permanentlyDenied");
      openAppSettings();
    }
  }

  Future<void> microphonePermission() async {
    PermissionStatus status = await Permission.microphone.request();
    if (status == PermissionStatus.granted) {
      Fluttertoast.showToast(msg: "Permission Granted");
    } else if (status == PermissionStatus.denied) {
      Fluttertoast.showToast(msg: "Permission Denied");
    } else if (status == PermissionStatus.permanentlyDenied) {
      Fluttertoast.showToast(msg: "Permission permanentlyDenied");
      openAppSettings();
    }
  }

  Future<void> locationPermission() async {
    PermissionStatus status = await Permission.location.request();
    if (status == PermissionStatus.granted) {
      Fluttertoast.showToast(msg: "Permission Granted");
    } else if (status == PermissionStatus.denied) {
      Fluttertoast.showToast(msg: "Permission Denied");
    } else if (status == PermissionStatus.permanentlyDenied) {
      Fluttertoast.showToast(msg: "Permission permanentlyDenied");
      openAppSettings();
    }
  }
}
