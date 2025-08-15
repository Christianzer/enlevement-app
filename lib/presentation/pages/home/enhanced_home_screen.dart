import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/alerts/alerts_bloc.dart';
import '../../blocs/notifications/notifications_bloc.dart';
import '../../widgets/emergency_alert_button.dart';
import '../../widgets/accessibility_helpers.dart';
import '../alerts/create_alert_screen.dart';
import '../alerts/alerts_list_screen.dart';
import '../notifications/notifications_screen.dart';
import '../map/map_screen.dart';

class EnhancedHomeScreen extends StatefulWidget {
  const EnhancedHomeScreen({super.key});

  @override
  State<EnhancedHomeScreen> createState() => _EnhancedHomeScreenState();
}

class _EnhancedHomeScreenState extends State<EnhancedHomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _headerAnimationController;
  late Animation<double> _headerAnimation;

  @override
  void initState() {
    super.initState();
    
    _headerAnimationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _headerAnimation = CurvedAnimation(
      parent: _headerAnimationController,
      curve: Curves.easeOut,
    );

    _headerAnimationController.forward();
    
    // Charger les données initiales
    _loadInitialData();
  }

  @override
  void dispose() {
    _headerAnimationController.dispose();
    super.dispose();
  }

  void _loadInitialData() {
    context.read<NotificationsBloc>().add(const GetNotifications());
    context.read<AlertsBloc>().add(const GetAlerts());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.orange,
              AppColors.white,
            ],
            stops: [0.0, 0.3],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              _buildMainContent(context),
              FloatingEmergencyButton(
                onPressed: () => _navigateToCreateAlert(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 100), // Espace pour le bouton flottant
      child: Column(
        children: [
          _buildHeader(context),
          _buildEmergencySection(context),
          _buildQuickStats(context),
          _buildRecentAlertsSection(context),
          _buildQuickActionsGrid(context),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return FadeTransition(
      opacity: _headerAnimation,
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const LargeTextDisplay(
                      text: 'Alerte Enlèvement',
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 4),
                    LargeTextDisplay(
                      text: 'Côte d\'Ivoire',
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ],
                ),
                BlocBuilder<NotificationsBloc, NotificationsState>(
                  builder: (context, state) {
                    int unreadCount = 0;
                    if (state is NotificationsLoaded) {
                      unreadCount = state.notifications
                          .where((n) => !n.isRead)
                          .length;
                    }
                    
                    return _buildNotificationButton(context, unreadCount);
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildWelcomeCard(context),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationButton(BuildContext context, int unreadCount) {
    return Semantics(
      label: 'Notifications${unreadCount > 0 ? ' ($unreadCount non lues)' : ''}',
      button: true,
      child: InkWell(
        onTap: () => _navigateToNotifications(context),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Stack(
            children: [
              const Icon(
                Icons.notifications_outlined,
                color: Colors.white,
                size: 28,
              ),
              if (unreadCount > 0)
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      unreadCount > 99 ? '99+' : unreadCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeCard(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        String userName = 'Utilisateur';
        if (state is AuthAuthenticated) {
          userName = state.user.firstName;
        }
        
        return AccessibleCard(
          backgroundColor: Colors.white.withOpacity(0.95),
          semanticLabel: 'Message de bienvenue pour $userName',
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.waving_hand,
                      color: AppColors.green,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        LargeTextDisplay(
                          text: 'Bonjour $userName',
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                        const LargeTextDisplay(
                          text: 'Ensemble, protégeons nos proches',
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmergencySection(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        children: [
          const LargeTextDisplay(
            text: 'EN CAS D\'URGENCE',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.red,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          LargeEmergencyButton(
            onPressed: () => _navigateToCreateAlert(context),
          ),
          const SizedBox(height: 8),
          const LargeTextDisplay(
            text: 'Appuyez pour signaler un enlèvement immédiatement',
            fontSize: 14,
            color: Colors.grey,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      child: BlocBuilder<AlertsBloc, AlertsState>(
        builder: (context, state) {
          int activeAlerts = 0;
          int resolvedAlerts = 0;
          
          if (state is AlertsLoaded) {
            activeAlerts = state.alerts.where((a) => a.status == 'active').length;
            resolvedAlerts = state.alerts.where((a) => a.status == 'resolved').length;
          }
          
          return Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'Alertes Actives',
                  activeAlerts.toString(),
                  Icons.warning_amber_rounded,
                  Colors.orange,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  'Retrouvailles',
                  resolvedAlerts.toString(),
                  Icons.check_circle_outline,
                  AppColors.green,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return AccessibleCard(
      semanticLabel: '$title: $value',
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 32,
          ),
          const SizedBox(height: 8),
          LargeTextDisplay(
            text: value,
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
            textAlign: TextAlign.center,
          ),
          LargeTextDisplay(
            text: title,
            fontSize: 12,
            color: Colors.grey.shade600,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildRecentAlertsSection(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const LargeTextDisplay(
                text: 'Alertes Récentes',
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
              TextButton(
                onPressed: () => _navigateToAlertsList(context),
                child: const Text('Voir tout'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          BlocBuilder<AlertsBloc, AlertsState>(
            builder: (context, state) {
              if (state is AlertsLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              
              if (state is AlertsLoaded) {
                final recentAlerts = state.alerts.take(3).toList();
                
                if (recentAlerts.isEmpty) {
                  return AccessibleCard(
                    child: const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: LargeTextDisplay(
                          text: 'Aucune alerte récente',
                          color: Colors.grey,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  );
                }
                
                return Column(
                  children: recentAlerts.map((alert) => _buildAlertItem(alert)).toList(),
                );
              }
              
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAlertItem(dynamic alert) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: AccessibleCard(
        onTap: () => _navigateToAlertDetail(context, alert.id),
        semanticLabel: 'Alerte pour ${alert.personName}, ${alert.timeAgo}',
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey.shade200,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  alert.photoUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.person,
                      color: Colors.grey.shade500,
                      size: 30,
                    );
                  },
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LargeTextDisplay(
                    text: alert.personName,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  LargeTextDisplay(
                    text: '${alert.alertTypeEmoji} ${alert.alertTypeDisplay} • ${alert.timeAgo}',
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                  LargeTextDisplay(
                    text: alert.lastSeenLocation,
                    fontSize: 12,
                    color: Colors.grey.shade500,
                    maxLines: 1,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: alert.isActive ? Colors.red : AppColors.green,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                alert.statusDisplay,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionsGrid(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const LargeTextDisplay(
            text: 'Actions Rapides',
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              QuickActionButton(
                onPressed: () => _navigateToMap(context),
                icon: Icons.map_outlined,
                label: 'Carte',
                color: AppColors.green,
              ),
              QuickActionButton(
                onPressed: () => _navigateToAlertsList(context),
                icon: Icons.list_alt,
                label: 'Mes Alertes',
                color: AppColors.orange,
              ),
              QuickActionButton(
                onPressed: () => _navigateToNotifications(context),
                icon: Icons.notifications_outlined,
                label: 'Notifications',
                color: Colors.blue,
              ),
              QuickActionButton(
                onPressed: () => _showEmergencyContacts(context),
                icon: Icons.phone,
                label: 'Urgence',
                color: Colors.red,
                isEmergency: true,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Navigation methods
  void _navigateToCreateAlert(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CreateAlertScreen()),
    );
  }

  void _navigateToAlertsList(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AlertsListScreen()),
    );
  }

  void _navigateToNotifications(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const NotificationsScreen()),
    );
  }

  void _navigateToMap(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const MapScreen()),
    );
  }

  void _navigateToAlertDetail(BuildContext context, String alertId) {
    // TODO: Implémenter la navigation vers le détail de l'alerte
  }

  void _showEmergencyContacts(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Contacts d\'Urgence'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildEmergencyContactItem('Police', '110', Icons.local_police),
            _buildEmergencyContactItem('Pompiers', '118', Icons.local_fire_department),
            _buildEmergencyContactItem('SAMU', '119', Icons.local_hospital),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyContactItem(String name, String number, IconData icon) {
    return AccessibleCard(
      onTap: () => _callEmergencyNumber(number),
      semanticLabel: 'Appeler $name au $number',
      child: Row(
        children: [
          Icon(icon, color: Colors.red),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(number, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          const Icon(Icons.phone, color: AppColors.green),
        ],
      ),
    );
  }

  void _callEmergencyNumber(String number) {
    // TODO: Implémenter l'appel téléphonique
    AccessibilityHelper.announceForScreenReader('Appel du numéro d\'urgence $number');
  }
}