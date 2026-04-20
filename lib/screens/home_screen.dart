import 'package:flutter/material.dart';
import 'package:habit_challenge/theme/app_theme.dart';
import 'create_habit_screen.dart';
import 'evidence_screen.dart';
import 'challenges_screen.dart';
import 'wallet_profile_screen.dart';
import 'rewards_store_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const _HomeContent(),
    const ChallengesScreen(),
    const RewardsStoreScreen(), // Nueva pantalla
    const WalletProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: AppTheme.primary.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -10),
            )
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Inicio'),
            BottomNavigationBarItem(icon: Icon(Icons.military_tech_rounded), label: 'Retos'),
            BottomNavigationBarItem(icon: Icon(Icons.store_rounded), label: 'Tienda'),
            BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Perfil'),
          ],
        ),
      ),
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton.extended(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const CreateHabitScreen()),
                );
              },
              icon: const Icon(Icons.add),
              label: const Text('Nuevo Hábito'),
            )
          : null,
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Hola, Usuario 👋'),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppTheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.onSecondaryContainer.withOpacity(0.2)),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.monetization_on, color: AppTheme.secondary, size: 16),
                    SizedBox(width: 4),
                    Text(
                      '500 HC',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.onSecondaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      title: 'Racha actual',
                      value: '5 días',
                      icon: Icons.local_fire_department_rounded,
                      color: AppTheme.errorContainer,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _StatCard(
                      title: 'Completados hoy',
                      value: '2/4',
                      icon: Icons.check_circle_rounded,
                      color: AppTheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            sliver: SliverToBoxAdapter(
              child: Text(
                'Tus Hábitos',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
          ),
          
          SliverPadding(
            padding: const EdgeInsets.all(24.0),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: _HabitCard(index: index),
                  );
                },
                childCount: 4,
              ),
            ),
          ),
          
          const SliverToBoxAdapter(
            child: SizedBox(height: 80), // Fab space
          )
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTheme.surfaceContainerLowest,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: AppTheme.onBackground.withOpacity(0.05), blurRadius: 10)
              ]
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 24),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppTheme.onBackground.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
}

class _HabitCard extends StatelessWidget {
  final int index;

  const _HabitCard({required this.index});

  @override
  Widget build(BuildContext context) {
    final habits = ['Leer 10 páginas', 'Beber 2L de agua', 'Meditar 10 min', 'Hacer ejercicio'];
    final bets = [50, 20, 30, 100];
    final progress = [0.0, 0.5, 1.0, 0.0];
    final isHero = index == 0; // Highest priority habit
    
    return Container(
      decoration: BoxDecoration(
        color: isHero ? AppTheme.surfaceContainerLowest : AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
        boxShadow: isHero ? [
          BoxShadow(
            color: AppTheme.onBackground.withOpacity(0.06),
            blurRadius: 40,
            offset: const Offset(0, 20),
          )
        ] : null,
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            // Icon Squircle
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppTheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(Icons.bolt_rounded, color: AppTheme.primary, size: 28),
            ),
            const SizedBox(width: 16),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    habits[index],
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.monetization_on, size: 14, color: AppTheme.secondary),
                      const SizedBox(width: 4),
                      Text(
                        '${bets[index]} HC apostados',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppTheme.onBackground.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Action
            if (progress[index] == 1.0)
              const Icon(Icons.check_circle_rounded, color: AppTheme.primary, size: 32)
            else
              IconButton(
                icon: const Icon(Icons.camera_alt_rounded),
                color: AppTheme.primary,
                style: IconButton.styleFrom(
                  backgroundColor: AppTheme.primary.withOpacity(0.1),
                  padding: const EdgeInsets.all(12),
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const EvidenceScreen()),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

