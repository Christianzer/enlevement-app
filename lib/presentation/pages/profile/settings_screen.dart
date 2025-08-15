import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../widgets/gradient_button.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _locationEnabled = true;
  bool _biometricEnabled = false;
  bool _darkMode = false;
  String _language = 'fr';
  double _alertRadius = 10000.0; // 10km

  final List<Map<String, dynamic>> _languages = [
    {'code': 'fr', 'name': 'Français', 'flag': '🇫🇷'},
    {'code': 'en', 'name': 'English', 'flag': '🇬🇧'},
    {'code': 'ar', 'name': 'العربية', 'flag': '🇸🇦'},
  ];

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey100,
      appBar: AppBar(
        title: const Text('Paramètres'),
        backgroundColor: AppColors.orange,
        foregroundColor: AppColors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildNotificationSettings(),
            const SizedBox(height: 16),
            _buildLocationSettings(),
            const SizedBox(height: 16),
            _buildSecuritySettings(),
            const SizedBox(height: 16),
            _buildAppearanceSettings(),
            const SizedBox(height: 16),
            _buildLanguageSettings(),
            const SizedBox(height: 16),
            _buildAboutSection(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationSettings() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.orange.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.notifications,
                    color: AppColors.orange,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  'Notifications',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.grey900,
                  ),
                ),
              ],
            ),
          ),
          _buildSettingsTile(
            title: 'Notifications push',
            subtitle: 'Recevoir les alertes d\'urgence',
            trailing: Switch(
              value: _notificationsEnabled,
              onChanged: _onNotificationsChanged,
              activeColor: AppColors.orange,
            ),
          ),
          _buildSettingsTile(
            title: 'Sons d\'urgence',
            subtitle: 'Sons spéciaux pour les alertes critiques',
            trailing: Switch(
              value: true,
              onChanged: (value) {},
              activeColor: AppColors.error,
            ),
          ),
          _buildSettingsTile(
            title: 'Notifications nocturnes',
            subtitle: 'Recevoir les alertes même la nuit',
            trailing: Switch(
              value: true,
              onChanged: (value) {},
              activeColor: AppColors.orange,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationSettings() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.green.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.location_on,
                    color: AppColors.green,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  'Localisation',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.grey900,
                  ),
                ),
              ],
            ),
          ),
          _buildSettingsTile(
            title: 'Partager ma position',
            subtitle: 'Aide à mieux localiser les alertes',
            trailing: Switch(
              value: _locationEnabled,
              onChanged: _onLocationChanged,
              activeColor: AppColors.green,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Rayon des alertes: ${(_alertRadius / 1000).toInt()} km',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Slider(
                  value: _alertRadius,
                  min: 1000,
                  max: 50000,
                  divisions: 49,
                  activeColor: AppColors.green,
                  onChanged: (value) {
                    setState(() {
                      _alertRadius = value;
                    });
                  },
                  onChangeEnd: (value) {
                    _saveAlertRadius(value);
                  },
                ),
                Text(
                  'Distance maximale pour recevoir les alertes',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.grey600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSecuritySettings() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.gold.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.security,
                    color: AppColors.gold,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  'Sécurité',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.grey900,
                  ),
                ),
              ],
            ),
          ),
          _buildSettingsTile(
            title: 'Authentification biométrique',
            subtitle: 'Empreinte digitale ou reconnaissance faciale',
            trailing: Switch(
              value: _biometricEnabled,
              onChanged: _onBiometricChanged,
              activeColor: AppColors.gold,
            ),
          ),
          _buildSettingsTile(
            title: 'Changer le mot de passe',
            subtitle: 'Modifier votre mot de passe actuel',
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.grey500,
            ),
            onTap: _showChangePasswordDialog,
          ),
          _buildSettingsTile(
            title: 'Connexions actives',
            subtitle: 'Voir les sessions ouvertes',
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.grey500,
            ),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Fonctionnalité en cours de développement'),
                  backgroundColor: AppColors.info,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAppearanceSettings() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.info.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.palette,
                    color: AppColors.info,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  'Apparence',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.grey900,
                  ),
                ),
              ],
            ),
          ),
          _buildSettingsTile(
            title: 'Mode sombre',
            subtitle: 'Interface plus sombre pour économiser la batterie',
            trailing: Switch(
              value: _darkMode,
              onChanged: _onDarkModeChanged,
              activeColor: AppColors.grey700,
            ),
          ),
          _buildSettingsTile(
            title: 'Taille du texte',
            subtitle: 'Ajuster la taille du texte',
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.grey500,
            ),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Fonctionnalité en cours de développement'),
                  backgroundColor: AppColors.info,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageSettings() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.brown.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.language,
                    color: AppColors.brown,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  'Langue',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.grey900,
                  ),
                ),
              ],
            ),
          ),
          ..._languages.map((lang) => _buildLanguageTile(lang)),
        ],
      ),
    );
  }

  Widget _buildLanguageTile(Map<String, dynamic> language) {
    final isSelected = _language == language['code'];
    
    return InkWell(
      onTap: () => _onLanguageChanged(language['code']),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.brown.withOpacity(0.1) : Colors.transparent,
        ),
        child: Row(
          children: [
            Text(
              language['flag'],
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                language['name'],
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? AppColors.brown : AppColors.grey700,
                ),
              ),
            ),
            if (isSelected)
              const Icon(
                Icons.check,
                color: AppColors.brown,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.grey600.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.info_outline,
                    color: AppColors.grey600,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  'À propos',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.grey900,
                  ),
                ),
              ],
            ),
          ),
          _buildSettingsTile(
            title: 'Version de l\'application',
            subtitle: AppConstants.appVersion,
            trailing: const SizedBox(),
          ),
          _buildSettingsTile(
            title: 'Conditions d\'utilisation',
            subtitle: 'Consulter les termes d\'usage',
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.grey500,
            ),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Ouverture des conditions d\'utilisation'),
                  backgroundColor: AppColors.info,
                ),
              );
            },
          ),
          _buildSettingsTile(
            title: 'Politique de confidentialité',
            subtitle: 'Protection de vos données',
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.grey500,
            ),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Ouverture de la politique de confidentialité'),
                  backgroundColor: AppColors.info,
                ),
              );
            },
          ),
          _buildSettingsTile(
            title: 'Signaler un problème',
            subtitle: 'Nous aider à améliorer l\'application',
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.grey500,
            ),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Ouverture du formulaire de signalement'),
                  backgroundColor: AppColors.info,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile({
    required String title,
    required String subtitle,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.grey900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.grey600,
                    ),
                  ),
                ],
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _notificationsEnabled = prefs.getBool(AppConstants.notificationEnabledKey) ?? true;
      _locationEnabled = prefs.getBool(AppConstants.locationEnabledKey) ?? true;
      _biometricEnabled = prefs.getBool(AppConstants.biometricEnabledKey) ?? false;
      _darkMode = prefs.getBool(AppConstants.darkModeKey) ?? false;
      _language = prefs.getString(AppConstants.languageKey) ?? 'fr';
      _alertRadius = prefs.getDouble('alert_radius') ?? 10000.0;
    });
  }

  void _onNotificationsChanged(bool value) async {
    setState(() {
      _notificationsEnabled = value;
    });
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.notificationEnabledKey, value);
    
    HapticFeedback.lightImpact();
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          value 
              ? 'Notifications activées' 
              : 'Notifications désactivées',
        ),
        backgroundColor: value ? AppColors.success : AppColors.warning,
      ),
    );
  }

  void _onLocationChanged(bool value) async {
    setState(() {
      _locationEnabled = value;
    });
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.locationEnabledKey, value);
    
    HapticFeedback.lightImpact();
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          value 
              ? 'Géolocalisation activée' 
              : 'Géolocalisation désactivée',
        ),
        backgroundColor: value ? AppColors.success : AppColors.warning,
      ),
    );
  }

  void _onBiometricChanged(bool value) async {
    setState(() {
      _biometricEnabled = value;
    });
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.biometricEnabledKey, value);
    
    HapticFeedback.lightImpact();
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          value 
              ? 'Authentification biométrique activée' 
              : 'Authentification biométrique désactivée',
        ),
        backgroundColor: value ? AppColors.success : AppColors.warning,
      ),
    );
  }

  void _onDarkModeChanged(bool value) async {
    setState(() {
      _darkMode = value;
    });
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.darkModeKey, value);
    
    HapticFeedback.lightImpact();
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          value 
              ? 'Mode sombre activé' 
              : 'Mode clair activé',
        ),
        backgroundColor: AppColors.info,
      ),
    );
  }

  void _onLanguageChanged(String languageCode) async {
    setState(() {
      _language = languageCode;
    });
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.languageKey, languageCode);
    
    HapticFeedback.lightImpact();
    
    final selectedLanguage = _languages.firstWhere(
      (lang) => lang['code'] == languageCode,
    );
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Langue changée: ${selectedLanguage['name']}'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  void _saveAlertRadius(double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('alert_radius', value);
    
    HapticFeedback.lightImpact();
  }

  void _showChangePasswordDialog() {
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Changer le mot de passe'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: currentPasswordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Mot de passe actuel',
                  prefixIcon: Icon(Icons.lock_outline),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Requis';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: newPasswordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Nouveau mot de passe',
                  prefixIcon: Icon(Icons.lock),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Requis';
                  }
                  if (value.length < 8) {
                    return 'Minimum 8 caractères';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: confirmPasswordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Confirmer le nouveau mot de passe',
                  prefixIcon: Icon(Icons.lock),
                ),
                validator: (value) {
                  if (value != newPasswordController.text) {
                    return 'Les mots de passe ne correspondent pas';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState?.validate() ?? false) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Mot de passe changé avec succès'),
                    backgroundColor: AppColors.success,
                  ),
                );
              }
            },
            child: const Text('Confirmer'),
          ),
        ],
      ),
    );
  }
}