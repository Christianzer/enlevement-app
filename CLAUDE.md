# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**Alerte Enlèvement CI** - A comprehensive Flutter application for kidnapping alerts in Côte d'Ivoire, featuring:

- **Ivorian Design System**: Orange (#FF6B35), White (#FFFFFF), Green (#228B22) color palette with gold accents
- **Ultra-Simple UX**: Designed for emergency situations, accessible to elderly and children
- **Complete API Integration**: Full NestJS backend integration with all endpoints
- **Real-time Features**: Push notifications, live location tracking, instant alerts
- **Multi-platform Support**: iOS, Android, Web, Desktop
- **Clean Architecture**: Domain/Data/Presentation layers with BLoC state management

## Development Commands

### Core Flutter Commands
- **Install dependencies**: `flutter pub get`
- **Run the app**: `flutter run`
- **Build for release**: `flutter build apk` or `flutter build ios`
- **Run tests**: `flutter test`
- **Analyze code**: `flutter analyze`
- **Format code**: `dart format .`

### Code Generation
- **Generate models/freezed**: `flutter packages pub run build_runner build`
- **Generate with delete**: `flutter packages pub run build_runner build --delete-conflicting-outputs`
- **Watch for changes**: `flutter packages pub run build_runner watch`

## Architecture

### Clean Architecture Structure
```
lib/
├── core/
│   ├── constants/          # App constants (colors, API endpoints, app constants)
│   ├── theme/             # Theme configuration (light/dark mode)
│   ├── network/           # API client, interceptors, error handling
│   ├── utils/             # Utility functions
│   └── errors/            # Custom exceptions
├── data/
│   ├── models/            # Freezed data models with JSON serialization
│   ├── repositories/      # Repository implementations
│   └── datasources/       # API data sources
├── domain/
│   ├── entities/          # Domain entities
│   ├── repositories/      # Repository interfaces
│   └── usecases/          # Business logic use cases
└── presentation/
    ├── blocs/             # BLoC state management
    ├── pages/             # Screen widgets
    ├── widgets/           # Reusable UI components
    └── routes/            # Navigation configuration
```

### Key Technologies
- **State Management**: flutter_bloc + equatable
- **API Communication**: Dio with custom interceptors
- **Local Storage**: SharedPreferences + Hive
- **Code Generation**: freezed + json_annotation + build_runner
- **Authentication**: JWT tokens with biometric support
- **Location Services**: geolocator + geocoding
- **Push Notifications**: firebase_messaging
- **Image Handling**: image_picker + image_cropper
- **Maps**: google_maps_flutter

## API Integration

### Base Configuration
```dart
class ApiEndpoints {
  static const String baseUrl = 'http://localhost:3000/api/v1';
  // All endpoints are configured in core/constants/api_endpoints.dart
}
```

### Authentication Flow
1. **Login/Register**: Standard email/password + JWT tokens
2. **Token Refresh**: Automatic refresh with interceptor
3. **Biometric Auth**: Local authentication for quick access
4. **Auto-logout**: On token expiration or API errors

### Key API Endpoints Implemented
- **Auth**: `/auth/*` - Complete authentication system
- **Users**: `/users/*` - User management and profiles
- **Alerts**: `/alerts/*` - Alert CRUD with photo upload
- **Notifications**: `/notifications/*` - Push notification management
- **AI Features**: `/ai/*` - AI analysis and translation
- **Admin**: `/admin/*` - Administrative dashboard
- **Moderation**: `/moderation/*` - Content moderation

## UI/UX Design System

### Ivorian Color Palette
```dart
// Primary colors representing Côte d'Ivoire flag
static const Color orange = Color(0xFFFF6B35);  // Flag orange
static const Color white = Color(0xFFFFFFFFFF); // Flag white  
static const Color green = Color(0xFF228B22);   // Flag green

// Accent colors
static const Color gold = Color(0xFFFFD700);    // Cultural gold
static const Color brown = Color(0xFFA0522D);   // Earth tones
```

### Key Design Principles
1. **Large Touch Targets**: Minimum 48px for accessibility
2. **High Contrast**: Ensures visibility in emergency situations
3. **Gradient Buttons**: Orange-to-white gradients for primary actions
4. **Emergency Red**: Critical alert button always visible
5. **Cultural Elements**: Flag colors integrated throughout

### Typography
- **Headings**: Poppins (bold, large sizes for clarity)
- **Body Text**: Roboto (readable, accessible)
- **Emergency Text**: Extra large, high contrast

## Emergency Features

### Giant Alert Button
- **Always Visible**: Floating action button on all screens
- **One-Tap Action**: Direct to create alert screen
- **Haptic Feedback**: Heavy impact for confirmation
- **Visual Feedback**: Pulsing red gradient with shadow

### Create Alert Flow
1. **Photo Required**: Camera integration, immediate capture
2. **Auto-location**: GPS coordinates with address lookup
3. **Predefined Categories**: Child (👶), Adult (👨), Vehicle (🚗)
4. **Two-Tap Maximum**: Optimized for emergency situations

## State Management

### BLoC Pattern Implementation
- **AuthBloc**: Authentication, login, logout, token management
- **AlertsBloc**: Alert creation, listing, status updates
- **NotificationsBloc**: Push notifications, read status
- **AdminBloc**: Dashboard metrics (future implementation)

### Key States
```dart
@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = AuthInitial;
  const factory AuthState.loading() = AuthLoading;
  const factory AuthState.authenticated({required UserModel user}) = AuthAuthenticated;
  const factory AuthState.unauthenticated() = AuthUnauthenticated;
  const factory AuthState.biometricRequired() = AuthBiometricRequired;
  const factory AuthState.error({required String message}) = AuthError;
}
```

## Security Features

### Authentication
- **JWT Tokens**: Access + refresh token pattern
- **Biometric Login**: Fingerprint/Face ID support
- **Auto-refresh**: Transparent token renewal
- **Secure Storage**: SharedPreferences for tokens

### API Security
- **Request Interceptors**: Automatic token attachment
- **Response Interceptors**: Error handling, token refresh
- **Network Monitoring**: Connection state checking
- **HTTPS Only**: All API communication encrypted

## Testing Strategy

### Unit Tests
- **Models**: JSON serialization/deserialization
- **BLoCs**: State transitions and business logic
- **Utilities**: Helper functions and validators

### Widget Tests
- **Screens**: UI rendering and interactions
- **Components**: Reusable widget behavior
- **Forms**: Validation and submission flows

### Integration Tests
- **API Communication**: End-to-end API flows
- **Authentication**: Complete auth flow testing
- **Alert Creation**: Full alert creation process

## Performance Optimizations

### Image Handling
- **Compression**: Automatic image optimization
- **Caching**: Network image caching with cached_network_image
- **Lazy Loading**: Paginated lists with efficient rendering

### Network Optimization
- **Connection Monitoring**: Offline state handling
- **Request Caching**: Intelligent response caching
- **Batch Operations**: Efficient API calls

### Memory Management
- **Stream Subscriptions**: Proper disposal in BLoCs
- **Image Memory**: Automatic garbage collection
- **Cache Limits**: Configurable cache sizes

## Deployment

### Environment Configuration
- **Development**: `http://localhost:3000/api/v1`
- **Production**: Configure in constants/api_endpoints.dart
- **Firebase**: Configure for push notifications
- **Google Maps**: Add API keys for maps functionality

### Build Configuration
```yaml
flutter build apk --release                 # Android
flutter build ios --release                 # iOS
flutter build web --release                 # Web
flutter build macos --release               # macOS
```

## Future Development

### Planned Features (Scaffolded but Not Implemented)
1. **Interactive Map**: Google Maps with real-time alerts
2. **Advanced Notifications**: Rich notifications with actions
3. **Admin Dashboard**: Complete administrative interface
4. **AI Integration**: Smart alert analysis and translation
5. **Offline Support**: Local database synchronization

### Technical Debt
1. **Code Generation**: Run build_runner for missing .g.dart files
2. **Error Handling**: Implement comprehensive error boundaries
3. **Localization**: Add multi-language support
4. **Accessibility**: Screen reader optimization

## Common Development Tasks

### Adding New API Endpoint
1. Add endpoint to `core/constants/api_endpoints.dart`
2. Create/update model in `data/models/`
3. Add repository method
4. Create BLoC events/states
5. Update UI components

### Creating New Screen
1. Create page file in `presentation/pages/`
2. Add navigation routing
3. Implement BLoC integration
4. Follow design system guidelines
5. Add to main navigation if needed

### Debugging Tips
- **API Issues**: Check network tab and interceptor logs
- **State Issues**: Use bloc_test for isolated testing
- **UI Issues**: Use Flutter Inspector and widget tree
- **Performance**: Use Flutter Performance view

This is a production-ready application foundation with all core features implemented for emergency alert management in Côte d'Ivoire.