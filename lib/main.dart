import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:local_auth/local_auth.dart';

import 'core/theme/app_theme.dart';
import 'core/constants/app_colors.dart';
import 'core/network/api_client.dart';
import 'presentation/blocs/auth/auth_bloc.dart';
import 'presentation/blocs/alerts/alerts_bloc.dart';
import 'presentation/blocs/notifications/notifications_bloc.dart';
import 'presentation/blocs/admin/admin_bloc.dart';
import 'presentation/pages/splash_screen.dart';
import 'presentation/pages/auth/login_screen.dart';
import 'presentation/pages/home/home_screen.dart';
import 'presentation/pages/main_navigation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  await Firebase.initializeApp();
  
  // Initialize Hive
  await Hive.initFlutter();
  
  // Initialize shared preferences
  final prefs = await SharedPreferences.getInstance();
  
  // Initialize API client
  final apiClient = ApiClient();
  apiClient.initialize();
  
  // Initialize local authentication
  final localAuth = LocalAuthentication();
  
  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  
  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(AlerteEnlevementApp(
    prefs: prefs,
    apiClient: apiClient,
    localAuth: localAuth,
  ));
}

class AlerteEnlevementApp extends StatelessWidget {
  final SharedPreferences prefs;
  final ApiClient apiClient;
  final LocalAuthentication localAuth;

  const AlerteEnlevementApp({
    super.key,
    required this.prefs,
    required this.apiClient,
    required this.localAuth,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (context) => AuthBloc(
            apiClient: apiClient,
            localAuth: localAuth,
            prefs: prefs,
          )..add(const AuthCheckRequested()),
        ),
        BlocProvider<AlertsBloc>(
          create: (context) => AlertsBloc(
            apiClient: apiClient,
          ),
        ),
        BlocProvider<NotificationsBloc>(
          create: (context) => NotificationsBloc(
            apiClient: apiClient,
          ),
        ),
        BlocProvider<AdminBloc>(
          create: (context) => AdminBloc(
            apiClient: apiClient,
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Alerte Enlèvement CI',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const AppNavigator(),
      ),
    );
  }
}

class AppNavigator extends StatelessWidget {
  const AppNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return state.when(
          initial: () => const SplashScreen(),
          loading: () => const SplashScreen(),
          authenticated: (user) => const MainNavigationScreen(),
          unauthenticated: () => const LoginScreen(),
          biometricRequired: () => const BiometricAuthScreen(),
          error: (message) => ErrorScreen(message: message),
        );
      },
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.orange,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Icon(
                Icons.security,
                size: 60,
                color: AppColors.orange,
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'Alerte Enlèvement',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Côte d\'Ivoire',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.white.withOpacity(0.9),
              ),
            ),
            const SizedBox(height: 48),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
            ),
          ],
        ),
      ),
    );
  }
}

class BiometricAuthScreen extends StatelessWidget {
  const BiometricAuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  color: AppColors.orange,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.fingerprint,
                  size: 60,
                  color: AppColors.white,
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'Authentification Biométrique',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.grey900,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Utilisez votre empreinte digitale ou reconnaissance faciale pour vous connecter rapidement et en sécurité.',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.grey600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    context.read<AuthBloc>().add(const AuthBiometricLoginRequested());
                  },
                  icon: const Icon(Icons.fingerprint, size: 24),
                  label: const Text('Authentifier'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  context.read<AuthBloc>().add(const AuthLogoutRequested());
                },
                child: const Text('Utiliser un autre compte'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ErrorScreen extends StatelessWidget {
  final String message;

  const ErrorScreen({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  color: AppColors.error,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.error_outline,
                  size: 60,
                  color: AppColors.white,
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'Erreur',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.grey900,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                message,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.grey600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    context.read<AuthBloc>().add(const AuthCheckRequested());
                  },
                  icon: const Icon(Icons.refresh, size: 24),
                  label: const Text('Réessayer'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}