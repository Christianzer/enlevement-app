import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/auth/auth_bloc.dart';
import '../pages/auth/login_screen.dart';
import '../pages/auth/register_screen.dart';
import '../pages/main_navigation.dart';
import '../pages/admin/admin_dashboard.dart';
import '../pages/admin/user_management_screen.dart';
import '../pages/admin/moderation_screen.dart';
import '../pages/alerts/alert_detail_screen.dart';
import '../pages/alerts/create_alert_screen.dart';
import '../pages/profile/profile_screen.dart';
import '../pages/profile/settings_screen.dart';
import '../pages/notifications/notifications_screen.dart';

class AppRouter {
  static const String home = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String admin = '/admin';
  static const String adminUsers = '/admin/users';
  static const String adminStats = '/admin/stats';
  static const String adminSettings = '/admin/settings';
  static const String adminBroadcast = '/admin/broadcast';
  static const String adminMonitoring = '/admin/monitoring';
  static const String adminExport = '/admin/export';
  static const String moderationPending = '/moderation/pending';
  static const String moderationReports = '/moderation/reports';
  static const String moderationHistory = '/moderation/history';
  static const String alertDetail = '/alert-detail';
  static const String createAlert = '/create-alert';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String notifications = '/notifications';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          builder: (_) => BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              return state.maybeWhen(
                authenticated: (_) => const MainNavigationScreen(),
                orElse: () => const LoginScreen(),
              );
            },
          ),
        );

      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());

      case admin:
        return MaterialPageRoute(
          builder: (_) => _AdminWrapper(child: const AdminDashboard()),
        );

      case adminUsers:
        return MaterialPageRoute(
          builder: (_) => _AdminWrapper(
            child: Scaffold(
              appBar: AppBar(title: const Text('Gestion des utilisateurs')),
              body: const UserManagementScreen(),
            ),
          ),
        );

      case adminStats:
        return MaterialPageRoute(
          builder: (_) => _AdminWrapper(
            child: Scaffold(
              appBar: AppBar(title: const Text('Statistiques')),
              body: const _AdminStatsScreen(),
            ),
          ),
        );

      case adminSettings:
        return MaterialPageRoute(
          builder: (_) => _AdminWrapper(
            child: Scaffold(
              appBar: AppBar(title: const Text('Configuration système')),
              body: const _AdminSettingsScreen(),
            ),
          ),
        );

      case adminBroadcast:
        return MaterialPageRoute(
          builder: (_) => _AdminWrapper(
            child: Scaffold(
              appBar: AppBar(title: const Text('Diffusion d\'alertes')),
              body: const _BroadcastScreen(),
            ),
          ),
        );

      case adminMonitoring:
        return MaterialPageRoute(
          builder: (_) => _AdminWrapper(
            child: Scaffold(
              appBar: AppBar(title: const Text('Surveillance système')),
              body: const _MonitoringScreen(),
            ),
          ),
        );

      case adminExport:
        return MaterialPageRoute(
          builder: (_) => _AdminWrapper(
            child: Scaffold(
              appBar: AppBar(title: const Text('Exportation de données')),
              body: const _ExportScreen(),
            ),
          ),
        );

      case moderationPending:
        return MaterialPageRoute(
          builder: (_) => _ModeratorWrapper(
            child: Scaffold(
              appBar: AppBar(title: const Text('Alertes en attente')),
              body: const ModerationScreen(),
            ),
          ),
        );

      case moderationReports:
        return MaterialPageRoute(
          builder: (_) => _ModeratorWrapper(
            child: Scaffold(
              appBar: AppBar(title: const Text('Signalements')),
              body: const _ReportsScreen(),
            ),
          ),
        );

      case moderationHistory:
        return MaterialPageRoute(
          builder: (_) => _ModeratorWrapper(
            child: Scaffold(
              appBar: AppBar(title: const Text('Historique de modération')),
              body: const _ModerationHistoryScreen(),
            ),
          ),
        );

      case alertDetail:
        final String? alertId = settings.arguments as String?;
        if (alertId == null) {
          return MaterialPageRoute(builder: (_) => _buildErrorScreen('ID d\'alerte manquant'));
        }
        return MaterialPageRoute(
          builder: (_) => AlertDetailScreen(alertId: alertId),
        );

      case createAlert:
        return MaterialPageRoute(
          builder: (_) => const CreateAlertScreen(),
          fullscreenDialog: true,
        );

      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());

      case notifications:
        return MaterialPageRoute(builder: (_) => const NotificationsScreen());

      default:
        return MaterialPageRoute(builder: (_) => _buildErrorScreen('Page non trouvée'));
    }
  }

  static Widget _buildErrorScreen(String message) {
    return Scaffold(
      appBar: AppBar(title: const Text('Erreur')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(message, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false),
              child: const Text('Retour à l\'accueil'),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdminWrapper extends StatelessWidget {
  final Widget child;

  const _AdminWrapper({required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return state.maybeWhen(
          authenticated: (user) {
            if (user.role != 'admin') {
              return _buildUnauthorizedScreen('Accès administrateur requis');
            }
            return child;
          },
          orElse: () => const LoginScreen(),
        );
      },
    );
  }

  Widget _buildUnauthorizedScreen(String message) {
    return Scaffold(
      appBar: AppBar(title: const Text('Accès refusé')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_outline, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(message, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false),
              child: const Text('Retour à l\'accueil'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModeratorWrapper extends StatelessWidget {
  final Widget child;

  const _ModeratorWrapper({required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return state.maybeWhen(
          authenticated: (user) {
            if (user.role != 'admin' && user.role != 'moderator') {
              return _buildUnauthorizedScreen('Accès modérateur requis');
            }
            return child;
          },
          orElse: () => const LoginScreen(),
        );
      },
    );
  }

  Widget _buildUnauthorizedScreen(String message) {
    return Scaffold(
      appBar: AppBar(title: const Text('Accès refusé')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.gavel, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(message, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false),
              child: const Text('Retour à l\'accueil'),
            ),
          ],
        ),
      ),
    );
  }
}

// Écrans de placeholder pour les fonctionnalités futures
class _AdminStatsScreen extends StatelessWidget {
  const _AdminStatsScreen();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.bar_chart, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text('Statistiques avancées', style: TextStyle(fontSize: 18)),
          SizedBox(height: 8),
          Text('Fonctionnalité en développement', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

class _AdminSettingsScreen extends StatelessWidget {
  const _AdminSettingsScreen();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.settings_applications, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text('Configuration système', style: TextStyle(fontSize: 18)),
          SizedBox(height: 8),
          Text('Fonctionnalité en développement', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

class _BroadcastScreen extends StatelessWidget {
  const _BroadcastScreen();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.broadcast_on_personal, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text('Diffusion d\'alertes', style: TextStyle(fontSize: 18)),
          SizedBox(height: 8),
          Text('Fonctionnalité en développement', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

class _MonitoringScreen extends StatelessWidget {
  const _MonitoringScreen();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.analytics, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text('Surveillance système', style: TextStyle(fontSize: 18)),
          SizedBox(height: 8),
          Text('Fonctionnalité en développement', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

class _ExportScreen extends StatelessWidget {
  const _ExportScreen();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.download, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text('Exportation de données', style: TextStyle(fontSize: 18)),
          SizedBox(height: 8),
          Text('Fonctionnalité en développement', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

class _ReportsScreen extends StatelessWidget {
  const _ReportsScreen();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.flag, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text('Gestion des signalements', style: TextStyle(fontSize: 18)),
          SizedBox(height: 8),
          Text('Fonctionnalité en développement', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

class _ModerationHistoryScreen extends StatelessWidget {
  const _ModerationHistoryScreen();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text('Historique de modération', style: TextStyle(fontSize: 18)),
          SizedBox(height: 8),
          Text('Fonctionnalité en développement', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}