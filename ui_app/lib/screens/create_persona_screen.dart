import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ui_app/models/persona_model.dart';
import 'package:ui_app/services/custom_persona_service.dart';
import 'package:ui_app/theme_provider.dart';

class CreatePersonaScreen extends StatefulWidget {
  final Persona? editingPersona;
  const CreatePersonaScreen({super.key, this.editingPersona});

  @override
  State<CreatePersonaScreen> createState() => _CreatePersonaScreenState();
}

class _CreatePersonaScreenState extends State<CreatePersonaScreen> {
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  Color _selectedThemePrimary = const Color(0xFF667EEA);
  Color _selectedThemeSecondary = const Color(0xFF764BA2);
  Color _selectedUserBubbleColor = const Color(0xFF667EEA);
  Color _selectedAssistantBubbleColor = const Color(0xFFF5F5F5);

  final List<Color> _predefinedColors = [
    const Color(0xFF667EEA), // Purple
    const Color(0xFF764BA2), // Dark Purple
    const Color(0xFF1E88E5), // Blue
    const Color(0xFF43A047), // Green
    const Color(0xFFE53935), // Red
    const Color(0xFFFB8C00), // Orange
    const Color(0xFF00ACC1), // Cyan
    const Color(0xFF6A1B9A), // Deep Purple
    const Color(0xFF546E7A), // Grey
    const Color(0xFF8D6E63), // Brown
    const Color(0xFFF5F5F5), // Light
    const Color(0xFF212121), // Dark
  ];

  @override
  void initState() {
    super.initState();
    _nameController =
        TextEditingController(text: widget.editingPersona?.name ?? '');
    _descriptionController =
        TextEditingController(text: widget.editingPersona?.description ?? '');
    if (widget.editingPersona != null) {
      _selectedThemePrimary =
          widget.editingPersona!.themePrimary ?? const Color(0xFF667EEA);
      _selectedThemeSecondary =
          widget.editingPersona!.themeSecondary ?? const Color(0xFF764BA2);
      _selectedUserBubbleColor =
          widget.editingPersona!.userBubbleColor ?? const Color(0xFF667EEA);
      _selectedAssistantBubbleColor =
          widget.editingPersona!.assistantBubbleColor ??
              const Color(0xFFF5F5F5);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _savePersona() async {
    if (_nameController.text.isEmpty || _descriptionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    final personaKey = widget.editingPersona?.personaKey ??
        'custom_${DateTime.now().millisecondsSinceEpoch}';

    final newPersona = Persona(
      name: _nameController.text,
      description: _descriptionController.text,
      imageAsset: 'assets/images/personas/general_ai.png',
      personaKey: personaKey,
      themePrimary: _selectedThemePrimary,
      themeSecondary: _selectedThemeSecondary,
      userBubbleColor: _selectedUserBubbleColor,
      assistantBubbleColor: _selectedAssistantBubbleColor,
    );

    await CustomPersonaService.saveCustomPersona(newPersona);
    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Persona saved successfully')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    context.watch<ThemeProvider>();
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textColor = colorScheme.onSurface;
    final hintColor = textColor.withOpacity(0.6);
    final fieldFill = colorScheme.surfaceContainerHighest;

    return Scaffold(
      appBar: AppBar(
        title: Text(
            widget.editingPersona != null ? 'Edit Persona' : 'Create Persona'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Persona Name', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _nameController,
                    style: TextStyle(color: textColor),
                    decoration: InputDecoration(
                      hintText: 'Enter persona name',
                      hintStyle: TextStyle(color: hintColor),
                      border: const OutlineInputBorder(),
                      filled: true,
                      fillColor: fieldFill,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text('Description', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _descriptionController,
                    maxLines: 3,
                    style: TextStyle(color: textColor),
                    decoration: InputDecoration(
                      hintText: 'Enter persona description',
                      hintStyle: TextStyle(color: hintColor),
                      border: const OutlineInputBorder(),
                      filled: true,
                      fillColor: fieldFill,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text('Theme Colors', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12),
                  _buildColorSelector('Primary Theme', _selectedThemePrimary,
                      (color) {
                    setState(() => _selectedThemePrimary = color);
                  }),
                  const SizedBox(height: 12),
                  _buildColorSelector(
                      'Secondary Theme', _selectedThemeSecondary, (color) {
                    setState(() => _selectedThemeSecondary = color);
                  }),
                  const SizedBox(height: 12),
                  _buildColorSelector('User Bubble', _selectedUserBubbleColor,
                      (color) {
                    setState(() => _selectedUserBubbleColor = color);
                  }),
                  const SizedBox(height: 12),
                  _buildColorSelector(
                      'AI Bubble', _selectedAssistantBubbleColor, (color) {
                    setState(() => _selectedAssistantBubbleColor = color);
                  }),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _savePersona,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorScheme.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text('Save Persona'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildColorSelector(
    String label,
    Color selectedColor,
    Function(Color) onColorChanged,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _predefinedColors.map((color) {
            final isSelected = color.value == selectedColor.value;
            return GestureDetector(
              onTap: () => onColorChanged(color),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected
                        ? colorScheme.onSurface
                        : colorScheme.onSurface.withOpacity(0.25),
                    width: isSelected ? 3 : 1,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                              color: color.withOpacity(0.5), blurRadius: 8)
                        ]
                      : [],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
