import 'package:flutter/material.dart';
import 'package:local_notification/initlizeLocalNotification.dart';
import 'package:workmanager/workmanager.dart';

class LocalNotifyStation extends StatefulWidget {
  const LocalNotifyStation({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<LocalNotifyStation> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<LocalNotifyStation> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      Workmanager().registerOneOffTask(
        "sync-task",
        "localNotification",
        initialDelay: Duration(seconds: 5),
      );

      // NotificationService.showNotification(title: "Hello", body: "Child");
    });
  }

  void _incrementCounter236() {
    setState(() {
      Workmanager().registerOneOffTask(
        "sync-task",
        "localNotificationTr",
        initialDelay: Duration(seconds: 5),
      );

      // NotificationService.showNotification(title: "Hello", body: "Child");
    });
  }

  void _incrementCounter22() {
    setState(() {
      Workmanager().registerOneOffTask(
        "sync-task",
        "localNotificationPeriodic",
        initialDelay: Duration(seconds: 5),
      );

      // NotificationService.showNotification(title: "Hello", body: "Child");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter236,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
