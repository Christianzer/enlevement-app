import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/models/alert_model.dart';
import '../../blocs/alerts/alerts_bloc.dart';
import '../../widgets/gradient_button.dart';
import '../alerts/alert_detail_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final Completer<GoogleMapController> _mapController = Completer();
  final Set<Marker> _markers = {};
  final Set<Circle> _circles = {};
  
  Position? _currentPosition;
  List<AlertModel> _alerts = [];
  String _selectedFilter = 'all';
  bool _showUserLocation = true;
  bool _isLoadingLocation = false;

  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(5.3599517, -3.9581016), // Abidjan, Côte d'Ivoire
    zoom: 12.0,
  );

  final Map<String, String> _filterOptions = {
    'all': 'Toutes',
    AppConstants.alertTypeChild: 'Enfants',
    AppConstants.alertTypeAdult: 'Adultes',
    AppConstants.alertTypeVehicle: 'Véhicules',
    AppConstants.alertStatusActive: 'Actives',
    AppConstants.alertStatusResolved: 'Résolues',
  };

  @override
  void initState() {
    super.initState();
    _requestLocationPermission();
    _loadNearbyAlerts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AlertsBloc, AlertsState>(
        listener: (context, state) {
          state.whenOrNull(
            loaded: (alerts) {
              setState(() {
                _alerts = alerts;
              });
              _updateMarkers();
            },
            error: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(message),
                  backgroundColor: AppColors.error,
                ),
              );
            },
          );
        },
        child: Stack(
          children: [
            _buildMap(),
            _buildHeader(),
            _buildFilterPanel(),
            _buildLocationButton(),
            _buildLegend(),
          ],
        ),
      ),
    );
  }

  Widget _buildMap() {
    return GoogleMap(
      onMapCreated: (GoogleMapController controller) {
        _mapController.complete(controller);
      },
      initialCameraPosition: _initialPosition,
      markers: _markers,
      circles: _circles,
      myLocationEnabled: _showUserLocation,
      myLocationButtonEnabled: false,
      zoomControlsEnabled: false,
      mapToolbarEnabled: false,
      onTap: (LatLng position) {
        // Close any open info windows
        _updateMarkers();
      },
      mapType: MapType.normal,
    );
  }

  Widget _buildHeader() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.white,
              AppColors.white.withOpacity(0.9),
              Colors.transparent,
            ],
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Carte des Alertes',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.grey900,
                    ),
                  ),
                  Text(
                    '${_alerts.length} alertes visibles',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.grey600,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: IconButton(
                onPressed: _refreshAlerts,
                icon: const Icon(
                  Icons.refresh,
                  color: AppColors.orange,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterPanel() {
    return Positioned(
      top: 140,
      left: 20,
      right: 20,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          itemCount: _filterOptions.length,
          itemBuilder: (context, index) {
            final filterKey = _filterOptions.keys.elementAt(index);
            final filterLabel = _filterOptions[filterKey]!;
            final isSelected = _selectedFilter == filterKey;

            return GestureDetector(
              onTap: () => _onFilterChanged(filterKey),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected 
                      ? AppColors.orange 
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    filterLabel,
                    style: TextStyle(
                      color: isSelected 
                          ? AppColors.white 
                          : AppColors.grey700,
                      fontWeight: isSelected 
                          ? FontWeight.w600 
                          : FontWeight.w400,
                      fontSize: 14,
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

  Widget _buildLocationButton() {
    return Positioned(
      bottom: 120,
      right: 20,
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              onPressed: _isLoadingLocation ? null : _centerOnUserLocation,
              icon: _isLoadingLocation
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation(AppColors.orange),
                      ),
                    )
                  : Icon(
                      _showUserLocation ? Icons.my_location : Icons.location_disabled,
                      color: _showUserLocation ? AppColors.orange : AppColors.grey500,
                    ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              onPressed: _toggleUserLocationVisibility,
              icon: Icon(
                _showUserLocation ? Icons.visibility : Icons.visibility_off,
                color: AppColors.green,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegend() {
    return Positioned(
      bottom: 20,
      left: 20,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Légende',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.grey900,
              ),
            ),
            const SizedBox(height: 8),
            _buildLegendItem(Icons.child_care, 'Enfant', AppColors.error),
            _buildLegendItem(Icons.person, 'Adulte', AppColors.orange),
            _buildLegendItem(Icons.directions_car, 'Véhicule', AppColors.gold),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(IconData icon, String label, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.grey700,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _requestLocationPermission() async {
    setState(() {
      _isLoadingLocation = true;
    });

    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always) {
        _getCurrentLocation();
      } else {
        setState(() {
          _showUserLocation = false;
        });
      }
    } catch (e) {
      setState(() {
        _showUserLocation = false;
      });
    } finally {
      setState(() {
        _isLoadingLocation = false;
      });
    }
  }

  Future<void> _getCurrentLocation() async {
    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      
      setState(() {
        _currentPosition = position;
      });

      _loadNearbyAlerts();
    } catch (e) {
      // Handle error silently
    }
  }

  void _loadNearbyAlerts() {
    if (_currentPosition != null) {
      context.read<AlertsBloc>().add(
        AlertsNearbyLoadRequested(
          latitude: _currentPosition!.latitude,
          longitude: _currentPosition!.longitude,
          radius: AppConstants.alertRadius,
        ),
      );
    } else {
      context.read<AlertsBloc>().add(
        const AlertsLoadRequested(page: 1, limit: 50),
      );
    }
  }

  void _updateMarkers() {
    final markers = <Marker>{};
    final circles = <Circle>{};

    for (final alert in _alerts) {
      if (_shouldShowAlert(alert)) {
        final marker = Marker(
          markerId: MarkerId(alert.id),
          position: LatLng(alert.latitude, alert.longitude),
          icon: _getMarkerIcon(alert.type),
          onTap: () => _onMarkerTapped(alert),
          infoWindow: InfoWindow(
            title: alert.personName,
            snippet: '${alert.personAge} ans • ${_getRelativeTime(alert.createdAt)}',
            onTap: () => _showAlertDetails(alert),
          ),
        );

        markers.add(marker);

        // Add circle for alert radius
        circles.add(
          Circle(
            circleId: CircleId('circle_${alert.id}'),
            center: LatLng(alert.latitude, alert.longitude),
            radius: 1000, // 1km radius
            fillColor: _getAlertColor(alert.type).withOpacity(0.1),
            strokeColor: _getAlertColor(alert.type).withOpacity(0.3),
            strokeWidth: 2,
          ),
        );
      }
    }

    setState(() {
      _markers.clear();
      _markers.addAll(markers);
      _circles.clear();
      _circles.addAll(circles);
    });
  }

  bool _shouldShowAlert(AlertModel alert) {
    if (_selectedFilter == 'all') return true;
    if (_selectedFilter == alert.type) return true;
    if (_selectedFilter == alert.status) return true;
    return false;
  }

  BitmapDescriptor _getMarkerIcon(String type) {
    // In a real app, you would load custom marker icons here
    return BitmapDescriptor.defaultMarkerWithHue(
      _getMarkerHue(type),
    );
  }

  double _getMarkerHue(String type) {
    switch (type) {
      case AppConstants.alertTypeChild:
        return BitmapDescriptor.hueRed;
      case AppConstants.alertTypeAdult:
        return BitmapDescriptor.hueOrange;
      case AppConstants.alertTypeVehicle:
        return BitmapDescriptor.hueYellow;
      default:
        return BitmapDescriptor.hueRed;
    }
  }

  Color _getAlertColor(String type) {
    switch (type) {
      case AppConstants.alertTypeChild:
        return AppColors.error;
      case AppConstants.alertTypeAdult:
        return AppColors.orange;
      case AppConstants.alertTypeVehicle:
        return AppColors.gold;
      default:
        return AppColors.error;
    }
  }

  void _onFilterChanged(String filter) {
    setState(() {
      _selectedFilter = filter;
    });
    _updateMarkers();
    HapticFeedback.lightImpact();
  }

  void _onMarkerTapped(AlertModel alert) {
    HapticFeedback.lightImpact();
    // InfoWindow will be shown automatically
  }

  void _showAlertDetails(AlertModel alert) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => AlertDetailScreen(alert: alert),
      ),
    );
  }

  Future<void> _centerOnUserLocation() async {
    if (_currentPosition != null) {
      final controller = await _mapController.future;
      controller.animateCamera(
        CameraUpdate.newLatLngZoom(
          LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
          15.0,
        ),
      );
      HapticFeedback.lightImpact();
    } else {
      _getCurrentLocation();
    }
  }

  void _toggleUserLocationVisibility() {
    setState(() {
      _showUserLocation = !_showUserLocation;
    });
    HapticFeedback.lightImpact();
  }

  void _refreshAlerts() {
    _loadNearbyAlerts();
    HapticFeedback.lightImpact();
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
}