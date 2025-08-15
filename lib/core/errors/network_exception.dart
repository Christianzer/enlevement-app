import 'package:freezed_annotation/freezed_annotation.dart';

part 'network_exception.freezed.dart';

@freezed
class NetworkException with _$NetworkException implements Exception {
  const NetworkException._();
  
  const factory NetworkException.requestTimeout() = RequestTimeout;
  const factory NetworkException.noConnection() = NoConnection;
  const factory NetworkException.badRequest() = BadRequest;
  const factory NetworkException.unauthorized() = Unauthorized;
  const factory NetworkException.forbidden() = Forbidden;
  const factory NetworkException.notFound() = NotFound;
  const factory NetworkException.internalServerError() = InternalServerError;
  const factory NetworkException.badGateway() = BadGateway;
  const factory NetworkException.serviceUnavailable() = ServiceUnavailable;
  const factory NetworkException.gatewayTimeout() = GatewayTimeout;
  const factory NetworkException.unknown(String message) = Unknown;

  static NetworkException fromStatusCode(int statusCode, [String? message]) {
    switch (statusCode) {
      case 400:
        return const NetworkException.badRequest();
      case 401:
        return const NetworkException.unauthorized();
      case 403:
        return const NetworkException.forbidden();
      case 404:
        return const NetworkException.notFound();
      case 500:
        return const NetworkException.internalServerError();
      case 502:
        return const NetworkException.badGateway();
      case 503:
        return const NetworkException.serviceUnavailable();
      case 504:
        return const NetworkException.gatewayTimeout();
      default:
        return NetworkException.unknown(message ?? 'Unknown error occurred');
    }
  }

  String get message {
    return when(
      requestTimeout: () => 'La requête a pris trop de temps',
      noConnection: () => 'Pas de connexion Internet',
      badRequest: () => 'Requête invalide',
      unauthorized: () => 'Non autorisé',
      forbidden: () => 'Accès interdit',
      notFound: () => 'Ressource non trouvée',
      internalServerError: () => 'Erreur du serveur',
      badGateway: () => 'Passerelle défaillante',
      serviceUnavailable: () => 'Service indisponible',
      gatewayTimeout: () => 'Délai d\'attente de la passerelle dépassé',
      unknown: (message) => message,
    );
  }
}