import 'package:flutter/material.dart';
import 'package:habit_challenge/theme/app_theme.dart';

class CreateHabitScreen extends StatefulWidget {
  const CreateHabitScreen({super.key});

  @override
  State<CreateHabitScreen> createState() => _CreateHabitScreenState();
}

class _CreateHabitScreenState extends State<CreateHabitScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  String _selectedFrequency = 'Diario';
  double _betAmount = 50;

  void _saveHabit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Hábito creado para el crecimiento 🌱', style: TextStyle(color: AppTheme.onPrimaryContainer)),
          backgroundColor: AppTheme.primaryContainer,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.of(context).pop();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Completa los campos para continuar.', style: TextStyle(color: Colors.white)),
          backgroundColor: AppTheme.errorContainer,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Nuevo Hábito'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Habit Name
              Text(
                '¿Qué quieres cultivar?',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  hintText: 'Ej. Leer 10 páginas',
                  prefixIcon: Icon(Icons.psychology_alt_rounded),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'El nombre es obligatorio';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),

              // Frequency
              Text(
                'Frecuencia',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.onBackground.withOpacity(0.04),
                      blurRadius: 15,
                    )
                  ]
                ),
                child: SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: 'Diario', 
                      label: Padding(padding: EdgeInsets.all(12.0), child: Text('Diario'))
                    ),
                    ButtonSegment(
                      value: 'Semanal', 
                      label: Padding(padding: EdgeInsets.all(12.0), child: Text('Semanal'))
                    ),
                  ],
                  selected: {_selectedFrequency},
                  onSelectionChanged: (Set<String> newSelection) {
                    setState(() {
                      _selectedFrequency = newSelection.first;
                    });
                  },
                  showSelectedIcon: false,
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.resolveWith<Color>(
                      (Set<WidgetState> states) {
                        return states.contains(WidgetState.selected) 
                            ? AppTheme.primaryContainer 
                            : Colors.transparent;
                      },
                    ),
                    foregroundColor: WidgetStateProperty.resolveWith<Color>(
                      (Set<WidgetState> states) {
                        return states.contains(WidgetState.selected) 
                            ? AppTheme.onPrimaryContainer 
                            : AppTheme.onBackground;
                      },
                    ),
                    side: const WidgetStatePropertyAll(BorderSide.none),
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Bet Amount
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Apuesta de progreso',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppTheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '🪙 ${_betAmount.toInt()} HC',
                      style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.onSecondaryContainer),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Skin in the game: Apuesta por tu crecimiento.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.onBackground.withOpacity(0.6)
                ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(color: AppTheme.onBackground.withOpacity(0.04), blurRadius: 15)
                  ]
                ),
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: AppTheme.secondary,
                    inactiveTrackColor: AppTheme.surfaceVariant,
                    thumbColor: AppTheme.secondary,
                    overlayColor: AppTheme.secondary.withOpacity(0.2),
                    valueIndicatorColor: AppTheme.secondary,
                  ),
                  child: Slider(
                    value: _betAmount,
                    min: 10,
                    max: 500,
                    divisions: 49,
                    label: _betAmount.round().toString(),
                    onChanged: (value) {
                      setState(() {
                        _betAmount = value;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 48),

              // Save Button
              ElevatedButton(
                onPressed: _saveHabit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.secondaryContainer,
                  foregroundColor: AppTheme.onSecondaryContainer,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shadowColor: Colors.transparent,
                ),
                child: const Text('Crear Hábito'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

