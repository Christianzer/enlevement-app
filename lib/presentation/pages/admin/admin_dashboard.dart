import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/admin_model.dart';
import '../../blocs/admin/admin_bloc.dart';
import '../../widgets/gradient_button.dart';
import 'user_management_screen.dart';
import 'moderation_screen.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _loadDashboardData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _loadDashboardData() {
    context.read<AdminBloc>().add(const AdminDashboardLoadRequested());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Administration'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadDashboardData,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Tableau de bord', icon: Icon(Icons.dashboard)),
            Tab(text: 'Utilisateurs', icon: Icon(Icons.people)),
            Tab(text: 'Modération', icon: Icon(Icons.gavel)),
            Tab(text: 'Système', icon: Icon(Icons.settings)),
          ],
        ),
      ),
      body: BlocBuilder<AdminBloc, AdminState>(
        builder: (context, state) {
          return TabBarView(
            controller: _tabController,
            children: [
              _buildDashboardTab(state),
              _buildUsersTab(),
              _buildModerationTab(),
              _buildSystemTab(state),
            ],
          );
        },
      ),
    );
  }

  Widget _buildDashboardTab(AdminState state) {
    return state.when(
      initial: () => const _LoadingWidget(),
      loading: () => const _LoadingWidget(),
      dashboardLoaded: (metrics) => _DashboardContent(metrics: metrics),
      error: (message) => _ErrorWidget(message: message, onRetry: _loadDashboardData),
      systemHealthLoaded: (_) => const _LoadingWidget(),
      userStatisticsLoaded: (_) => const _LoadingWidget(),
      alertStatisticsLoaded: (_) => const _LoadingWidget(),
      moderationStatisticsLoaded: (_) => const _LoadingWidget(),
      logsLoaded: (_) => const _LoadingWidget(),
      performanceMetricsLoaded: (_) => const _LoadingWidget(),
      exporting: () => const _LoadingWidget(),
      dataExported: (_, __, ___) => const _LoadingWidget(),
    );
  }

  Widget _buildUsersTab() {
    return const UserManagementScreen();
  }

  Widget _buildModerationTab() {
    return const ModerationScreen();
  }

  Widget _buildSystemTab(AdminState state) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<AdminBloc>().add(const AdminSystemHealthLoadRequested());
        context.read<AdminBloc>().add(const AdminPerformanceMetricsLoadRequested());
      },
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSystemHealthCard(),
          const SizedBox(height: 16),
          _buildPerformanceCard(),
          const SizedBox(height: 16),
          _buildLogsCard(),
        ],
      ),
    );
  }

  Widget _buildSystemHealthCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'État du système',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            GradientButton(
              text: 'Vérifier l\'état du système',
              onPressed: () {
                context.read<AdminBloc>().add(const AdminSystemHealthLoadRequested());
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPerformanceCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Métriques de performance',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            GradientButton(
              text: 'Voir les métriques',
              onPressed: () {
                context.read<AdminBloc>().add(const AdminPerformanceMetricsLoadRequested());
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogsCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Journaux système',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            GradientButton(
              text: 'Voir les logs récents',
              onPressed: () {
                context.read<AdminBloc>().add(
                  const AdminLogsLoadRequested(limit: 50, level: 'info'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  final DashboardMetrics metrics;

  const _DashboardContent({required this.metrics});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<AdminBloc>().add(const AdminDashboardLoadRequested());
      },
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildMetricsGrid(),
          const SizedBox(height: 24),
          _buildChartsSection(),
          const SizedBox(height: 24),
          _buildHotspotsSection(),
        ],
      ),
    );
  }

  Widget _buildMetricsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.2,
      children: [
        _buildMetricCard(
          'Utilisateurs totaux',
          metrics.totalUsers.toString(),
          Icons.people,
          AppColors.orange,
        ),
        _buildMetricCard(
          'Utilisateurs actifs',
          metrics.activeUsers.toString(),
          Icons.people_alt,
          AppColors.green,
        ),
        _buildMetricCard(
          'Alertes totales',
          metrics.totalAlerts.toString(),
          Icons.warning,
          AppColors.gold,
        ),
        _buildMetricCard(
          'Alertes actives',
          metrics.activeAlerts.toString(),
          Icons.notifications_active,
          AppColors.orange,
        ),
        _buildMetricCard(
          'Alertes résolues',
          metrics.resolvedAlerts.toString(),
          Icons.check_circle,
          AppColors.green,
        ),
        _buildMetricCard(
          'En modération',
          metrics.pendingModerations.toString(),
          Icons.gavel,
          AppColors.brown,
        ),
      ],
    );
  }

  Widget _buildMetricCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.grey600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChartsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Répartition des alertes',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        if (metrics.alertsByType != null) ...[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Par type:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ...metrics.alertsByType!.entries.map((entry) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(_getAlertTypeLabel(entry.key)),
                        Text(entry.value.toString(), style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  )),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildHotspotsSection() {
    if (metrics.hotspots == null || metrics.hotspots!.isEmpty) {
      return const SizedBox();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Points chauds',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        ...metrics.hotspots!.map((hotspot) => Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: _getRiskColor(hotspot.riskScore),
              child: Text(
                hotspot.alertCount.toString(),
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            title: Text(hotspot.name),
            subtitle: Text('Score de risque: ${hotspot.riskScore.toStringAsFixed(1)}'),
            trailing: IconButton(
              icon: const Icon(Icons.location_on),
              onPressed: () {
                // Navigation vers la carte avec ce point
              },
            ),
          ),
        )),
      ],
    );
  }

  String _getAlertTypeLabel(String type) {
    switch (type) {
      case 'child':
        return 'Enfant 👶';
      case 'adult':
        return 'Adulte 👨';
      case 'vehicle':
        return 'Véhicule 🚗';
      default:
        return type;
    }
  }

  Color _getRiskColor(double riskScore) {
    if (riskScore >= 8.0) return Colors.red;
    if (riskScore >= 6.0) return Colors.orange;
    if (riskScore >= 4.0) return Colors.yellow;
    return Colors.green;
  }
}

class _LoadingWidget extends StatelessWidget {
  const _LoadingWidget();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(color: AppColors.orange),
    );
  }
}

class _ErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorWidget({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: AppColors.orange,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            GradientButton(
              text: 'Réessayer',
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }
}