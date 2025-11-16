import 'package:local_notification/initlizeLocalNotification.dart';
import 'package:workmanager/workmanager.dart';

class Initlizeworkmanager {
  static initlizeworkmanager()  {
     Workmanager().initialize(callbackDispatcher2, isInDebugMode: true);
  }

  static void callbackDispatcher2() {
  Workmanager().executeTask((task, inputData) async {
    print("Background task running");
    return Future.value(true);
  });
}

  @pragma('vm:entry-point')
  static void callbackDispatcher() {
    Workmanager().executeTask((task, inputData) async {
      switch (task) {
        case "localNotification":
          await NotificationService.showNotification(
            title: "Hello",
            body: "DIDI",
          );
          break;
        case "localNotificationPeriodic":
          await NotificationService.showNotification(
            title: "Hello",
            body: "DIDI",
          );
          break;
        case Workmanager.iOSBackgroundTask:
          // iOS Background Fetch task
          await NotificationService.showNotification(
            title: "Hello",
            body: "DIDI",
          );
          break;
        default:
          // Handle unknown task types
          break;
      }

      return Future.value(true);
    });
  }
}
