import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/models/alert_model.dart';
import '../../blocs/alerts/alerts_bloc.dart';
import '../../widgets/gradient_button.dart';
import 'alert_detail_screen.dart';
import 'create_alert_screen.dart';

class AlertsListScreen extends StatefulWidget {
  const AlertsListScreen({super.key});

  @override
  State<AlertsListScreen> createState() => _AlertsListScreenState();
}

class _AlertsListScreenState extends State<AlertsListScreen>
    with SingleTickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  
  late TabController _tabController;
  String _selectedFilter = 'all';
  bool _isLoadingMore = false;
  int _currentPage = 1;
  List<AlertModel> _alerts = [];

  final List<Map<String, dynamic>> _filterTabs = [
    {'key': 'all', 'label': 'Toutes', 'icon': Icons.list},
    {'key': AppConstants.alertStatusActive, 'label': 'Actives', 'icon': Icons.warning},
    {'key': AppConstants.alertTypeChild, 'label': 'Enfants', 'icon': Icons.child_care},
    {'key': AppConstants.alertTypeAdult, 'label': 'Adultes', 'icon': Icons.person},
    {'key': AppConstants.alertTypeVehicle, 'label': 'Véhicules', 'icon': Icons.directions_car},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _filterTabs.length, vsync: this);
    _scrollController.addListener(_onScroll);
    _loadAlerts();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey100,
      body: BlocListener<AlertsBloc, AlertsState>(
        listener: (context, state) {
          state.whenOrNull(
            loaded: (alerts) {
              setState(() {
                if (_currentPage == 1) {
                  _alerts = alerts;
                } else {
                  _alerts.addAll(alerts);
                }
                _isLoadingMore = false;
              });
            },
            error: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(message),
                  backgroundColor: AppColors.error,
                ),
              );
              setState(() {
                _isLoadingMore = false;
              });
            },
          );
        },
        child: NestedScrollView(
          controller: _scrollController,
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              _buildAppBar(),
              _buildSearchBar(),
              _buildFilterTabs(),
            ];
          },
          body: _buildAlertsList(),
        ),
      ),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 120,
      floating: false,
      pinned: true,
      elevation: 0,
      backgroundColor: AppColors.orange,
      automaticallyImplyLeading: false,
      flexibleSpace: FlexibleSpaceBar(
        title: const Text(
          'Alertes Enlèvement',
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.orange,
                Color(0xFFFF8A50),
              ],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      Text(
                        '${_alerts.length} alertes',
                        style: TextStyle(
                          color: AppColors.white.withOpacity(0.9),
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: IconButton(
                      onPressed: _refreshAlerts,
                      icon: const Icon(
                        Icons.refresh,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.all(16),
        color: AppColors.white,
        child: TextField(
          controller: _searchController,
          onChanged: _onSearchChanged,
          decoration: InputDecoration(
            hintText: 'Rechercher une alerte...',
            prefixIcon: const Icon(Icons.search, color: AppColors.grey500),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    onPressed: _clearSearch,
                    icon: const Icon(Icons.clear, color: AppColors.grey500),
                  )
                : null,
            filled: true,
            fillColor: AppColors.grey100,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterTabs() {
    return SliverToBoxAdapter(
      child: Container(
        color: AppColors.white,
        child: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: AppColors.orange,
          unselectedLabelColor: AppColors.grey600,
          indicatorColor: AppColors.orange,
          labelStyle: const TextStyle(fontWeight: FontWeight.w600),
          onTap: _onTabChanged,
          tabs: _filterTabs.map((filter) {
            return Tab(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(filter['icon'], size: 18),
                  const SizedBox(width: 8),
                  Text(filter['label']),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildAlertsList() {
    return BlocBuilder<AlertsBloc, AlertsState>(
      builder: (context, state) {
        if (state is AlertsLoading && _alerts.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation(AppColors.orange),
                ),
                SizedBox(height: 16),
                Text(
                  'Chargement des alertes...',
                  style: TextStyle(color: AppColors.grey600),
                ),
              ],
            ),
          );
        }

        if (_alerts.isEmpty) {
          return _buildEmptyState();
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: _alerts.length + (_isLoadingMore ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == _alerts.length) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation(AppColors.orange),
                  ),
                ),
              );
            }
            
            return _buildAlertCard(_alerts[index]);
          },
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.orange.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.search_off,
                size: 40,
                color: AppColors.orange,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Aucune alerte trouvée',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.grey700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Aucune alerte ne correspond à vos critères de recherche.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.grey600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: _clearFilters,
              icon: const Icon(Icons.clear_all),
              label: const Text('Effacer les filtres'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.orange,
                side: const BorderSide(color: AppColors.orange),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertCard(AlertModel alert) {
    final isActive = alert.status == AppConstants.alertStatusActive;
    final cardColor = isActive ? AppColors.white : AppColors.grey50;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: isActive 
            ? Border.all(color: AppColors.error.withOpacity(0.3), width: 1)
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => _showAlertDetails(alert),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildAlertImage(alert),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildAlertInfo(alert),
                  ),
                  _buildStatusBadge(alert),
                ],
              ),
              const SizedBox(height: 12),
              _buildAlertDescription(alert),
              const SizedBox(height: 12),
              _buildAlertFooter(alert),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAlertImage(AlertModel alert) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColors.grey200,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: CachedNetworkImage(
          imageUrl: alert.photo,
          fit: BoxFit.cover,
          placeholder: (context, url) => Container(
            color: AppColors.grey200,
            child: Icon(
              _getTypeIcon(alert.type),
              color: AppColors.grey500,
              size: 32,
            ),
          ),
          errorWidget: (context, url, error) => Container(
            color: AppColors.grey200,
            child: Icon(
              _getTypeIcon(alert.type),
              color: AppColors.grey500,
              size: 32,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAlertInfo(AlertModel alert) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          alert.personName,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.grey900,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Icon(
              _getTypeIcon(alert.type),
              size: 16,
              color: _getTypeColor(alert.type),
            ),
            const SizedBox(width: 4),
            Text(
              '${alert.personAge} ${alert.type == AppConstants.alertTypeVehicle ? '' : 'ans'}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.grey600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            const Icon(
              Icons.location_on,
              size: 16,
              color: AppColors.grey500,
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                alert.lastSeenLocation,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.grey500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatusBadge(AlertModel alert) {
    final isActive = alert.status == AppConstants.alertStatusActive;
    final isResolved = alert.status == AppConstants.alertStatusResolved;
    
    Color backgroundColor;
    Color textColor;
    String text;
    IconData icon;

    if (isActive) {
      backgroundColor = AppColors.error;
      textColor = AppColors.white;
      text = 'ACTIVE';
      icon = Icons.warning;
    } else if (isResolved) {
      backgroundColor = AppColors.success;
      textColor = AppColors.white;
      text = 'RÉSOLUE';
      icon = Icons.check_circle;
    } else {
      backgroundColor = AppColors.grey400;
      textColor = AppColors.white;
      text = 'EN ATTENTE';
      icon = Icons.hourglass_empty;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: textColor),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertDescription(AlertModel alert) {
    return Text(
      alert.description,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        color: AppColors.grey700,
        height: 1.4,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildAlertFooter(AlertModel alert) {
    return Row(
      children: [
        Icon(
          Icons.access_time,
          size: 14,
          color: AppColors.grey500,
        ),
        const SizedBox(width: 4),
        Text(
          _getRelativeTime(alert.createdAt),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.grey500,
          ),
        ),
        const SizedBox(width: 16),
        Icon(
          Icons.visibility,
          size: 14,
          color: AppColors.grey500,
        ),
        const SizedBox(width: 4),
        Text(
          '${alert.viewsCount ?? 0}',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.grey500,
          ),
        ),
        const Spacer(),
        if (alert.status == AppConstants.alertStatusActive)
          GestureDetector(
            onTap: () => _shareAlert(alert),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.share,
                    size: 14,
                    color: AppColors.orange,
                  ),
                  SizedBox(width: 4),
                  Text(
                    'Partager',
                    style: TextStyle(
                      color: AppColors.orange,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton.extended(
      onPressed: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => const CreateAlertScreen(),
            fullscreenDialog: true,
          ),
        );
      },
      backgroundColor: AppColors.error,
      foregroundColor: AppColors.white,
      icon: const Icon(Icons.add_alert),
      label: const Text(
        'NOUVELLE ALERTE',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  IconData _getTypeIcon(String type) {
    switch (type) {
      case AppConstants.alertTypeChild:
        return Icons.child_care;
      case AppConstants.alertTypeAdult:
        return Icons.person;
      case AppConstants.alertTypeVehicle:
        return Icons.directions_car;
      default:
        return Icons.help_outline;
    }
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case AppConstants.alertTypeChild:
        return AppColors.error;
      case AppConstants.alertTypeAdult:
        return AppColors.orange;
      case AppConstants.alertTypeVehicle:
        return AppColors.gold;
      default:
        return AppColors.grey500;
    }
  }

  String _getRelativeTime(DateTime? dateTime) {
    if (dateTime == null) return '';
    
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inMinutes < 1) {
      return 'À l\'instant';
    } else if (difference.inMinutes < 60) {
      return 'Il y a ${difference.inMinutes}min';
    } else if (difference.inHours < 24) {
      return 'Il y a ${difference.inHours}h';
    } else {
      return 'Il y a ${difference.inDays}j';
    }
  }

  void _loadAlerts() {
    _currentPage = 1;
    context.read<AlertsBloc>().add(
      AlertsLoadRequested(
        page: _currentPage,
        limit: 20,
        status: _selectedFilter == 'all' ? null : _selectedFilter,
        type: _getFilterType(_selectedFilter),
        search: _searchController.text.isNotEmpty ? _searchController.text : null,
      ),
    );
  }

  void _loadMoreAlerts() {
    if (!_isLoadingMore) {
      setState(() {
        _isLoadingMore = true;
        _currentPage++;
      });
      
      context.read<AlertsBloc>().add(
        AlertsLoadRequested(
          page: _currentPage,
          limit: 20,
          status: _selectedFilter == 'all' ? null : _selectedFilter,
          type: _getFilterType(_selectedFilter),
          search: _searchController.text.isNotEmpty ? _searchController.text : null,
        ),
      );
    }
  }

  String? _getFilterType(String filter) {
    if (filter == AppConstants.alertTypeChild ||
        filter == AppConstants.alertTypeAdult ||
        filter == AppConstants.alertTypeVehicle) {
      return filter;
    }
    return null;
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _loadMoreAlerts();
    }
  }

  void _onTabChanged(int index) {
    final newFilter = _filterTabs[index]['key'];
    if (_selectedFilter != newFilter) {
      setState(() {
        _selectedFilter = newFilter;
      });
      _loadAlerts();
      HapticFeedback.lightImpact();
    }
  }

  void _onSearchChanged(String value) {
    // Debounce search to avoid too many API calls
    Future.delayed(const Duration(milliseconds: 500), () {
      if (_searchController.text == value) {
        _loadAlerts();
      }
    });
  }

  void _clearSearch() {
    _searchController.clear();
    _loadAlerts();
    HapticFeedback.lightImpact();
  }

  void _clearFilters() {
    setState(() {
      _selectedFilter = 'all';
      _tabController.animateTo(0);
    });
    _searchController.clear();
    _loadAlerts();
    HapticFeedback.lightImpact();
  }

  void _refreshAlerts() {
    _loadAlerts();
    HapticFeedback.lightImpact();
  }

  void _showAlertDetails(AlertModel alert) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => AlertDetailScreen(alert: alert),
      ),
    );
  }

  void _shareAlert(AlertModel alert) {
    HapticFeedback.lightImpact();
    // Trigger share functionality
    context.read<AlertsBloc>().add(
      AlertShareRequested(alertId: alert.id),
    );
  }
}