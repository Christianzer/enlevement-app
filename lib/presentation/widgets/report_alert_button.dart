import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../blocs/moderation/moderation_bloc.dart';
import '../blocs/auth/auth_bloc.dart';

class ReportAlertButton extends StatelessWidget {
  final String alertId;
  final VoidCallback? onReported;

  const ReportAlertButton({
    super.key,
    required this.alertId,
    this.onReported,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.flag, color: AppColors.orange),
      onPressed: () => _showReportDialog(context),
      tooltip: 'Signaler cette alerte',
    );
  }

  void _showReportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => _ReportDialog(
        alertId: alertId,
        onReported: onReported,
      ),
    );
  }
}

class _ReportDialog extends StatefulWidget {
  final String alertId;
  final VoidCallback? onReported;

  const _ReportDialog({
    required this.alertId,
    this.onReported,
  });

  @override
  State<_ReportDialog> createState() => _ReportDialogState();
}

class _ReportDialogState extends State<_ReportDialog> {
  String? _selectedReason;
  final TextEditingController _descriptionController = TextEditingController();
  bool _isSubmitting = false;

  final List<ReportReason> _reportReasons = [
    ReportReason(
      id: 'false_alert',
      title: 'Fausse alerte',
      description: 'Cette alerte ne correspond pas à un vrai enlèvement',
      icon: Icons.warning_amber,
    ),
    ReportReason(
      id: 'inappropriate_content',
      title: 'Contenu inapproprié',
      description: 'Contenu offensant, violent ou inapproprié',
      icon: Icons.block,
    ),
    ReportReason(
      id: 'spam',
      title: 'Spam ou publicité',
      description: 'Contenu commercial ou répétitif non souhaité',
      icon: Icons.spam,
    ),
    ReportReason(
      id: 'misinformation',
      title: 'Désinformation',
      description: 'Informations fausses ou trompeuses',
      icon: Icons.info_outline,
    ),
    ReportReason(
      id: 'privacy_violation',
      title: 'Violation de la vie privée',
      description: 'Partage d\'informations personnelles sans autorisation',
      icon: Icons.privacy_tip,
    ),
    ReportReason(
      id: 'duplicate',
      title: 'Doublon',
      description: 'Cette alerte a déjà été signalée',
      icon: Icons.copy,
    ),
    ReportReason(
      id: 'other',
      title: 'Autre',
      description: 'Autre raison (veuillez préciser)',
      icon: Icons.more_horiz,
    ),
  ];

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ModerationBloc, ModerationState>(
      listener: (context, state) {
        state.maybeWhen(
          alertReported: (alertId, message) {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: AppColors.green,
              ),
            );
            widget.onReported?.call();
          },
          error: (message) {
            setState(() => _isSubmitting = false);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: AppColors.error,
              ),
            );
          },
          orElse: () {},
        );
      },
      child: AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.flag, color: AppColors.orange),
            SizedBox(width: 8),
            Text('Signaler cette alerte'),
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Pourquoi signalez-vous cette alerte ?',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 300,
                child: ListView.builder(
                  itemCount: _reportReasons.length,
                  itemBuilder: (context, index) {
                    final reason = _reportReasons[index];
                    return _buildReasonTile(reason);
                  },
                ),
              ),
              if (_selectedReason == 'other' || _selectedReason != null) ...[
                const SizedBox(height: 16),
                TextField(
                  controller: _descriptionController,
                  decoration: InputDecoration(
                    labelText: _selectedReason == 'other'
                        ? 'Veuillez préciser la raison'
                        : 'Détails supplémentaires (optionnel)',
                    border: const OutlineInputBorder(),
                    hintText: 'Décrivez le problème...',
                  ),
                  maxLines: 3,
                  maxLength: 500,
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: _isSubmitting ? null : () => Navigator.of(context).pop(),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: _canSubmit() && !_isSubmitting ? _submitReport : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.orange,
              foregroundColor: Colors.white,
            ),
            child: _isSubmitting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : const Text('Signaler'),
          ),
        ],
      ),
    );
  }

  Widget _buildReasonTile(ReportReason reason) {
    final isSelected = _selectedReason == reason.id;
    
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: isSelected ? 4 : 1,
      color: isSelected ? AppColors.orange.withOpacity(0.1) : null,
      child: ListTile(
        leading: Icon(
          reason.icon,
          color: isSelected ? AppColors.orange : AppColors.grey600,
        ),
        title: Text(
          reason.title,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? AppColors.orange : null,
          ),
        ),
        subtitle: Text(
          reason.description,
          style: TextStyle(
            fontSize: 12,
            color: isSelected ? AppColors.orange.withOpacity(0.8) : AppColors.grey600,
          ),
        ),
        trailing: isSelected
            ? const Icon(Icons.check_circle, color: AppColors.orange)
            : null,
        onTap: () {
          setState(() {
            _selectedReason = reason.id;
          });
        },
      ),
    );
  }

  bool _canSubmit() {
    if (_selectedReason == null) return false;
    if (_selectedReason == 'other' && _descriptionController.text.trim().isEmpty) {
      return false;
    }
    return true;
  }

  void _submitReport() {
    if (!_canSubmit()) return;

    setState(() => _isSubmitting = true);

    final authState = context.read<AuthBloc>().state;
    String? userId;
    
    authState.whenOrNull(
      authenticated: (user) => userId = user.id,
    );

    if (userId == null) {
      setState(() => _isSubmitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vous devez être connecté pour signaler une alerte'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final reasonData = _reportReasons.firstWhere((r) => r.id == _selectedReason);
    
    context.read<ModerationBloc>().add(
      ModerationReportAlert(
        alertId: widget.alertId,
        reason: reasonData.title,
        description: _descriptionController.text.trim().isNotEmpty
            ? _descriptionController.text.trim()
            : null,
        reporterUserId: userId!,
      ),
    );
  }
}

class ReportReason {
  final String id;
  final String title;
  final String description;
  final IconData icon;

  const ReportReason({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
  });
}