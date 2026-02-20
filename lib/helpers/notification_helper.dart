import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationHelper {
  static final _notificationPlugin = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidSettings);
    
    await _notificationPlugin.initialize(
      settings: initSettings, 
    );
    
    await _notificationPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  static Future<void> tampilkanNotifikasiBesok(String judulJadwal) async {
    const androidDetails = AndroidNotificationDetails(
      'channel_jadwal_01', 
      'Pengingat Jadwal Bolasoft', 
      channelDescription: 'Notifikasi untuk jadwal latihan dan turnamen',
      importance: Importance.max,
      priority: Priority.high,
    );
    const notifDetails = NotificationDetails(android: androidDetails);

    await _notificationPlugin.show(
      id: 0, 
      title: 'Pengingat Jadwal Besok! ⚽',
      body: 'Jangan lupa, besok ada: $judulJadwal',
      notificationDetails: notifDetails,
    );
  }
}