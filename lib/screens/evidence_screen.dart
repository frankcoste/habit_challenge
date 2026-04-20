import 'package:flutter/material.dart';
import 'package:habit_challenge/theme/app_theme.dart';

class EvidenceScreen extends StatefulWidget {
  const EvidenceScreen({super.key});

  @override
  State<EvidenceScreen> createState() => _EvidenceScreenState();
}

class _EvidenceScreenState extends State<EvidenceScreen> {
  bool _hasPhoto = false;

  void _simulateTakePhoto() async {
    // Simulamos un retraso al "tomar foto"
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      _hasPhoto = true;
    });
  }

  void _submitEvidence() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppTheme.surfaceContainerLowest,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
          contentPadding: const EdgeInsets.all(32),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle_rounded,
                  color: AppTheme.primary,
                  size: 80,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                '¡Un paso más!',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 12),
              Text(
                'Evidencia validada. Has sumado experiencia y monedas a tu balance.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.onBackground.withOpacity(0.7)
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('🪙 +50 HC', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.onSecondaryContainer)),
              ),
              const SizedBox(height: 32),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primary.withOpacity(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    )
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // dialog
                    Navigator.of(context).pop(); // evidence screen
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                  ),
                  child: const Text('Genial', style: TextStyle(color: AppTheme.onBackground)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Registrar Progreso'),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Tu historia de éxito empieza aquí',
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              'Sube una foto que demuestre que cumpliste tu hábito de hoy.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.onBackground.withOpacity(0.7),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Expanded(
              child: GestureDetector(
                onTap: _simulateTakePhoto,
                child: _hasPhoto
                    ? Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(32),
                          boxShadow: [
                            BoxShadow(color: AppTheme.onBackground.withOpacity(0.1), blurRadius: 20)
                          ],
                          image: const DecorationImage(
                            image: NetworkImage('https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=1200'),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Align(
                          alignment: Alignment.topRight,
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: IconButton(
                              icon: const Icon(Icons.close, color: AppTheme.onBackground),
                              style: IconButton.styleFrom(backgroundColor: AppTheme.surfaceContainerLowest.withOpacity(0.8)),
                              onPressed: () {
                                setState(() {
                                  _hasPhoto = false;
                                });
                              },
                            ),
                          ),
                        ),
                      )
                    : Container(
                        decoration: BoxDecoration(
                          color: AppTheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(32),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(24),
                                decoration: BoxDecoration(
                                  color: AppTheme.primary.withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.camera_alt_rounded, size: 64, color: AppTheme.primary),
                              ),
                              const SizedBox(height: 24),
                              Text(
                                'Toca para tomar una foto',
                                style: TextStyle(color: AppTheme.onBackground.withOpacity(0.6), fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 32),
            Container(
              decoration: BoxDecoration(
                gradient: _hasPhoto ? AppTheme.primaryGradient : null,
                color: _hasPhoto ? null : AppTheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(32),
                boxShadow: _hasPhoto ? [
                  BoxShadow(
                    color: AppTheme.primary.withOpacity(0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  )
                ] : null,
              ),
              child: ElevatedButton(
                onPressed: _hasPhoto ? _submitEvidence : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  disabledForegroundColor: AppTheme.onBackground.withOpacity(0.3),
                  padding: const EdgeInsets.symmetric(vertical: 20),
                ),
                child: Text('Enviar Evidencia', style: TextStyle(color: _hasPhoto ? AppTheme.onBackground : AppTheme.onBackground.withOpacity(0.4))),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

