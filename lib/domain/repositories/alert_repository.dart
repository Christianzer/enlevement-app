import 'dart:io';
import '../entities/alert_entity.dart';

abstract class AlertRepository {
  Future<AlertEntity> createAlert({
    required String personName,
    required int personAge,
    required String description,
    required String lastSeenLocation,
    required double latitude,
    required double longitude,
    required String alertType,
    required File photo,
  });
  
  Future<List<AlertEntity>> getAlerts({
    int page = 1,
    int limit = 20,
    String? status,
    String? search,
  });
  
  Future<List<AlertEntity>> getMyAlerts();
  
  Future<List<AlertEntity>> getNearbyAlerts(
    double latitude,
    double longitude,
    double radiusKm,
  );
  
  Future<AlertEntity> getAlertById(String id);
  
  Future<AlertEntity> updateAlert(String id, {
    String? description,
    String? status,
    String? resolution,
  });
  
  Future<AlertEntity> updateAlertStatus(String id, String status, String? resolution);
  
  Future<void> shareAlert(String id);
  
  Future<void> deleteAlert(String id);
  
  Stream<List<AlertEntity>> watchNearbyAlerts(
    double latitude,
    double longitude,
    double radiusKm,
  );
}