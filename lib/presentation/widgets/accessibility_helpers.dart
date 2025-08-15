import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_colors.dart';

class AccessibleButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String label;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? fontSize;
  final EdgeInsets? padding;
  final bool isEmergency;
  final String? semanticLabel;

  const AccessibleButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.icon,
    this.backgroundColor,
    this.foregroundColor,
    this.fontSize,
    this.padding,
    this.isEmergency = false,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? 
        (isEmergency ? Colors.red : AppColors.orange);
    final fgColor = foregroundColor ?? Colors.white;
    final textSize = fontSize ?? (isEmergency ? 20 : 16);

    return Semantics(
      label: semanticLabel ?? label,
      hint: isEmergency 
          ? 'Bouton d\'urgence. Double-tapez pour activer.'
          : 'Bouton ${label.toLowerCase()}',
      button: true,
      child: Container(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () async {
            // Feedback tactile approprié
            if (isEmergency) {
              await HapticFeedback.heavyImpact();
            } else {
              await HapticFeedback.lightImpact();
            }
            onPressed();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: bgColor,
            foregroundColor: fgColor,
            padding: padding ?? const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 24,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: isEmergency ? 8 : 4,
            minimumSize: const Size(0, 56), // Taille minimum pour l'accessibilité
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: textSize + 4,
                  color: fgColor,
                ),
                const SizedBox(width: 12),
              ],
              Flexible(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: textSize,
                    fontWeight: isEmergency ? FontWeight.bold : FontWeight.w600,
                    letterSpacing: isEmergency ? 1.2 : 0.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LargeTextDisplay extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  const LargeTextDisplay({
    super.key,
    required this.text,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.textAlign,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: text,
      readOnly: true,
      child: Text(
        text,
        style: TextStyle(
          fontSize: fontSize ?? 18,
          fontWeight: fontWeight ?? FontWeight.w500,
          color: color ?? Colors.black87,
          height: 1.4, // Meilleure lisibilité
        ),
        textAlign: textAlign ?? TextAlign.left,
        maxLines: maxLines,
        overflow: maxLines != null ? TextOverflow.ellipsis : null,
      ),
    );
  }
}

class AccessibleCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final String? semanticLabel;
  final EdgeInsets? padding;
  final Color? backgroundColor;

  const AccessibleCard({
    super.key,
    required this.child,
    this.onTap,
    this.semanticLabel,
    this.padding,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      button: onTap != null,
      child: Card(
        color: backgroundColor ?? Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: InkWell(
          onTap: onTap != null ? () async {
            await HapticFeedback.lightImpact();
            onTap!();
          } : null,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: padding ?? const EdgeInsets.all(16),
            child: child,
          ),
        ),
      ),
    );
  }
}

class EmergencyAccessibleInput extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final bool isRequired;
  final TextInputType? keyboardType;
  final int? maxLines;
  final String? Function(String?)? validator;

  const EmergencyAccessibleInput({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.isRequired = false,
    this.keyboardType,
    this.maxLines = 1,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$label${isRequired ? ' (requis)' : ''}',
      hint: hint,
      textField: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LargeTextDisplay(
            text: label + (isRequired ? ' *' : ''),
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: isRequired ? Colors.red.shade700 : Colors.grey.shade700,
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            validator: validator,
            style: const TextStyle(
              fontSize: 18, // Grande taille pour la lisibilité
              height: 1.3,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                color: Colors.grey.shade500,
                fontSize: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: Colors.grey.shade300,
                  width: 2,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: isRequired ? Colors.red : AppColors.orange,
                  width: 2,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Colors.red,
                  width: 2,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              filled: true,
              fillColor: Colors.grey.shade50,
            ),
          ),
        ],
      ),
    );
  }
}

class AccessibilityHelper {
  static void announceForScreenReader(String message) {
    // Annonce pour les lecteurs d'écran
    SemanticsService.announce(message, TextDirection.ltr);
  }

  static void emergencyAnnouncement(String message) {
    // Annonce d'urgence avec feedback tactile
    HapticFeedback.heavyImpact();
    SemanticsService.announce(
      'URGENCE: $message',
      TextDirection.ltr,
    );
  }

  static Widget wrapWithScreenReaderSupport(
    Widget child, {
    required String label,
    String? hint,
    bool excludeSemantics = false,
  }) {
    return Semantics(
      label: label,
      hint: hint,
      excludeSemantics: excludeSemantics,
      child: child,
    );
  }

  static Widget createAccessibleIcon(
    IconData icon, {
    required String label,
    double size = 24,
    Color? color,
  }) {
    return Semantics(
      label: label,
      image: true,
      child: Icon(
        icon,
        size: size,
        color: color,
      ),
    );
  }
}

class HighContrastMode extends StatelessWidget {
  final Widget child;
  final bool enabled;

  const HighContrastMode({
    super.key,
    required this.child,
    this.enabled = false,
  });

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;

    return Theme(
      data: Theme.of(context).copyWith(
        colorScheme: Theme.of(context).colorScheme.copyWith(
          primary: Colors.black,
          secondary: Colors.white,
          surface: Colors.white,
          background: Colors.white,
          onPrimary: Colors.white,
          onSecondary: Colors.black,
          onSurface: Colors.black,
          onBackground: Colors.black,
        ),
      ),
      child: child,
    );
  }
}

class EmergencyFeedback {
  static Future<void> emergency() async {
    await HapticFeedback.heavyImpact();
    // Répéter pour plus d'impact
    await Future.delayed(const Duration(milliseconds: 100));
    await HapticFeedback.heavyImpact();
  }

  static Future<void> success() async {
    await HapticFeedback.lightImpact();
    await Future.delayed(const Duration(milliseconds: 50));
    await HapticFeedback.lightImpact();
  }

  static Future<void> warning() async {
    await HapticFeedback.mediumImpact();
  }

  static Future<void> error() async {
    await HapticFeedback.heavyImpact();
  }
}