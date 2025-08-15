class ApiEndpoints {
  ApiEndpoints._();
  
  static const String baseUrl = 'http://localhost:3000/api/v1';
  
  // Auth endpoints
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String refresh = '/auth/refresh';
  static const String logout = '/auth/logout';
  static const String profile = '/auth/profile';
  
  // Users endpoints
  static const String usersMe = '/users/me';
  static const String usersLocation = '/users/me/location';
  static const String usersFcmToken = '/users/me/fcm-token';
  static const String usersNearby = '/users/nearby';
  
  // Alerts endpoints
  static const String alerts = '/alerts';
  static const String myAlerts = '/alerts/my';
  static const String alertsNearby = '/alerts/nearby';
  static String alertById(String id) => '/alerts/$id';
  static String alertStatus(String id) => '/alerts/$id/status';
  static String alertShare(String id) => '/alerts/$id/share';
  
  // Notifications endpoints
  static const String notifications = '/notifications';
  static const String notificationsUnreadCount = '/notifications/unread-count';
  static const String notificationsMarkAllRead = '/notifications/mark-all-read';
  static String notificationRead(String id) => '/notifications/$id/read';
  static String notificationDelete(String id) => '/notifications/$id';
  
  // AI endpoints
  static const String aiAnalyzeAlert = '/ai/analyze-alert';
  static String aiAnalyzeUserBehavior(String id) => '/ai/analyze-user-behavior/$id';
  static const String aiMyBehaviorAnalysis = '/ai/my-behavior-analysis';
  static const String aiTranslate = '/ai/translate';
  static const String aiDetectLanguage = '/ai/detect-language';
  static const String aiSupportedLanguages = '/ai/supported-languages';
  static const String aiDetectCoordinatedAttacks = '/ai/detect-coordinated-attacks';
  static const String aiPredictedHotspots = '/ai/predicted-hotspots';
  
  // Admin endpoints
  static const String adminDashboard = '/admin/dashboard';
  static const String adminSystemHealth = '/admin/system-health';
  static const String adminStatsUsers = '/admin/statistics/users';
  static const String adminStatsAlerts = '/admin/statistics/alerts';
  static const String adminStatsModeration = '/admin/statistics/moderation';
  static const String adminExportUsers = '/admin/export/users';
  static const String adminExportAlerts = '/admin/export/alerts';
  static const String adminLogsRecent = '/admin/logs/recent';
  static const String adminAlertsFlagged = '/admin/alerts/flagged';
  static const String adminPerformanceMetrics = '/admin/performance/metrics';
  
  // Moderation endpoints
  static const String moderationQueue = '/moderation/queue';
  static const String moderationAction = '/moderation/action';
  static const String moderationPending = '/moderation/pending';
  static const String moderationPendingAlerts = '/moderation/pending-alerts';
  static const String moderationReportedAlerts = '/moderation/reported-alerts';
  static const String moderationStats = '/moderation/stats';
  static String moderationHistory(String id) => '/moderation/history/$id';
  static String moderationApproveAlert(String id) => '/moderation/approve/$id';
  static String moderationRejectAlert(String id) => '/moderation/reject/$id';
  static String moderationReportAlert(String id) => '/moderation/report/$id';
  static String moderationDismissReport(String id) => '/moderation/dismiss-report/$id';
  static String moderationDeleteAlert(String id) => '/moderation/delete/$id';
  static const String moderationBulkApprove = '/moderation/bulk-approve';
  static const String moderationBulkReject = '/moderation/bulk-reject';
  
  // Broadcast endpoints
  static const String notificationsBroadcast = '/notifications/broadcast';
  static const String notificationsSystemMessage = '/notifications/system-message';
}