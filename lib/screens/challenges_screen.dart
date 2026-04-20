import 'package:flutter/material.dart';
import 'package:habit_challenge/theme/app_theme.dart';
import 'challenge_detail_screen.dart';

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppTheme.background,
        appBar: AppBar(
          title: const Text('Comunidad y Retos'),
          bottom: TabBar(
            labelColor: AppTheme.primary,
            unselectedLabelColor: AppTheme.onBackground.withOpacity(0.5),
            indicatorColor: AppTheme.primary,
            indicatorWeight: 3,
            labelStyle: Theme.of(context).textTheme.titleLarge,
            tabs: const [
              Tab(text: 'Mis Retos'),
              Tab(text: 'Explorar'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _MyChallengesTab(),
            _ExploreChallengesTab(),
          ],
        ),
      ),
    );
  }
}

class _MyChallengesTab extends StatelessWidget {
  const _MyChallengesTab();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(24.0),
      itemCount: 2,
      itemBuilder: (context, index) {
        final isHero = index == 0;
        return GestureDetector(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const ChallengeDetailScreen()),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 24.0),
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              color: isHero ? AppTheme.surfaceContainerLowest : AppTheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(32),
              boxShadow: isHero ? [
                BoxShadow(color: AppTheme.onBackground.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10))
              ] : null,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      index == 0 ? 'Reto 10k Pasos' : 'Lectura Semanal',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppTheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        'Pozo: ${index == 0 ? 500 : 100} HC',
                        style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.onSecondaryContainer),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Tú vs ${index == 0 ? 'Carlos' : 'Ana'}', 
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.onBackground.withOpacity(0.7)
                  )
                ),
                const SizedBox(height: 24),
                
                // Progreso Usuario
                Row(
                  children: [
                    const SizedBox(width: 50, child: Text('Tú', style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: index == 0 ? 0.7 : 0.4,
                          backgroundColor: AppTheme.surfaceVariant,
                          valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primary),
                          minHeight: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                
                // Progreso Oponente
                Row(
                  children: [
                    SizedBox(width: 50, child: Text(index == 0 ? 'Carlos' : 'Ana', style: const TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: index == 0 ? 0.5 : 0.8,
                          backgroundColor: AppTheme.surfaceVariant,
                          valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.tertiary),
                          minHeight: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ExploreChallengesTab extends StatelessWidget {
  const _ExploreChallengesTab();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(24.0),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 20.0),
          decoration: BoxDecoration(
            color: AppTheme.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(color: AppTheme.onBackground.withOpacity(0.04), blurRadius: 15)
            ]
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.all(20.0),
            title: Text(
              'Reto Público #${index + 1}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text(
                'Entrada: 50 HC\n3 participantes actuales',
                style: TextStyle(color: AppTheme.onBackground.withOpacity(0.6)),
              ),
            ),
            trailing: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Te has unido al reto 🙌', style: TextStyle(color: AppTheme.onPrimaryContainer)),
                    backgroundColor: AppTheme.primaryContainer,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.surfaceContainerLow,
                foregroundColor: AppTheme.primary,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: const Text('Unirse'),
            ),
          ),
        );
      },
    );
  }
}

