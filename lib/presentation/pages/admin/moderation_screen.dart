import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/alert_model.dart';
import '../../blocs/alerts/alerts_bloc.dart';
import '../../widgets/gradient_button.dart';

class ModerationScreen extends StatefulWidget {
  const ModerationScreen({super.key});

  @override
  State<ModerationScreen> createState() => _ModerationScreenState();
}

class _ModerationScreenState extends State<ModerationScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadPendingAlerts();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _loadPendingAlerts() {
    context.read<AlertsBloc>().add(const AlertsLoadRequested(status: 'pending'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          _buildSearchBar(),
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildPendingTab(),
                _buildReportsTab(),
                _buildApprovedTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            offset: Offset(0, 2),
            blurRadius: 4,
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        decoration: const InputDecoration(
          hintText: 'Rechercher par ID, description, lieu...',
          prefixIcon: Icon(Icons.search, color: AppColors.grey400),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            borderSide: BorderSide(color: AppColors.grey300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            borderSide: BorderSide(color: AppColors.grey300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            borderSide: BorderSide(color: AppColors.orange),
          ),
          filled: true,
          fillColor: AppColors.grey50,
        ),
        onChanged: (value) {
          // TODO: Implement search functionality
        },
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      color: AppColors.white,
      child: TabBar(
        controller: _tabController,
        labelColor: AppColors.orange,
        unselectedLabelColor: AppColors.grey600,
        indicatorColor: AppColors.orange,
        tabs: const [
          Tab(text: 'En attente', icon: Icon(Icons.hourglass_empty)),
          Tab(text: 'Signalées', icon: Icon(Icons.flag)),
          Tab(text: 'Approuvées', icon: Icon(Icons.check_circle)),
        ],
      ),
    );
  }

  Widget _buildPendingTab() {
    return BlocBuilder<AlertsBloc, AlertsState>(
      builder: (context, state) {
        return state.when(
          initial: () => const _LoadingWidget(),
          loading: () => const _LoadingWidget(),
          loaded: (alerts) => _buildAlertsList(
            alerts.where((alert) => alert.status == 'pending').toList(),
            isPending: true,
          ),
          error: (message) => _ErrorWidget(
            message: message,
            onRetry: _loadPendingAlerts,
          ),
          alertCreated: (_) => const _LoadingWidget(),
          alertUpdated: (_) => const _LoadingWidget(),
          alertDeleted: (_) => const _LoadingWidget(),
        );
      },
    );
  }

  Widget _buildReportsTab() {
    return BlocBuilder<AlertsBloc, AlertsState>(
      builder: (context, state) {
        return state.when(
          initial: () => const _LoadingWidget(),
          loading: () => const _LoadingWidget(),
          loaded: (alerts) => _buildAlertsList(
            alerts.where((alert) => alert.isReported == true).toList(),
            isReported: true,
          ),
          error: (message) => _ErrorWidget(
            message: message,
            onRetry: _loadPendingAlerts,
          ),
          alertCreated: (_) => const _LoadingWidget(),
          alertUpdated: (_) => const _LoadingWidget(),
          alertDeleted: (_) => const _LoadingWidget(),
        );
      },
    );
  }

  Widget _buildApprovedTab() {
    return BlocBuilder<AlertsBloc, AlertsState>(
      builder: (context, state) {
        return state.when(
          initial: () => const _LoadingWidget(),
          loading: () => const _LoadingWidget(),
          loaded: (alerts) => _buildAlertsList(
            alerts.where((alert) => alert.status == 'active').toList(),
            isApproved: true,
          ),
          error: (message) => _ErrorWidget(
            message: message,
            onRetry: _loadPendingAlerts,
          ),
          alertCreated: (_) => const _LoadingWidget(),
          alertUpdated: (_) => const _LoadingWidget(),
          alertDeleted: (_) => const _LoadingWidget(),
        );
      },
    );
  }

  Widget _buildAlertsList(
    List<AlertModel> alerts, {
    bool isPending = false,
    bool isReported = false,
    bool isApproved = false,
  }) {
    if (alerts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isPending
                  ? Icons.hourglass_empty
                  : isReported
                      ? Icons.flag
                      : Icons.check_circle,
              size: 64,
              color: AppColors.grey400,
            ),
            const SizedBox(height: 16),
            Text(
              isPending
                  ? 'Aucune alerte en attente'
                  : isReported
                      ? 'Aucune alerte signalée'
                      : 'Aucune alerte approuvée',
              style: const TextStyle(
                fontSize: 16,
                color: AppColors.grey600,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async => _loadPendingAlerts(),
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: alerts.length,
        itemBuilder: (context, index) {
          final alert = alerts[index];
          return _buildAlertCard(
            alert,
            isPending: isPending,
            isReported: isReported,
            isApproved: isApproved,
          );
        },
      ),
    );
  }

  Widget _buildAlertCard(
    AlertModel alert, {
    bool isPending = false,
    bool isReported = false,
    bool isApproved = false,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAlertHeader(alert),
            const SizedBox(height: 12),
            _buildAlertImage(alert),
            const SizedBox(height: 12),
            _buildAlertDetails(alert),
            const SizedBox(height: 16),
            if (isPending) _buildPendingActions(alert),
            if (isReported) _buildReportedActions(alert),
            if (isApproved) _buildApprovedActions(alert),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertHeader(AlertModel alert) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: _getTypeColor(alert.type),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            _getTypeLabel(alert.type),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const Spacer(),
        Text(
          _formatDate(alert.createdAt),
          style: const TextStyle(
            color: AppColors.grey600,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildAlertImage(AlertModel alert) {
    if (alert.photoUrl == null) return const SizedBox();

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: CachedNetworkImage(
        imageUrl: alert.photoUrl!,
        height: 200,
        width: double.infinity,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          height: 200,
          color: AppColors.grey200,
          child: const Center(
            child: CircularProgressIndicator(color: AppColors.orange),
          ),
        ),
        errorWidget: (context, url, error) => Container(
          height: 200,
          color: AppColors.grey200,
          child: const Center(
            child: Icon(Icons.error, color: AppColors.grey400),
          ),
        ),
      ),
    );
  }

  Widget _buildAlertDetails(AlertModel alert) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          alert.description,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.location_on, size: 16, color: AppColors.grey600),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                alert.location,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.grey600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          'ID: ${alert.id}',
          style: const TextStyle(
            fontSize: 10,
            color: AppColors.grey500,
            fontFamily: 'monospace',
          ),
        ),
      ],
    );
  }

  Widget _buildPendingActions(AlertModel alert) {
    return Row(
      children: [
        Expanded(
          child: GradientButton(
            text: 'Approuver',
            onPressed: () => _approveAlert(alert),
            colors: const [AppColors.green, Color(0xFF45B049)],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton(
            onPressed: () => _rejectAlert(alert),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              side: const BorderSide(color: Colors.red),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            child: const Text('Rejeter'),
          ),
        ),
      ],
    );
  }

  Widget _buildReportedActions(AlertModel alert) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (alert.reportReason != null) ...[
          Text(
            'Raison du signalement: ${alert.reportReason}',
            style: const TextStyle(
              color: Colors.red,
              fontSize: 12,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 8),
        ],
        Row(
          children: [
            Expanded(
              child: GradientButton(
                text: 'Garder l\'alerte',
                onPressed: () => _keepAlert(alert),
                colors: const [AppColors.green, Color(0xFF45B049)],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton(
                onPressed: () => _removeAlert(alert),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: const Text('Supprimer'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildApprovedActions(AlertModel alert) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => _viewDetails(alert),
            icon: const Icon(Icons.visibility),
            label: const Text('Voir détails'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.orange,
              side: const BorderSide(color: AppColors.orange),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => _archiveAlert(alert),
            icon: const Icon(Icons.archive),
            label: const Text('Archiver'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.grey600,
              side: const BorderSide(color: AppColors.grey600),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _approveAlert(AlertModel alert) {
    context.read<AlertsBloc>().add(
      AlertsUpdateRequested(
        alertId: alert.id,
        status: 'active',
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Alerte approuvée'),
        backgroundColor: AppColors.green,
      ),
    );
  }

  void _rejectAlert(AlertModel alert) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rejeter l\'alerte'),
        content: const Text('Êtes-vous sûr de vouloir rejeter cette alerte ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.read<AlertsBloc>().add(
                AlertsUpdateRequested(
                  alertId: alert.id,
                  status: 'rejected',
                ),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Alerte rejetée'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text('Rejeter', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _keepAlert(AlertModel alert) {
    context.read<AlertsBloc>().add(
      AlertsUpdateRequested(
        alertId: alert.id,
        isReported: false,
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Alerte conservée'),
        backgroundColor: AppColors.green,
      ),
    );
  }

  void _removeAlert(AlertModel alert) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer l\'alerte'),
        content: const Text('Cette alerte sera définitivement supprimée.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.read<AlertsBloc>().add(
                AlertsDeleteRequested(alertId: alert.id),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Alerte supprimée'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text('Supprimer', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _viewDetails(AlertModel alert) {
    Navigator.of(context).pushNamed('/alert-detail', arguments: alert.id);
  }

  void _archiveAlert(AlertModel alert) {
    context.read<AlertsBloc>().add(
      AlertsUpdateRequested(
        alertId: alert.id,
        status: 'archived',
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Alerte archivée'),
        backgroundColor: AppColors.grey600,
      ),
    );
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case 'child':
        return AppColors.orange;
      case 'adult':
        return AppColors.green;
      case 'vehicle':
        return AppColors.brown;
      default:
        return AppColors.grey600;
    }
  }

  String _getTypeLabel(String type) {
    switch (type) {
      case 'child':
        return '👶 Enfant';
      case 'adult':
        return '👨 Adulte';
      case 'vehicle':
        return '🚗 Véhicule';
      default:
        return type;
    }
  }

  String _formatDate(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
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