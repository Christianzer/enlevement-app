import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  Future<UserEntity> call(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email et mot de passe requis');
    }
    
    if (!_isValidEmail(email)) {
      throw Exception('Format d\'email invalide');
    }
    
    if (password.length < 6) {
      throw Exception('Le mot de passe doit contenir au moins 6 caractères');
    }

    return await _repository.login(email, password);
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
}

class RegisterUseCase {
  final AuthRepository _repository;

  RegisterUseCase(this._repository);

  Future<UserEntity> call({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phone,
  }) async {
    // Validation
    if (email.isEmpty || password.isEmpty || firstName.isEmpty || 
        lastName.isEmpty || phone.isEmpty) {
      throw Exception('Tous les champs sont requis');
    }
    
    if (!_isValidEmail(email)) {
      throw Exception('Format d\'email invalide');
    }
    
    if (password.length < 6) {
      throw Exception('Le mot de passe doit contenir au moins 6 caractères');
    }
    
    if (!_isValidPhone(phone)) {
      throw Exception('Format de téléphone invalide');
    }
    
    if (firstName.length < 2 || lastName.length < 2) {
      throw Exception('Le nom et prénom doivent contenir au moins 2 caractères');
    }

    return await _repository.register(
      email: email,
      password: password,
      firstName: firstName,
      lastName: lastName,
      phone: phone,
    );
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  bool _isValidPhone(String phone) {
    // Format pour Côte d'Ivoire : +225 ou 0 suivi de 8-10 chiffres
    return RegExp(r'^(\+225|0)[0-9]{8,10}$').hasMatch(phone.replaceAll(' ', ''));
  }
}

class LogoutUseCase {
  final AuthRepository _repository;

  LogoutUseCase(this._repository);

  Future<void> call() async {
    await _repository.logout();
  }
}

class GetCurrentUserUseCase {
  final AuthRepository _repository;

  GetCurrentUserUseCase(this._repository);

  Future<UserEntity> call() async {
    return await _repository.getCurrentUser();
  }
}

class CheckAuthStatusUseCase {
  final AuthRepository _repository;

  CheckAuthStatusUseCase(this._repository);

  Future<bool> call() async {
    try {
      final isLoggedIn = await _repository.isLoggedIn();
      if (!isLoggedIn) return false;

      // Essayer de récupérer le profil pour vérifier la validité du token
      await _repository.getCurrentUser();
      return true;
    } catch (e) {
      // Token invalide, essayer de le rafraîchir
      return await _repository.refreshToken();
    }
  }
}

class BiometricAuthUseCase {
  final AuthRepository _repository;

  BiometricAuthUseCase(this._repository);

  Future<bool> authenticate() async {
    return await _repository.authenticateWithBiometrics();
  }

  Future<bool> isAvailable() async {
    return await _repository.isBiometricAvailable();
  }

  Future<void> enable() async {
    if (!await isAvailable()) {
      throw Exception('Authentification biométrique non disponible');
    }
    await _repository.enableBiometricAuth();
  }

  Future<void> disable() async {
    await _repository.disableBiometricAuth();
  }
}

class RefreshTokenUseCase {
  final AuthRepository _repository;

  RefreshTokenUseCase(this._repository);

  Future<bool> call() async {
    return await _repository.refreshToken();
  }
}