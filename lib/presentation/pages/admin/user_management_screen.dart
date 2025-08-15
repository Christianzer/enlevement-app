import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/user_model.dart';
import '../../blocs/admin/admin_bloc.dart';
import '../../widgets/gradient_button.dart';

class UserManagementScreen extends StatefulWidget {
  const UserManagementScreen({super.key});

  @override
  State<UserManagementScreen> createState() => _UserManagementScreenState();
}

class _UserManagementScreenState extends State<UserManagementScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'all';
  List<UserModel> _filteredUsers = [];

  @override
  void initState() {
    super.initState();
    _loadUserStatistics();
  }

  void _loadUserStatistics() {
    context.read<AdminBloc>().add(const AdminUserStatisticsLoadRequested());
  }

  void _filterUsers(List<UserModel> users) {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredUsers = users.where((user) {
        final matchesSearch = user.email.toLowerCase().contains(query) ||
            user.firstName.toLowerCase().contains(query) ||
            user.lastName.toLowerCase().contains(query);

        final matchesFilter = _selectedFilter == 'all' ||
            (_selectedFilter == 'active' && user.isActive) ||
            (_selectedFilter == 'inactive' && !user.isActive) ||
            (_selectedFilter == 'verified' && user.isEmailVerified) ||
            (_selectedFilter == 'unverified' && !user.isEmailVerified);

        return matchesSearch && matchesFilter;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          _buildHeader(),
          _buildSearchAndFilters(),
          Expanded(
            child: BlocBuilder<AdminBloc, AdminState>(
              builder: (context, state) {
                return state.when(
                  initial: () => const _LoadingWidget(),
                  loading: () => const _LoadingWidget(),
                  userStatisticsLoaded: (statistics) => _buildUserStatistics(statistics),
                  error: (message) => _ErrorWidget(
                    message: message,
                    onRetry: _loadUserStatistics,
                  ),
                  dashboardLoaded: (_) => const _LoadingWidget(),
                  systemHealthLoaded: (_) => const _LoadingWidget(),
                  alertStatisticsLoaded: (_) => const _LoadingWidget(),
                  moderationStatisticsLoaded: (_) => const _LoadingWidget(),
                  logsLoaded: (_) => const _LoadingWidget(),
                  performanceMetricsLoaded: (_) => const _LoadingWidget(),
                  exporting: () => const _LoadingWidget(),
                  dataExported: (_, __, ___) => const _LoadingWidget(),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showExportDialog,
        backgroundColor: AppColors.orange,
        icon: const Icon(Icons.download, color: Colors.white),
        label: const Text('Exporter', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.orange, AppColors.orange.withOpacity(0.8)],
        ),
      ),
      child: const Row(
        children: [
          Icon(Icons.people, color: Colors.white, size: 32),
          SizedBox(width: 16),
          Text(
            'Gestion des utilisateurs',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Rechercher par nom ou email...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onChanged: (_) => _filterUsers([]), // TODO: Pass actual users list
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterChip('Tous', 'all'),
                _buildFilterChip('Actifs', 'active'),
                _buildFilterChip('Inactifs', 'inactive'),
                _buildFilterChip('Vérifiés', 'verified'),
                _buildFilterChip('Non vérifiés', 'unverified'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final isSelected = _selectedFilter == value;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            _selectedFilter = value;
          });
          _filterUsers([]); // TODO: Pass actual users list
        },
        selectedColor: AppColors.orange.withOpacity(0.2),
        checkmarkColor: AppColors.orange,
      ),
    );
  }

  Widget _buildUserStatistics(statistics) {
    return RefreshIndicator(
      onRefresh: () async => _loadUserStatistics(),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildStatisticsCards(statistics),
          const SizedBox(height: 24),
          _buildUsersList(),
        ],
      ),
    );
  }

  Widget _buildStatisticsCards(statistics) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildStatCard(
          'Total',
          statistics.total.toString(),
          Icons.people,
          AppColors.orange,
        ),
        _buildStatCard(
          'Actifs',
          statistics.active.toString(),
          Icons.people_alt,
          AppColors.green,
        ),
        _buildStatCard(
          'Vérifiés',
          statistics.verified.toString(),
          Icons.verified_user,
          AppColors.gold,
        ),
        _buildStatCard(
          'Nouveaux ce mois',
          statistics.newThisMonth.toString(),
          Icons.trending_up,
          AppColors.brown,
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 24, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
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

  Widget _buildUsersList() {
    // Mock data for demonstration - in real implementation, this would come from the BLoC
    final mockUsers = [
      UserModel(
        id: '1',
        email: 'user1@example.com',
        firstName: 'Jean',
        lastName: 'Dupont',
        phone: '+225 01 02 03 04',
        isActive: true,
        isEmailVerified: true,
        role: 'user',
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        updatedAt: DateTime.now(),
      ),
      UserModel(
        id: '2',
        email: 'user2@example.com',
        firstName: 'Marie',
        lastName: 'Martin',
        phone: '+225 05 06 07 08',
        isActive: false,
        isEmailVerified: true,
        role: 'user',
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
        updatedAt: DateTime.now(),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Liste des utilisateurs',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        ...mockUsers.map((user) => _buildUserCard(user)),
      ],
    );
  }

  Widget _buildUserCard(UserModel user) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ExpansionTile(
        leading: CircleAvatar(
          backgroundColor: user.isActive ? AppColors.green : AppColors.grey400,
          child: Text(
            user.firstName[0].toUpperCase(),
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text('${user.firstName} ${user.lastName}'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(user.email),
            Row(
              children: [
                Icon(
                  user.isEmailVerified ? Icons.verified : Icons.warning,
                  size: 16,
                  color: user.isEmailVerified ? AppColors.green : AppColors.orange,
                ),
                const SizedBox(width: 4),
                Text(
                  user.isEmailVerified ? 'Vérifié' : 'Non vérifié',
                  style: TextStyle(
                    color: user.isEmailVerified ? AppColors.green : AppColors.orange,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(width: 16),
                Icon(
                  user.isActive ? Icons.circle : Icons.circle_outlined,
                  size: 12,
                  color: user.isActive ? AppColors.green : AppColors.grey400,
                ),
                const SizedBox(width: 4),
                Text(
                  user.isActive ? 'Actif' : 'Inactif',
                  style: TextStyle(
                    color: user.isActive ? AppColors.green : AppColors.grey600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildUserDetailRow('ID', user.id),
                _buildUserDetailRow('Téléphone', user.phone),
                _buildUserDetailRow('Rôle', user.role),
                _buildUserDetailRow('Créé le', _formatDate(user.createdAt)),
                _buildUserDetailRow('Dernière mise à jour', _formatDate(user.updatedAt)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: GradientButton(
                        text: user.isActive ? 'Désactiver' : 'Activer',
                        onPressed: () => _toggleUserStatus(user),
                        backgroundColor: user.isActive ? Colors.red : AppColors.green,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.visibility),
                        label: const Text('Détails'),
                        onPressed: () => _showUserDetails(user),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute}';
  }

  void _toggleUserStatus(UserModel user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(user.isActive ? 'Désactiver l\'utilisateur' : 'Activer l\'utilisateur'),
        content: Text(
          user.isActive
              ? 'Êtes-vous sûr de vouloir désactiver ${user.firstName} ${user.lastName}?'
              : 'Êtes-vous sûr de vouloir activer ${user.firstName} ${user.lastName}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Implement user status toggle
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    user.isActive 
                        ? 'Utilisateur désactivé avec succès'
                        : 'Utilisateur activé avec succès',
                  ),
                  backgroundColor: AppColors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: user.isActive ? Colors.red : AppColors.green,
            ),
            child: Text(user.isActive ? 'Désactiver' : 'Activer'),
          ),
        ],
      ),
    );
  }

  void _showUserDetails(UserModel user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('${user.firstName} ${user.lastName}'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDetailItem('Email', user.email),
              _buildDetailItem('Téléphone', user.phone),
              _buildDetailItem('Statut', user.isActive ? 'Actif' : 'Inactif'),
              _buildDetailItem('Email vérifié', user.isEmailVerified ? 'Oui' : 'Non'),
              _buildDetailItem('Rôle', user.role),
              _buildDetailItem('Membre depuis', _formatDate(user.createdAt)),
            ],
          ),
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

  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  void _showExportDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Exporter les données utilisateurs'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Choisissez le format d\'export:'),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.table_chart),
                    label: const Text('CSV'),
                    onPressed: () {
                      Navigator.pop(context);
                      _exportData('csv');
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.description),
                    label: const Text('JSON'),
                    onPressed: () {
                      Navigator.pop(context);
                      _exportData('json');
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
        ],
      ),
    );
  }

  void _exportData(String format) {
    context.read<AdminBloc>().add(
      AdminExportDataRequested(
        dataType: 'users',
        format: format,
        startDate: null,
        endDate: null,
      ),
    );
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Export $format en cours...'),
        backgroundColor: AppColors.orange,
      ),
    );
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