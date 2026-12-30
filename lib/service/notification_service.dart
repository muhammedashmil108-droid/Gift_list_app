import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz_location;
import 'package:flutter_timezone/flutter_timezone.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin
      flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  final time = DateTime.now();
  static Future<void> initialize() async {
   
    tz.initializeTimeZones();


    final timezoneInfo =
        await FlutterTimezone.getLocalTimezone();

    tz_location.setLocalLocation(
      tz_location.getLocation(timezoneInfo.identifier),
    );

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings =
        InitializationSettings(
      android: androidSettings,
    );
    await flutterLocalNotificationsPlugin.initialize(
      settings: settings,
    );

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  static Future<void> requestExactAlarmPermission() async {
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestExactAlarmsPermission();
  }

  static Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
  }) async {
    final scheduledTime = tz_location.TZDateTime.from(
      scheduledDate,
      tz_location.local,
    );

     AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'gift_reminder_channel',
      'Gift Reminders',
      channelDescription: 'Notifications for upcoming gifts',
      importance: Importance.max,
      priority: Priority.high,
    );

     NotificationDetails notificationDetails =
        NotificationDetails(
      android: androidDetails,
    );

    // await flutterLocalNotificationsPlugin.zonedSchedule(
    //   id: id,
    //   title: title,
    //   body: body,
    //   scheduledDate: scheduledTime,
    //   notificationDetails: notificationDetails,
    //   androidScheduleMode:
    //       AndroidScheduleMode.exactAllowWhileIdle,
    // );
  }

 static Future<void> cancelNotification(int id) async {
  await flutterLocalNotificationsPlugin.cancel(id: id);
}
}