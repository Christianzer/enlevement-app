import 'dart:io';
import '../entities/alert_entity.dart';
import '../repositories/alert_repository.dart';

class CreateAlertUseCase {
  final AlertRepository _repository;

  CreateAlertUseCase(this._repository);

  Future<AlertEntity> call({
    required String personName,
    required int personAge,
    required String description,
    required String lastSeenLocation,
    required double latitude,
    required double longitude,
    required String alertType,
    required File photo,
  }) async {
    // Validation
    if (personName.trim().isEmpty) {
      throw Exception('Le nom de la personne est requis');
    }
    
    if (personAge <= 0 || personAge > 150) {
      throw Exception('Âge invalide (doit être entre 1 et 150 ans)');
    }
    
    if (description.trim().isEmpty) {
      throw Exception('La description est requise');
    }
    
    if (lastSeenLocation.trim().isEmpty) {
      throw Exception('Le lieu de dernière observation est requis');
    }
    
    if (!['child', 'adult', 'vehicle'].contains(alertType)) {
      throw Exception('Type d\'alerte invalide');
    }
    
    if (!photo.existsSync()) {
      throw Exception('Photo requise');
    }
    
    // Vérifier la taille du fichier (max 10MB)
    final fileSize = await photo.length();
    if (fileSize > 10 * 1024 * 1024) {
      throw Exception('La photo est trop volumineuse (max 10MB)');
    }

    return await _repository.createAlert(
      personName: personName.trim(),
      personAge: personAge,
      description: description.trim(),
      lastSeenLocation: lastSeenLocation.trim(),
      latitude: latitude,
      longitude: longitude,
      alertType: alertType,
      photo: photo,
    );
  }
}

class GetAlertsUseCase {
  final AlertRepository _repository;

  GetAlertsUseCase(this._repository);

  Future<List<AlertEntity>> call({
    int page = 1,
    int limit = 20,
    String? status,
    String? search,
  }) async {
    if (page <= 0) {
      throw Exception('Le numéro de page doit être positif');
    }
    
    if (limit <= 0 || limit > 100) {
      throw Exception('La limite doit être entre 1 et 100');
    }

    return await _repository.getAlerts(
      page: page,
      limit: limit,
      status: status,
      search: search,
    );
  }
}

class GetMyAlertsUseCase {
  final AlertRepository _repository;

  GetMyAlertsUseCase(this._repository);

  Future<List<AlertEntity>> call() async {
    return await _repository.getMyAlerts();
  }
}

class GetNearbyAlertsUseCase {
  final AlertRepository _repository;

  GetNearbyAlertsUseCase(this._repository);

  Future<List<AlertEntity>> call(
    double latitude,
    double longitude,
    double radiusKm,
  ) async {
    if (latitude < -90 || latitude > 90) {
      throw Exception('Latitude invalide');
    }
    
    if (longitude < -180 || longitude > 180) {
      throw Exception('Longitude invalide');
    }
    
    if (radiusKm <= 0 || radiusKm > 1000) {
      throw Exception('Le rayon doit être entre 1 et 1000 km');
    }

    return await _repository.getNearbyAlerts(latitude, longitude, radiusKm);
  }

  Stream<List<AlertEntity>> watch(
    double latitude,
    double longitude,
    double radiusKm,
  ) {
    return _repository.watchNearbyAlerts(latitude, longitude, radiusKm);
  }
}

class GetAlertByIdUseCase {
  final AlertRepository _repository;

  GetAlertByIdUseCase(this._repository);

  Future<AlertEntity> call(String id) async {
    if (id.trim().isEmpty) {
      throw Exception('ID de l\'alerte requis');
    }

    return await _repository.getAlertById(id);
  }
}

class UpdateAlertStatusUseCase {
  final AlertRepository _repository;

  UpdateAlertStatusUseCase(this._repository);

  Future<AlertEntity> call(String id, String status, String? resolution) async {
    if (id.trim().isEmpty) {
      throw Exception('ID de l\'alerte requis');
    }
    
    if (!['active', 'resolved', 'cancelled', 'investigating'].contains(status)) {
      throw Exception('Statut invalide');
    }
    
    if (status == 'resolved' && (resolution == null || resolution.trim().isEmpty)) {
      throw Exception('Une résolution est requise pour marquer l\'alerte comme résolue');
    }

    return await _repository.updateAlertStatus(id, status, resolution);
  }
}

class ShareAlertUseCase {
  final AlertRepository _repository;

  ShareAlertUseCase(this._repository);

  Future<void> call(String id) async {
    if (id.trim().isEmpty) {
      throw Exception('ID de l\'alerte requis');
    }

    await _repository.shareAlert(id);
  }
}

class DeleteAlertUseCase {
  final AlertRepository _repository;

  DeleteAlertUseCase(this._repository);

  Future<void> call(String id) async {
    if (id.trim().isEmpty) {
      throw Exception('ID de l\'alerte requis');
    }

    await _repository.deleteAlert(id);
  }
}

class UpdateAlertUseCase {
  final AlertRepository _repository;

  UpdateAlertUseCase(this._repository);

  Future<AlertEntity> call(String id, {
    String? description,
    String? status,
    String? resolution,
  }) async {
    if (id.trim().isEmpty) {
      throw Exception('ID de l\'alerte requis');
    }
    
    if (description != null && description.trim().isEmpty) {
      throw Exception('La description ne peut pas être vide');
    }
    
    if (status != null && !['active', 'resolved', 'cancelled', 'investigating'].contains(status)) {
      throw Exception('Statut invalide');
    }

    return await _repository.updateAlert(
      id,
      description: description?.trim(),
      status: status,
      resolution: resolution?.trim(),
    );
  }
}