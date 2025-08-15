import 'dart:convert';
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vibration/vibration.dart';
import '../constants/app_colors.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();

  String? _fcmToken;
  bool _isInitialized = false;

  String? get fcmToken => _fcmToken;
  bool get isInitialized => _isInitialized;

  Future<void> initialize() async {
    if (_isInitialized) return;

    await _initializeLocalNotifications();
    await _initializeFirebaseMessaging();
    await _configureForegroundNotifications();
    
    _isInitialized = true;
  }

  Future<void> _initializeLocalNotifications() async {
    const androidInitSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInitSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const initSettings = InitializationSettings(
      android: androidInitSettings,
      iOS: iosInitSettings,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );
  }

  Future<void> _initializeFirebaseMessaging() async {
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: true,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('Permissions de notification accordées');
      await _getAndSaveFCMToken();
    } else {
      print('Permissions de notification refusées');
    }

    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationOpenedApp);
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  Future<void> _getAndSaveFCMToken() async {
    try {
      _fcmToken = await _firebaseMessaging.getToken();
      if (_fcmToken != null) {
        print('FCM Token: $_fcmToken');
        await _saveFCMTokenToPrefs(_fcmToken!);
        // Envoyer le token au serveur
        await _sendTokenToServer(_fcmToken!);
      }
    } catch (e) {
      print('Erreur lors de l\'obtention du token FCM: $e');
    }

    _firebaseMessaging.onTokenRefresh.listen((newToken) async {
      _fcmToken = newToken;
      await _saveFCMTokenToPrefs(newToken);
      // Mettre à jour le token sur le serveur
      await _sendTokenToServer(newToken);
    });
  }

  Future<void> _saveFCMTokenToPrefs(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('fcm_token', token);
  }

  Future<void> _sendTokenToServer(String token) async {
    try {
      // TODO: Intégrer avec UserRepository pour envoyer le token
      print('Envoi du token FCM au serveur: $token');
      // await UserRepository().updateFcmToken(token);
    } catch (e) {
      print('Erreur lors de l\'envoi du token au serveur: $e');
    }
  }

  Future<void> _configureForegroundNotifications() async {
    await _firebaseMessaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    print('Message reçu en premier plan: ${message.messageId}');
    
    final notification = message.notification;
    final data = message.data;

    if (notification != null) {
      await _showLocalNotification(
        id: message.hashCode,
        title: notification.title ?? 'Alerte Enlèvement',
        body: notification.body ?? 'Nouvelle notification',
        data: data,
        priority: _getPriorityFromData(data),
        alertType: data['alertType'] ?? 'general',
      );
    }

    await _handleNotificationData(data);
  }

  Future<void> _handleNotificationOpenedApp(RemoteMessage message) async {
    print('Notification ouverte: ${message.messageId}');
    await _handleNotificationData(message.data);
  }

  Future<void> _handleNotificationData(Map<String, dynamic> data) async {
    final alertType = data['alertType'];
    final alertId = data['alertId'];
    final action = data['action'];

    switch (alertType) {
      case 'kidnapping':
        await _handleKidnappingAlert(data);
        break;
      case 'found':
        await _handleFoundAlert(data);
        break;
      case 'update':
        await _handleUpdateAlert(data);
        break;
      case 'admin':
        await _handleAdminAlert(data);
        break;
      default:
        await _handleGeneralAlert(data);
    }

    // Navigation basée sur l'action
    if (action != null && alertId != null) {
      await _navigateBasedOnAction(action, alertId);
    }
  }

  Future<void> _showLocalNotification({
    required int id,
    required String title,
    required String body,
    Map<String, dynamic>? data,
    NotificationPriority priority = NotificationPriority.defaultPriority,
    String alertType = 'general',
  }) async {
    final androidDetails = AndroidNotificationDetails(
      _getChannelId(alertType),
      _getChannelName(alertType),
      channelDescription: _getChannelDescription(alertType),
      importance: _getImportance(priority),
      priority: _getPriority(priority),
      icon: '@mipmap/ic_launcher',
      color: _getNotificationColor(alertType),
      enableLights: true,
      enableVibration: true,
      playSound: true,
      sound: _getNotificationSound(alertType),
      fullScreenIntent: priority == NotificationPriority.max,
      category: _getAndroidCategory(alertType),
      visibility: NotificationVisibility.public,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      interruptionLevel: InterruptionLevel.timeSensitive,
    );

    final notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.show(
      id,
      title,
      body,
      notificationDetails,
      payload: data != null ? jsonEncode(data) : null,
    );

    // Vibration et sons personnalisés
    await _triggerHapticFeedback(alertType);
  }

  void _onNotificationTapped(NotificationResponse response) async {
    final payload = response.payload;
    if (payload != null) {
      try {
        final data = jsonDecode(payload) as Map<String, dynamic>;
        await _handleNotificationData(data);
      } catch (e) {
        print('Erreur lors du parsing du payload: $e');
      }
    }
  }

  Future<void> _handleKidnappingAlert(Map<String, dynamic> data) async {
    print('Alerte d\'enlèvement reçue');
    
    // Vibration d'urgence
    if (await Vibration.hasVibrator() ?? false) {
      Vibration.vibrate(
        pattern: [0, 200, 100, 200, 100, 200, 100, 200],
        intensities: [0, 255, 0, 255, 0, 255, 0, 255],
      );
    }

    // TODO: Ouvrir directement la carte avec l'alerte
  }

  Future<void> _handleFoundAlert(Map<String, dynamic> data) async {
    print('Alerte de retrouvaille reçue');
    // TODO: Afficher notification de succès
  }

  Future<void> _handleUpdateAlert(Map<String, dynamic> data) async {
    print('Mise à jour d\'alerte reçue');
    // TODO: Mettre à jour l'interface utilisateur
  }

  Future<void> _handleAdminAlert(Map<String, dynamic> data) async {
    print('Alerte administrative reçue');
    // TODO: Navigation vers l'interface d'administration
  }

  Future<void> _handleGeneralAlert(Map<String, dynamic> data) async {
    print('Notification générale reçue');
    // TODO: Action par défaut
  }

  Future<void> _navigateBasedOnAction(String action, String alertId) async {
    // TODO: Implémenter la navigation basée sur l'action
    print('Navigation vers $action avec ID $alertId');
  }

  Future<void> _triggerHapticFeedback(String alertType) async {
    if (await Vibration.hasVibrator() ?? false) {
      switch (alertType) {
        case 'kidnapping':
          // Vibration d'urgence longue
          Vibration.vibrate(
            pattern: [0, 500, 200, 500, 200, 500],
            intensities: [0, 255, 0, 255, 0, 255],
          );
          break;
        case 'found':
          // Vibration de succès
          Vibration.vibrate(duration: 200);
          break;
        default:
          // Vibration standard
          Vibration.vibrate(duration: 100);
      }
    }
  }

  String _getChannelId(String alertType) {
    switch (alertType) {
      case 'kidnapping':
        return 'kidnapping_alerts';
      case 'found':
        return 'found_alerts';
      case 'update':
        return 'update_alerts';
      case 'admin':
        return 'admin_alerts';
      default:
        return 'general_alerts';
    }
  }

  String _getChannelName(String alertType) {
    switch (alertType) {
      case 'kidnapping':
        return 'Alertes d\'enlèvement';
      case 'found':
        return 'Alertes de retrouvaille';
      case 'update':
        return 'Mises à jour';
      case 'admin':
        return 'Alertes administratives';
      default:
        return 'Notifications générales';
    }
  }

  String _getChannelDescription(String alertType) {
    switch (alertType) {
      case 'kidnapping':
        return 'Notifications critiques pour les alertes d\'enlèvement';
      case 'found':
        return 'Notifications de retrouvailles et bonnes nouvelles';
      case 'update':
        return 'Mises à jour sur les alertes existantes';
      case 'admin':
        return 'Notifications administratives et de modération';
      default:
        return 'Notifications générales de l\'application';
    }
  }

  Importance _getImportance(NotificationPriority priority) {
    switch (priority) {
      case NotificationPriority.min:
        return Importance.min;
      case NotificationPriority.low:
        return Importance.low;
      case NotificationPriority.high:
        return Importance.high;
      case NotificationPriority.max:
        return Importance.max;
      default:
        return Importance.defaultImportance;
    }
  }

  Priority _getPriority(NotificationPriority priority) {
    switch (priority) {
      case NotificationPriority.min:
        return Priority.min;
      case NotificationPriority.low:
        return Priority.low;
      case NotificationPriority.high:
        return Priority.high;
      case NotificationPriority.max:
        return Priority.max;
      default:
        return Priority.defaultPriority;
    }
  }

  int? _getNotificationColor(String alertType) {
    switch (alertType) {
      case 'kidnapping':
        return 0xFFFF0000; // Rouge
      case 'found':
        return 0xFF228B22; // Vert
      case 'update':
        return 0xFFFF6B35; // Orange
      case 'admin':
        return 0xFFFFD700; // Or
      default:
        return 0xFFFF6B35; // Orange par défaut
    }
  }

  RawResourceAndroidNotificationSound? _getNotificationSound(String alertType) {
    switch (alertType) {
      case 'kidnapping':
        return const RawResourceAndroidNotificationSound('alert_urgent');
      case 'found':
        return const RawResourceAndroidNotificationSound('alert_success');
      default:
        return null; // Son par défaut du système
    }
  }

  AndroidNotificationCategory? _getAndroidCategory(String alertType) {
    switch (alertType) {
      case 'kidnapping':
        return AndroidNotificationCategory.alarm;
      case 'admin':
        return AndroidNotificationCategory.email;
      default:
        return AndroidNotificationCategory.message;
    }
  }

  NotificationPriority _getPriorityFromData(Map<String, dynamic> data) {
    final priorityString = data['priority'] ?? 'default';
    switch (priorityString) {
      case 'min':
        return NotificationPriority.min;
      case 'low':
        return NotificationPriority.low;
      case 'high':
        return NotificationPriority.high;
      case 'max':
        return NotificationPriority.max;
      default:
        return NotificationPriority.defaultPriority;
    }
  }

  Future<void> subscribeToTopic(String topic) async {
    await _firebaseMessaging.subscribeToTopic(topic);
    print('Abonnement au topic: $topic');
  }

  Future<void> unsubscribeFromTopic(String topic) async {
    await _firebaseMessaging.unsubscribeFromTopic(topic);
    print('Désabonnement du topic: $topic');
  }

  Future<void> clearAllNotifications() async {
    await _localNotifications.cancelAll();
  }

  Future<void> cancelNotification(int id) async {
    await _localNotifications.cancel(id);
  }

  Future<void> schedulePeriodicNotification({
    required int id,
    required String title,
    required String body,
    required Duration period,
    Map<String, dynamic>? data,
  }) async {
    // TODO: Implémenter les notifications périodiques avec workmanager
  }

  void dispose() {
    // Cleanup si nécessaire
  }
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print('Message reçu en arrière-plan: ${message.messageId}');
  
  // Initialiser les services nécessaires pour le traitement en arrière-plan
  final notificationService = NotificationService();
  
  if (!notificationService.isInitialized) {
    await notificationService.initialize();
  }

  await notificationService._handleForegroundMessage(message);
}

enum NotificationPriority {
  min,
  low,
  defaultPriority,
  high,
  max,
}