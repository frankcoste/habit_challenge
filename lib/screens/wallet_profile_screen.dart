import 'package:flutter/material.dart';
import 'package:habit_challenge/theme/app_theme.dart';
import 'login_screen.dart';

class WalletProfileScreen extends StatelessWidget {
  const WalletProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Billetera y Perfil'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // User Info Header
            const SizedBox(height: 24),
            Center(
              child: Stack(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppTheme.primary, width: 3),
                      image: const DecorationImage(
                        image: NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?auto=format&fit=crop&w=200&q=80'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: AppTheme.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.edit, size: 16, color: AppTheme.onPrimary),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text('Frank Explorer', style: Theme.of(context).textTheme.headlineMedium),
            Text('Nivel 12 • Cultivador de Hábitos', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
            const SizedBox(height: 32),

            // Tarjeta de Balance
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primary.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Balance Total',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppTheme.onPrimary.withOpacity(0.8)),
                    ),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Icon(Icons.monetization_on_rounded, color: AppTheme.onPrimary, size: 40),
                        SizedBox(width: 12),
                        Text(
                          '1,250 HC',
                          style: TextStyle(
                            color: AppTheme.onPrimary,
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                      decoration: BoxDecoration(
                        color: AppTheme.onPrimary.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _StatText(title: 'Ganadas', value: '+850', color: Colors.white),
                          _StatText(title: 'Perdidas', value: '-350', color: Colors.white70),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Opciones de Perfil
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(color: AppTheme.onBackground.withOpacity(0.04), blurRadius: 15)
                  ]
                ),
                child: Column(
                  children: [
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                      leading: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: AppTheme.secondary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.person_outline_rounded, color: AppTheme.secondary),
                      ),
                      title: const Text('Editar cuenta', style: TextStyle(fontWeight: FontWeight.bold)),
                      trailing: const Icon(Icons.chevron_right_rounded, color: AppTheme.surfaceVariant),
                      onTap: () {},
                    ),
                    Divider(height: 1, color: AppTheme.surfaceVariant.withOpacity(0.3), indent: 70, endIndent: 20),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                      leading: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: AppTheme.tertiary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.notifications_none_rounded, color: AppTheme.tertiary),
                      ),
                      title: const Text('Notificaciones', style: TextStyle(fontWeight: FontWeight.bold)),
                      trailing: const Icon(Icons.chevron_right_rounded, color: AppTheme.surfaceVariant),
                      onTap: () {},
                    ),
                    Divider(height: 1, color: AppTheme.surfaceVariant.withOpacity(0.3), indent: 70, endIndent: 20),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                      leading: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: AppTheme.errorContainer, borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.logout_rounded, color: AppTheme.error),
                      ),
                      title: const Text('Cerrar sesión', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.error)),
                      onTap: () {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (context) => const LoginScreen()),
                          (route) => false,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            
            // Historial de Transacciones
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Actividad Reciente',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              itemCount: 3,
              itemBuilder: (context, index) {
                final isPositive = index != 1;
                return Container(
                  margin: const EdgeInsets.only(bottom: 12.0),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: AppTheme.onBackground.withOpacity(0.03), blurRadius: 10)
                    ]
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    leading: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isPositive ? AppTheme.primaryContainer : AppTheme.errorContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isPositive ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
                        color: isPositive ? AppTheme.onPrimaryContainer : AppTheme.error,
                        size: 20,
                      ),
                    ),
                    title: Text(isPositive ? 'Completado: Leer 10 pág' : 'Fallado: Dieta', style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('Hoy, 10:0$index AM', style: TextStyle(color: AppTheme.onBackground.withOpacity(0.5))),
                    trailing: Text(
                      isPositive ? '+50 HC' : '-20 HC',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        color: isPositive ? AppTheme.primary : AppTheme.error,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _StatText extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _StatText({required this.title, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(color: color.withOpacity(0.8), fontSize: 12, fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 20)),
      ],
    );
  }
}

