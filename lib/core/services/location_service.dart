import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:permission_handler/permission_handler.dart';

class LocationService {
  static final LocationService _instance = LocationService._internal();
  factory LocationService() => _instance;
  LocationService._internal();

  StreamController<Position>? _positionController;
  StreamController<String>? _addressController;
  StreamSubscription<Position>? _positionSubscription;
  Timer? _backgroundTimer;

  Position? _lastKnownPosition;
  String? _lastKnownAddress;
  bool _isBackgroundTrackingEnabled = false;

  Stream<Position> get positionStream => _positionController?.stream ?? const Stream.empty();
  Stream<String> get addressStream => _addressController?.stream ?? const Stream.empty();

  Position? get lastKnownPosition => _lastKnownPosition;
  String? get lastKnownAddress => _lastKnownAddress;
  bool get isBackgroundTrackingEnabled => _isBackgroundTrackingEnabled;

  Future<bool> checkPermissions() async {
    LocationPermission permission = await Geolocator.checkPermission();
    
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      await openAppSettings();
      return false;
    }

    return permission == LocationPermission.always || 
           permission == LocationPermission.whileInUse;
  }

  Future<bool> checkAndRequestBackgroundPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    
    if (permission != LocationPermission.always) {
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.always) {
        return false;
      }
    }

    final backgroundPermission = await Permission.locationAlways.request();
    return backgroundPermission == PermissionStatus.granted;
  }

  Future<bool> isLocationServiceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  Future<Position?> getCurrentPosition({
    LocationAccuracy accuracy = LocationAccuracy.high,
    Duration timeout = const Duration(seconds: 15),
  }) async {
    try {
      final hasPermission = await checkPermissions();
      if (!hasPermission) return null;

      final isEnabled = await isLocationServiceEnabled();
      if (!isEnabled) {
        await Geolocator.openLocationSettings();
        return null;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: accuracy,
        timeLimit: timeout,
      );

      _lastKnownPosition = position;
      _updateAddress(position);

      return position;
    } catch (e) {
      print('Erreur lors de l\'obtention de la position: $e');
      return null;
    }
  }

  Future<String?> getAddressFromPosition(Position position) async {
    try {
      final placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
        localeIdentifier: 'fr_FR',
      );

      if (placemarks.isNotEmpty) {
        final placemark = placemarks.first;
        final address = [
          placemark.name,
          placemark.street,
          placemark.locality,
          placemark.subAdministrativeArea,
          placemark.administrativeArea,
          placemark.country,
        ].where((element) => element != null && element.isNotEmpty).join(', ');

        return address.isNotEmpty ? address : 'Adresse inconnue';
      }
    } catch (e) {
      print('Erreur lors de la géocoding inverse: $e');
    }

    return 'Adresse non disponible';
  }

  void startRealTimeTracking({
    LocationAccuracy accuracy = LocationAccuracy.high,
    int distanceFilterMeters = 10,
    int timeIntervalSeconds = 30,
  }) {
    if (_positionController != null) {
      stopRealTimeTracking();
    }

    _positionController = StreamController<Position>.broadcast();
    _addressController = StreamController<String>.broadcast();

    final locationSettings = LocationSettings(
      accuracy: accuracy,
      distanceFilter: distanceFilterMeters,
      timeLimit: Duration(seconds: timeIntervalSeconds),
    );

    _positionSubscription = Geolocator.getPositionStream(
      locationSettings: locationSettings,
    ).listen(
      (Position position) {
        _lastKnownPosition = position;
        _positionController?.add(position);
        _updateAddress(position);
      },
      onError: (error) {
        print('Erreur dans le stream de position: $error');
      },
    );
  }

  void stopRealTimeTracking() {
    _positionSubscription?.cancel();
    _positionSubscription = null;
    _positionController?.close();
    _positionController = null;
    _addressController?.close();
    _addressController = null;
  }

  Future<void> startBackgroundTracking({
    int intervalMinutes = 5,
    LocationAccuracy accuracy = LocationAccuracy.balanced,
  }) async {
    final hasBackgroundPermission = await checkAndRequestBackgroundPermission();
    if (!hasBackgroundPermission) {
      throw Exception('Permission de localisation en arrière-plan requise');
    }

    _isBackgroundTrackingEnabled = true;
    
    _backgroundTimer?.cancel();
    _backgroundTimer = Timer.periodic(
      Duration(minutes: intervalMinutes),
      (timer) async {
        if (_isBackgroundTrackingEnabled) {
          final position = await getCurrentPosition(accuracy: accuracy);
          if (position != null) {
            await _sendBackgroundLocationUpdate(position);
          }
        }
      },
    );
  }

  void stopBackgroundTracking() {
    _isBackgroundTrackingEnabled = false;
    _backgroundTimer?.cancel();
    _backgroundTimer = null;
  }

  Future<void> _sendBackgroundLocationUpdate(Position position) async {
    try {
      // Envoyer la position au serveur via l'API
      await saveLocationToHistory(position);
      // TODO: Ajouter appel API pour mettre à jour la position utilisateur
      // await UserRepository().updateLocation(position.latitude, position.longitude);
      print('Position en arrière-plan mise à jour: ${position.latitude}, ${position.longitude}');
    } catch (e) {
      print('Erreur lors de l\'envoi de la position en arrière-plan: $e');
    }
  }

  Future<void> _updateAddress(Position position) async {
    try {
      final address = await getAddressFromPosition(position);
      if (address != null) {
        _lastKnownAddress = address;
        _addressController?.add(address);
      }
    } catch (e) {
      print('Erreur lors de la mise à jour de l\'adresse: $e');
    }
  }

  double calculateDistance(Position start, Position end) {
    return Geolocator.distanceBetween(
      start.latitude,
      start.longitude,
      end.latitude,
      end.longitude,
    );
  }

  double calculateBearing(Position start, Position end) {
    return Geolocator.bearingBetween(
      start.latitude,
      start.longitude,
      end.latitude,
      end.longitude,
    );
  }

  bool isWithinRadius(Position center, Position point, double radiusMeters) {
    final distance = calculateDistance(center, point);
    return distance <= radiusMeters;
  }

  Future<List<Position>> getLocationHistory() async {
    // TODO: Implémenter la récupération de l'historique depuis le stockage local
    return [];
  }

  Future<void> saveLocationToHistory(Position position) async {
    // TODO: Implémenter la sauvegarde dans le stockage local (Hive)
    print('Sauvegarde de la position: ${position.latitude}, ${position.longitude}');
  }

  void dispose() {
    stopRealTimeTracking();
    stopBackgroundTracking();
  }
}

class LocationException implements Exception {
  final String message;
  const LocationException(this.message);

  @override
  String toString() => 'LocationException: $message';
}

class LocationSettings {
  final LocationAccuracy accuracy;
  final int distanceFilter;
  final Duration timeLimit;

  const LocationSettings({
    this.accuracy = LocationAccuracy.high,
    this.distanceFilter = 10,
    this.timeLimit = const Duration(seconds: 30),
  });
}

enum LocationAccuracy {
  lowest,
  low,
  medium,
  high,
  best,
  bestForNavigation,
  reduced,
  balanced,
}