import 'package:dio/dio.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../errors/network_exception.dart';

class ConnectivityInterceptor extends Interceptor {
  final Connectivity _connectivity = Connectivity();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final connectivityResult = await _connectivity.checkConnectivity();
    
    if (connectivityResult == ConnectivityResult.none) {
      return handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.unknown,
          error: const NetworkException.noConnection(),
        ),
      );
    }
    
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.receiveTimeout) {
      return handler.reject(
        DioException(
          requestOptions: err.requestOptions,
          type: err.type,
          error: const NetworkException.requestTimeout(),
        ),
      );
    }
    
    if (err.type == DioExceptionType.unknown) {
      return handler.reject(
        DioException(
          requestOptions: err.requestOptions,
          type: err.type,
          error: const NetworkException.noConnection(),
        ),
      );
    }
    
    handler.next(err);
  }
}