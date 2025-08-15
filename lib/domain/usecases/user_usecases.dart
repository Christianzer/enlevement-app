import 'dart:io';
import '../entities/user_entity.dart';
import '../repositories/user_repository.dart';

class GetCurrentUserUseCase {
  final UserRepository _repository;

  GetCurrentUserUseCase(this._repository);

  Future<UserEntity> call() async {
    return await _repository.getCurrentUser();
  }
}

class UpdateProfileUseCase {
  final UserRepository _repository;

  UpdateProfileUseCase(this._repository);

  Future<UserEntity> call({
    String? firstName,
    String? lastName,
    String? phone,
    File? profilePicture,
  }) async {
    // Validation
    if (firstName != null && firstName.trim().length < 2) {
      throw Exception('Le prénom doit contenir au moins 2 caractères');
    }
    
    if (lastName != null && lastName.trim().length < 2) {
      throw Exception('Le nom doit contenir au moins 2 caractères');
    }
    
    if (phone != null && !_isValidPhone(phone)) {
      throw Exception('Format de téléphone invalide');
    }
    
    if (profilePicture != null) {
      if (!profilePicture.existsSync()) {
        throw Exception('Fichier image non trouvé');
      }
      
      // Vérifier la taille (max 5MB)
      final fileSize = await profilePicture.length();
      if (fileSize > 5 * 1024 * 1024) {
        throw Exception('L\'image est trop volumineuse (max 5MB)');
      }
      
      // Vérifier le format
      final extension = profilePicture.path.split('.').last.toLowerCase();
      if (!['jpg', 'jpeg', 'png', 'webp'].contains(extension)) {
        throw Exception('Format d\'image non supporté (JPG, PNG, WEBP uniquement)');
      }
    }

    return await _repository.updateProfile(
      firstName: firstName?.trim(),
      lastName: lastName?.trim(),
      phone: phone?.replaceAll(' ', ''),
      profilePicture: profilePicture,
    );
  }

  bool _isValidPhone(String phone) {
    // Format pour Côte d'Ivoire : +225 ou 0 suivi de 8-10 chiffres
    return RegExp(r'^(\+225|0)[0-9]{8,10}$').hasMatch(phone.replaceAll(' ', ''));
  }
}

class UpdateLocationUseCase {
  final UserRepository _repository;

  UpdateLocationUseCase(this._repository);

  Future<void> call(double latitude, double longitude) async {
    if (latitude < -90 || latitude > 90) {
      throw Exception('Latitude invalide');
    }
    
    if (longitude < -180 || longitude > 180) {
      throw Exception('Longitude invalide');
    }

    await _repository.updateLocation(latitude, longitude);
  }
}

class UpdateFcmTokenUseCase {
  final UserRepository _repository;

  UpdateFcmTokenUseCase(this._repository);

  Future<void> call(String fcmToken) async {
    if (fcmToken.trim().isEmpty) {
      throw Exception('Token FCM requis');
    }

    await _repository.updateFcmToken(fcmToken);
  }
}

class GetNearbyUsersUseCase {
  final UserRepository _repository;

  GetNearbyUsersUseCase(this._repository);

  Future<List<UserEntity>> call(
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
    
    if (radiusKm <= 0 || radiusKm > 100) {
      throw Exception('Le rayon doit être entre 1 et 100 km');
    }

    return await _repository.getNearbyUsers(latitude, longitude, radiusKm);
  }
}

class UpdateProfilePictureUseCase {
  final UserRepository _repository;

  UpdateProfilePictureUseCase(this._repository);

  Future<void> call(File image) async {
    if (!image.existsSync()) {
      throw Exception('Fichier image non trouvé');
    }
    
    // Vérifier la taille (max 5MB)
    final fileSize = await image.length();
    if (fileSize > 5 * 1024 * 1024) {
      throw Exception('L\'image est trop volumineuse (max 5MB)');
    }
    
    // Vérifier le format
    final extension = image.path.split('.').last.toLowerCase();
    if (!['jpg', 'jpeg', 'png', 'webp'].contains(extension)) {
      throw Exception('Format d\'image non supporté (JPG, PNG, WEBP uniquement)');
    }

    await _repository.updateProfilePicture(image);
  }
}

class DeleteAccountUseCase {
  final UserRepository _repository;

  DeleteAccountUseCase(this._repository);

  Future<void> call() async {
    await _repository.deleteAccount();
  }
}