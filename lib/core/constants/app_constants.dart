class AppConstants {
  AppConstants._();
  
  // App info
  static const String appName = 'Alerte Enlèvement CI';
  static const String appVersion = '1.0.0';
  
  // Storage keys
  static const String authTokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userDataKey = 'user_data';
  static const String biometricEnabledKey = 'biometric_enabled';
  static const String notificationEnabledKey = 'notifications_enabled';
  static const String locationEnabledKey = 'location_enabled';
  static const String darkModeKey = 'dark_mode';
  static const String languageKey = 'language';
  
  // Animation durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 400);
  static const Duration longAnimation = Duration(milliseconds: 600);
  
  // Network timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);
  
  // Location settings
  static const double defaultLocationAccuracy = 100.0;
  static const double alertRadius = 10000.0; // 10km
  static const int locationUpdateInterval = 30; // seconds
  
  // Image settings
  static const int maxImageSize = 2 * 1024 * 1024; // 2MB
  static const int imageQuality = 85;
  static const double maxImageWidth = 1024;
  static const double maxImageHeight = 1024;
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 50;
  
  // Emergency contacts
  static const int maxEmergencyContacts = 3;
  
  // Alert types
  static const String alertTypeChild = 'child';
  static const String alertTypeAdult = 'adult';
  static const String alertTypeVehicle = 'vehicle';
  
  // Alert status
  static const String alertStatusActive = 'active';
  static const String alertStatusResolved = 'resolved';
  static const String alertStatusFalseAlarm = 'false_alarm';
  static const String alertStatusInProgress = 'in_progress';
  
  // User roles
  static const String roleUser = 'user';
  static const String roleModerator = 'moderator';
  static const String roleAdmin = 'admin';
  
  // Notification types
  static const String notificationTypeAlert = 'alert';
  static const String notificationTypeSystem = 'system';
  static const String notificationTypeBroadcast = 'broadcast';
  static const String notificationTypeUpdate = 'update';
}