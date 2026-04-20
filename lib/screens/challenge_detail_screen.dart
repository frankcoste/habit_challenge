import 'package:flutter/material.dart';
import 'package:habit_challenge/theme/app_theme.dart';

class ChallengeDetailScreen extends StatelessWidget {
  const ChallengeDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Detalle del Reto'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header Image/Icon
            Center(
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: AppTheme.tertiary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.directions_run_rounded, size: 64, color: AppTheme.tertiary),
              ),
            ),
            const SizedBox(height: 24),
            
            Text(
              'Reto 10k Pasos',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 32),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 40),
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              decoration: BoxDecoration(
                color: AppTheme.secondaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.monetization_on, color: AppTheme.secondary, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Pozo total: 500 HC',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppTheme.onSecondaryContainer),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            Text(
              'Competidores',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),

            // Competitor 1 (You)
            _CompetitorProgress(
              name: 'Tú',
              progress: 0.7,
              isMe: true,
            ),
            const SizedBox(height: 16),
            // Competitor 2
            _CompetitorProgress(
              name: 'Carlos M.',
              progress: 0.5,
              isMe: false,
            ),
            const SizedBox(height: 48),

            Container(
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
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('¡Vamos! Evidencia registrada', style: TextStyle(color: AppTheme.onPrimaryContainer)),
                      backgroundColor: AppTheme.primaryContainer,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),
                child: const Text('Registrar mis pasos hoy', style: TextStyle(color: AppTheme.onBackground)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CompetitorProgress extends StatelessWidget {
  final String name;
  final double progress;
  final bool isMe;

  const _CompetitorProgress({
    required this.name,
    required this.progress,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isMe ? AppTheme.surfaceContainerLowest : AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
        boxShadow: isMe ? [
          BoxShadow(color: AppTheme.onBackground.withOpacity(0.05), blurRadius: 15)
        ] : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: Theme.of(context).textTheme.titleLarge),
              Text('${(progress * 100).toInt()}%', style: Theme.of(context).textTheme.titleLarge),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10), // Full rounded ends
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 16,
              backgroundColor: AppTheme.surfaceVariant,
              valueColor: AlwaysStoppedAnimation<Color>(
                isMe ? AppTheme.primary : AppTheme.tertiary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
