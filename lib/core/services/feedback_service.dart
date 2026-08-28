import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class FeedbackService {
  FeedbackService._internal();
  static final FeedbackService instance = FeedbackService._internal();

  final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const androidInit = AndroidInitializationSettings('@mipmap/launcher_icon');
    const iosInit = DarwinInitializationSettings();
    const initSettings = InitializationSettings(android: androidInit, iOS: iosInit);
    await _notifications.initialize(initSettings);
  }

  /// Subtle haptic feedback for button taps
  void hapticLight() {
    HapticFeedback.lightImpact();
  }

  /// Stronger haptic for success/confirm
  void hapticSuccess() {
    HapticFeedback.mediumImpact();
  }

  /// Local notification for app events
  Future<void> showNotification(String title, String body) async {
    const androidDetails = AndroidNotificationDetails(
      'laza_channel',
      'Laza Notifications',
      importance: Importance.max,
      priority: Priority.high,
    );
    const iosDetails = DarwinNotificationDetails();
    const platformDetails = NotificationDetails(android: androidDetails, iOS: iosDetails);
    
    await _notifications.show(
      DateTime.now().millisecond,
      title,
      body,
      platformDetails,
    );
  }
}
