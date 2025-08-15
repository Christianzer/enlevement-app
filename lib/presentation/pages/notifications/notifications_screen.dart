import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/models/notification_model.dart';
import '../../blocs/notifications/notifications_bloc.dart';
import '../../widgets/gradient_button.dart';
import '../alerts/alert_detail_screen.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen>
    with SingleTickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  
  List<NotificationModel> _notifications = [];
  bool _isLoadingMore = false;
  bool _hasMore = true;
  int _currentPage = 1;
  int _unreadCount = 0;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    
    _scrollController.addListener(_onScroll);
    _loadNotifications();
    _loadUnreadCount();
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey100,
      body: BlocListener<NotificationsBloc, NotificationsState>(
        listener: (context, state) {
          state.whenOrNull(
            loaded: (notifications, hasMore) {
              setState(() {
                if (_currentPage == 1) {
                  _notifications = notifications;
                } else {
                  _notifications.addAll(notifications);
                }
                _hasMore = hasMore;
                _isLoadingMore = false;
              });
            },
            unreadCountLoaded: (count) {
              setState(() {
                _unreadCount = count;
              });
            },
            allMarkedAsRead: () {
              setState(() {
                _unreadCount = 0;
                for (int i = 0; i < _notifications.length; i++) {
                  _notifications[i] = _notifications[i].copyWith(
                    isRead: true,
                    readAt: DateTime.now(),
                  );
                }
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Toutes les notifications ont été marquées comme lues'),
                  backgroundColor: AppColors.success,
                ),
              );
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
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              _buildAppBar(),
              _buildNotificationsList(),
              if (_isLoadingMore) _buildLoadingIndicator(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 120,
      floating: false,
      pinned: true,
      elevation: 0,
      backgroundColor: AppColors.orange,
      automaticallyImplyLeading: true,
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.arrow_back, color: AppColors.white),
      ),
      actions: [
        if (_unreadCount > 0)
          IconButton(
            onPressed: _markAllAsRead,
            icon: const Icon(Icons.done_all, color: AppColors.white),
            tooltip: 'Tout marquer comme lu',
          ),
        PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert, color: AppColors.white),
          onSelected: _onMenuSelected,
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'mark_all_read',
              child: Row(
                children: [
                  Icon(Icons.mark_email_read, color: AppColors.orange),
                  SizedBox(width: 8),
                  Text('Tout marquer comme lu'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'settings',
              child: Row(
                children: [
                  Icon(Icons.settings, color: AppColors.grey600),
                  SizedBox(width: 8),
                  Text('Paramètres notifications'),
                ],
              ),
            ),
          ],
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        title: const Text(
          'Notifications',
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
                        '${_notifications.length} notifications',
                        style: TextStyle(
                          color: AppColors.white.withOpacity(0.9),
                          fontSize: 16,
                        ),
                      ),
                      if (_unreadCount > 0)
                        Text(
                          '$_unreadCount non lues',
                          style: TextStyle(
                            color: AppColors.white.withOpacity(0.8),
                            fontSize: 14,
                          ),
                        ),
                    ],
                  ),
                  if (_unreadCount > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.error,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '$_unreadCount',
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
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

  Widget _buildNotificationsList() {
    return BlocBuilder<NotificationsBloc, NotificationsState>(
      builder: (context, state) {
        if (state is NotificationsLoading && _notifications.isEmpty) {
          return SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation(AppColors.orange),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Chargement des notifications...',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.grey600,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        if (_notifications.isEmpty) {
          return _buildEmptyState();
        }

        return SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              return _buildNotificationCard(_notifications[index], index);
            },
            childCount: _notifications.length,
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return SliverFillRemaining(
      child: Center(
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
                  Icons.notifications_none,
                  size: 40,
                  color: AppColors.orange,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Aucune notification',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.grey700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Vous serez notifié des nouvelles alertes et mises à jour importantes.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.grey600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationCard(NotificationModel notification, int index) {
    final isUnread = notification.isRead != true;
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isUnread ? AppColors.white : AppColors.grey50,
        borderRadius: BorderRadius.circular(16),
        border: isUnread 
            ? Border.all(color: AppColors.orange.withOpacity(0.3), width: 1)
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Dismissible(
        key: Key(notification.id),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          decoration: BoxDecoration(
            color: AppColors.error,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(
            Icons.delete,
            color: AppColors.white,
            size: 24,
          ),
        ),
        confirmDismiss: (direction) async {
          return await showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Supprimer la notification'),
              content: const Text('Cette action est irréversible.'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text('Annuler'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
                  child: const Text('Supprimer', style: TextStyle(color: AppColors.white)),
                ),
              ],
            ),
          );
        },
        onDismissed: (direction) {
          _deleteNotification(notification.id);
        },
        child: InkWell(
          onTap: () => _onNotificationTapped(notification),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildNotificationIcon(notification),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildNotificationContent(notification),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _getRelativeTime(notification.createdAt),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.grey500,
                      ),
                    ),
                    if (isUnread) ...[
                      const SizedBox(height: 4),
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.orange,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationIcon(NotificationModel notification) {
    IconData icon;
    Color backgroundColor;
    Color iconColor;

    switch (notification.type) {
      case AppConstants.notificationTypeAlert:
        icon = Icons.warning;
        backgroundColor = AppColors.error.withOpacity(0.1);
        iconColor = AppColors.error;
        break;
      case AppConstants.notificationTypeSystem:
        icon = Icons.info;
        backgroundColor = AppColors.info.withOpacity(0.1);
        iconColor = AppColors.info;
        break;
      case AppConstants.notificationTypeBroadcast:
        icon = Icons.campaign;
        backgroundColor = AppColors.orange.withOpacity(0.1);
        iconColor = AppColors.orange;
        break;
      case AppConstants.notificationTypeUpdate:
        icon = Icons.update;
        backgroundColor = AppColors.green.withOpacity(0.1);
        iconColor = AppColors.green;
        break;
      default:
        icon = Icons.notifications;
        backgroundColor = AppColors.grey200;
        iconColor = AppColors.grey600;
    }

    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: notification.imageUrl != null
          ? ClipOval(
              child: CachedNetworkImage(
                imageUrl: notification.imageUrl!,
                fit: BoxFit.cover,
                placeholder: (context, url) => Icon(icon, color: iconColor, size: 24),
                errorWidget: (context, url, error) => Icon(icon, color: iconColor, size: 24),
              ),
            )
          : Icon(icon, color: iconColor, size: 24),
    );
  }

  Widget _buildNotificationContent(NotificationModel notification) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          notification.title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: notification.isRead == true ? FontWeight.w500 : FontWeight.bold,
            color: AppColors.grey900,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          notification.body,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.grey700,
            height: 1.4,
          ),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        if (notification.type == AppConstants.notificationTypeAlert) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.error.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.priority_high, size: 14, color: AppColors.error),
                SizedBox(width: 4),
                Text(
                  'ALERTE URGENTE',
                  style: TextStyle(
                    color: AppColors.error,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildLoadingIndicator() {
    return const SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation(AppColors.orange),
          ),
        ),
      ),
    );
  }

  String _getRelativeTime(DateTime? dateTime) {
    if (dateTime == null) return '';
    
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inMinutes < 1) {
      return 'À l\'instant';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}min';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}j';
    } else {
      return '${(difference.inDays / 7).floor()}sem';
    }
  }

  void _loadNotifications() {
    _currentPage = 1;
    context.read<NotificationsBloc>().add(
      NotificationsLoadRequested(page: _currentPage, limit: 20),
    );
  }

  void _loadMoreNotifications() {
    if (!_isLoadingMore && _hasMore) {
      setState(() {
        _isLoadingMore = true;
        _currentPage++;
      });
      
      context.read<NotificationsBloc>().add(
        NotificationsLoadRequested(page: _currentPage, limit: 20),
      );
    }
  }

  void _loadUnreadCount() {
    context.read<NotificationsBloc>().add(
      const NotificationsUnreadCountRequested(),
    );
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _loadMoreNotifications();
    }
  }

  void _onNotificationTapped(NotificationModel notification) {
    HapticFeedback.lightImpact();
    
    // Mark as read if unread
    if (notification.isRead != true) {
      context.read<NotificationsBloc>().add(
        NotificationMarkAsReadRequested(notificationId: notification.id),
      );
      
      setState(() {
        _unreadCount = (_unreadCount - 1).clamp(0, _unreadCount);
      });
    }

    // Handle navigation based on notification type
    if (notification.alertId != null) {
      // Navigate to alert details
      // For now, show a placeholder since we need the full alert object
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Navigation vers les détails de l\'alerte'),
          backgroundColor: AppColors.info,
        ),
      );
    } else {
      // Show notification details in a dialog
      _showNotificationDetails(notification);
    }
  }

  void _showNotificationDetails(NotificationModel notification) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildNotificationIcon(notification),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      notification.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                notification.body,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Reçu ${_getFullDateTime(notification.createdAt)}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.grey600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getFullDateTime(DateTime? dateTime) {
    if (dateTime == null) return '';
    
    final months = [
      'janvier', 'février', 'mars', 'avril', 'mai', 'juin',
      'juillet', 'août', 'septembre', 'octobre', 'novembre', 'décembre'
    ];
    
    return '${dateTime.day} ${months[dateTime.month - 1]} ${dateTime.year} à ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  void _markAllAsRead() {
    HapticFeedback.lightImpact();
    context.read<NotificationsBloc>().add(
      const NotificationsMarkAllAsReadRequested(),
    );
  }

  void _deleteNotification(String notificationId) {
    context.read<NotificationsBloc>().add(
      NotificationDeleteRequested(notificationId: notificationId),
    );
    
    setState(() {
      _notifications.removeWhere((notification) => notification.id == notificationId);
    });

    HapticFeedback.lightImpact();
  }

  void _onMenuSelected(String value) {
    switch (value) {
      case 'mark_all_read':
        _markAllAsRead();
        break;
      case 'settings':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Paramètres de notifications - En cours de développement'),
            backgroundColor: AppColors.info,
          ),
        );
        break;
    }
  }
}