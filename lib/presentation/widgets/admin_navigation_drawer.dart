import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../blocs/auth/auth_bloc.dart';

class AdminNavigationDrawer extends StatelessWidget {
  const AdminNavigationDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        return authState.maybeWhen(
          authenticated: (user) {
            final isAdmin = user.role == 'admin' || user.role == 'moderator';
            
            if (!isAdmin) {
              return const SizedBox.shrink();
            }

            return Drawer(
              child: Column(
                children: [
                  _buildDrawerHeader(user.firstName, user.lastName, user.email),
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.zero,
                      children: [
                        if (user.role == 'admin') ...[
                          _buildSectionHeader('Administration'),
                          _buildDrawerItem(
                            icon: Icons.dashboard,
                            title: 'Tableau de bord',
                            subtitle: 'Vue d\'ensemble du système',
                            onTap: () => _navigateToAdmin(context, '/admin/dashboard'),
                          ),
                          _buildDrawerItem(
                            icon: Icons.people,
                            title: 'Gestion des utilisateurs',
                            subtitle: 'Gérer les comptes utilisateurs',
                            onTap: () => _navigateToAdmin(context, '/admin/users'),
                          ),
                          _buildDrawerItem(
                            icon: Icons.bar_chart,
                            title: 'Statistiques',
                            subtitle: 'Analyses et rapports',
                            onTap: () => _navigateToAdmin(context, '/admin/stats'),
                          ),
                          _buildDrawerItem(
                            icon: Icons.settings_applications,
                            title: 'Configuration système',
                            subtitle: 'Paramètres avancés',
                            onTap: () => _navigateToAdmin(context, '/admin/settings'),
                          ),
                          const Divider(height: 32),
                        ],
                        _buildSectionHeader('Modération'),
                        _buildDrawerItem(
                          icon: Icons.gavel,
                          title: 'File de modération',
                          subtitle: 'Alertes en attente',
                          badge: _getPendingAlertsCount(),
                          onTap: () => _navigateToAdmin(context, '/moderation/pending'),
                        ),
                        _buildDrawerItem(
                          icon: Icons.flag,
                          title: 'Signalements',
                          subtitle: 'Alertes signalées',
                          badge: _getReportedAlertsCount(),
                          onTap: () => _navigateToAdmin(context, '/moderation/reports'),
                        ),
                        _buildDrawerItem(
                          icon: Icons.history,
                          title: 'Historique de modération',
                          subtitle: 'Actions effectuées',
                          onTap: () => _navigateToAdmin(context, '/moderation/history'),
                        ),
                        const Divider(height: 32),
                        _buildSectionHeader('Outils'),
                        _buildDrawerItem(
                          icon: Icons.broadcast_on_personal,
                          title: 'Diffusion d\'alertes',
                          subtitle: 'Envoyer des notifications',
                          onTap: () => _navigateToAdmin(context, '/admin/broadcast'),
                        ),
                        _buildDrawerItem(
                          icon: Icons.analytics,
                          title: 'Analyses en temps réel',
                          subtitle: 'Surveillance du système',
                          onTap: () => _navigateToAdmin(context, '/admin/monitoring'),
                        ),
                        if (user.role == 'admin') ...[
                          _buildDrawerItem(
                            icon: Icons.download,
                            title: 'Exportation de données',
                            subtitle: 'Exporter utilisateurs et alertes',
                            onTap: () => _navigateToAdmin(context, '/admin/export'),
                          ),
                        ],
                      ],
                    ),
                  ),
                  _buildDrawerFooter(context),
                ],
              ),
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }

  Widget _buildDrawerHeader(String firstName, String lastName, String email) {
    return DrawerHeader(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.orange, AppColors.gold],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.admin_panel_settings,
              size: 32,
              color: AppColors.orange,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '$firstName $lastName',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            email,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 14,
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'ADMINISTRATEUR',
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: AppColors.grey600,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
    int? badge,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.orange.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.orange, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          fontSize: 12,
          color: AppColors.grey600,
        ),
      ),
      trailing: badge != null && badge > 0
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.error,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                badge > 99 ? '99+' : badge.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          : const Icon(Icons.chevron_right, color: AppColors.grey400),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    );
  }

  Widget _buildDrawerFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.grey200)),
      ),
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.exit_to_app, color: AppColors.grey600),
            title: const Text('Retour à l\'app'),
            subtitle: const Text('Interface utilisateur normale'),
            onTap: () => Navigator.of(context).pushNamedAndRemoveUntil(
              '/',
              (route) => false,
            ),
            contentPadding: EdgeInsets.zero,
          ),
          const SizedBox(height: 8),
          Text(
            'Version Admin 1.0.0',
            style: TextStyle(
              fontSize: 10,
              color: AppColors.grey500,
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToAdmin(BuildContext context, String route) {
    Navigator.of(context).pop(); // Fermer le drawer
    
    // Navigation basée sur la route
    switch (route) {
      case '/admin/dashboard':
        Navigator.of(context).pushNamed('/admin');
        break;
      case '/admin/users':
        Navigator.of(context).pushNamed('/admin/users');
        break;
      case '/admin/stats':
        Navigator.of(context).pushNamed('/admin/stats');
        break;
      case '/admin/settings':
        Navigator.of(context).pushNamed('/admin/settings');
        break;
      case '/moderation/pending':
        Navigator.of(context).pushNamed('/moderation/pending');
        break;
      case '/moderation/reports':
        Navigator.of(context).pushNamed('/moderation/reports');
        break;
      case '/moderation/history':
        Navigator.of(context).pushNamed('/moderation/history');
        break;
      case '/admin/broadcast':
        Navigator.of(context).pushNamed('/admin/broadcast');
        break;
      case '/admin/monitoring':
        Navigator.of(context).pushNamed('/admin/monitoring');
        break;
      case '/admin/export':
        Navigator.of(context).pushNamed('/admin/export');
        break;
      default:
        Navigator.of(context).pushNamed('/admin');
    }
  }

  int? _getPendingAlertsCount() {
    // TODO: Récupérer le nombre d'alertes en attente depuis le BLoC
    return 5; // Mock data
  }

  int? _getReportedAlertsCount() {
    // TODO: Récupérer le nombre d'alertes signalées depuis le BLoC
    return 3; // Mock data
  }
}