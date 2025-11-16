import 'package:flutter/material.dart';
import 'package:local_notification/initlizeLocalNotification.dart';
import 'package:local_notification/localNotification.dart';
import 'package:workmanager/workmanager.dart';

@pragma('vm:entry-point') // required for iOS + release mode
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    print("🔥 WorkManager Task Running: $task");

    await NotificationService.initialize(); // <- required for background

    if (task == "localNotification" ||
        task == "localNotificationPeriodic" ||
        task == Workmanager.iOSBackgroundTask) {
      await NotificationService.showNotification(title: "Hello", body: "DIDI");
    }else{
      print("coooked foood");
    }

    return Future.value(true);
  });
}

@pragma('vm:entry-point') // <- FIX
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Workmanager().initialize(callbackDispatcher, isInDebugMode: true);

  await NotificationService.initialize();

  runApp(MaterialApp(home: LocalNotifyStation(title: "Local Notifiaction")));
}
