import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_colors.dart';
import 'home/home_screen.dart';
import 'alerts/alerts_list_screen.dart';
import 'map/map_screen.dart';
import 'profile/profile_screen.dart';
import 'admin/admin_dashboard.dart';
import 'alerts/create_alert_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  bool _isAlertButtonPressed = false;
  
  late AnimationController _alertButtonController;
  late Animation<double> _alertButtonScale;

  final List<Widget> _pages = [
    const HomeScreen(),
    const AlertsListScreen(),
    const MapScreen(),
    const ProfileScreen(),
  ];

  final List<BottomNavigationBarItem> _navItems = [
    const BottomNavigationBarItem(
      icon: Icon(Icons.home_outlined),
      activeIcon: Icon(Icons.home),
      label: 'Accueil',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.list_outlined),
      activeIcon: Icon(Icons.list),
      label: 'Alertes',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.map_outlined),
      activeIcon: Icon(Icons.map),
      label: 'Carte',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.person_outlined),
      activeIcon: Icon(Icons.person),
      label: 'Profil',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _alertButtonController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    
    _alertButtonScale = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _alertButtonController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _alertButtonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          IndexedStack(
            index: _currentIndex,
            children: _pages,
          ),
          _buildFloatingAlertButton(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Container(
            height: 80,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(_navItems.length, (index) {
                final isSelected = _currentIndex == index;
                final item = _navItems[index];
                
                return GestureDetector(
                  onTap: () => _onTabTapped(index),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected 
                          ? AppColors.orange.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          child: isSelected 
                              ? item.activeIcon!
                              : item.icon,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.label!,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                            color: isSelected ? AppColors.orange : AppColors.grey600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFloatingAlertButton() {
    return Positioned(
      bottom: 100,
      right: 20,
      child: GestureDetector(
        onTapDown: (_) {
          setState(() {
            _isAlertButtonPressed = true;
          });
          _alertButtonController.forward();
          HapticFeedback.heavyImpact();
        },
        onTapUp: (_) {
          setState(() {
            _isAlertButtonPressed = false;
          });
          _alertButtonController.reverse();
          _onAlertButtonPressed();
        },
        onTapCancel: () {
          setState(() {
            _isAlertButtonPressed = false;
          });
          _alertButtonController.reverse();
        },
        child: AnimatedBuilder(
          animation: _alertButtonScale,
          builder: (context, child) {
            return Transform.scale(
              scale: _alertButtonScale.value,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      AppColors.error,
                      Color(0xFFFF5722),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.error.withOpacity(0.4),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                      spreadRadius: 2,
                    ),
                    if (_isAlertButtonPressed)
                      BoxShadow(
                        color: AppColors.error.withOpacity(0.6),
                        blurRadius: 20,
                        offset: const Offset(0, 4),
                        spreadRadius: 4,
                      ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(40),
                    onTap: () {}, // Géré par GestureDetector
                    child: const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.warning_rounded,
                            color: AppColors.white,
                            size: 28,
                          ),
                          Text(
                            'SOS',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
    
    // Légère vibration pour le feedback
    HapticFeedback.lightImpact();
  }

  void _onAlertButtonPressed() {
    // Navigation vers l'écran de création d'alerte
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const CreateAlertScreen(),
        fullscreenDialog: true,
      ),
    );
  }
}