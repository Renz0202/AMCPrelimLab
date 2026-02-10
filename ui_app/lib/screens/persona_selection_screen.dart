import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/persona_model.dart';
import '../theme_provider.dart';
import '../localizations/app_localizations.dart';
import '../auth_provider.dart';
import '../app_themes.dart';
import '../services/custom_persona_service.dart';
import 'chat_screen.dart';
import 'chat_history_screen.dart';
import 'settings_screen.dart';
import 'login_screen.dart';
import 'signup_screen.dart';
import 'create_persona_screen.dart';

class PersonaSelectionScreen extends StatefulWidget {
  const PersonaSelectionScreen({super.key});

  @override
  State<PersonaSelectionScreen> createState() => _PersonaSelectionScreenState();
}

class _PersonaSelectionScreenState extends State<PersonaSelectionScreen> {
  List<Persona> allPersonas = [];

  @override
  void initState() {
    super.initState();
    _loadAllPersonas();
  }

  Future<void> _loadAllPersonas() async {
    final customPersonas = await CustomPersonaService.getCustomPersonas();
    setState(() {
      allPersonas = [...personas, ...customPersonas];
    });
  }

  void _refreshPersonas() {
    _loadAllPersonas();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<ThemeProvider>();
    final localizations = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colorScheme.primary,
              colorScheme.secondary,
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    Text(
                      localizations?.choosePersona ?? "Choose Your AI Persona",
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    Expanded(
                      child: GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 200,
                          childAspectRatio: 0.85,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                        itemCount: allPersonas.length + 1,
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return _buildCreatePersonaCard(context);
                          }
                          final persona = allPersonas[index - 1];
                          return FloatingCard(
                            persona: persona,
                            isCustom: personas.every(
                                (p) => p.personaKey != persona.personaKey),
                            onDelete: () {
                              _showDeleteDialog(persona);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                child: Consumer<ThemeProvider>(
                  builder: (context, themeProvider, _) {
                    final localizations = AppLocalizations.of(context);
                    return IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                      ),
                      tooltip: localizations?.backToHome ?? 'Back to Home',
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    );
                  },
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Consumer<ThemeProvider>(
                      builder: (context, themeProvider, _) {
                        return PopupMenuButton<String>(
                          icon: Icon(
                            themeProvider.themeMode == ThemeMode.dark
                                ? Icons.dark_mode
                                : Icons.light_mode,
                            color: Colors.white,
                          ),
                          tooltip: 'Theme Settings',
                          color: Colors.white,
                          onSelected: (value) {
                            if (value == 'mode_light') {
                              themeProvider.setTheme(ThemeMode.light);
                              return;
                            }
                            if (value == 'mode_dark') {
                              themeProvider.setTheme(ThemeMode.dark);
                              return;
                            }
                            if (value == 'mode_system') {
                              themeProvider.setTheme(ThemeMode.system);
                              return;
                            }

                            AppThemeStyle? selectedStyle;
                            switch (value) {
                              case 'classic':
                                selectedStyle = AppThemeStyle.classic;
                                break;
                              case 'ocean':
                                selectedStyle = AppThemeStyle.ocean;
                                break;
                              case 'sunset':
                                selectedStyle = AppThemeStyle.sunset;
                                break;
                              case 'forest':
                                selectedStyle = AppThemeStyle.forest;
                                break;
                              case 'purple':
                                selectedStyle = AppThemeStyle.purple;
                                break;
                            }
                            if (selectedStyle != null) {
                              themeProvider.setThemeStyle(selectedStyle);
                            }
                          },
                          itemBuilder: (context) => [
                            PopupMenuItem(
                              enabled: false,
                              child: Text(
                                'Theme Mode',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ),
                            const PopupMenuItem(
                              value: 'mode_light',
                              child: Row(
                                children: [
                                  Icon(Icons.light_mode, color: Colors.black87),
                                  SizedBox(width: 12),
                                  Text('Light'),
                                ],
                              ),
                            ),
                            const PopupMenuItem(
                              value: 'mode_dark',
                              child: Row(
                                children: [
                                  Icon(Icons.dark_mode, color: Colors.black87),
                                  SizedBox(width: 12),
                                  Text('Dark'),
                                ],
                              ),
                            ),
                            const PopupMenuItem(
                              value: 'mode_system',
                              child: Row(
                                children: [
                                  Icon(Icons.settings_suggest,
                                      color: Colors.black87),
                                  SizedBox(width: 12),
                                  Text('System'),
                                ],
                              ),
                            ),
                            const PopupMenuDivider(),
                            PopupMenuItem(
                              enabled: false,
                              child: Text(
                                'Theme Styles',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ),
                            ...AppThemeStyle.values.map((style) {
                              final isSelected =
                                  themeProvider.themeStyle == style;
                              return PopupMenuItem(
                                value: style.name,
                                child: Row(
                                  children: [
                                    Icon(
                                      AppThemes.getThemeIcon(style),
                                      color: AppThemes.getThemeColor(style),
                                    ),
                                    const SizedBox(width: 12),
                                    Text(AppThemes.getThemeName(style)),
                                    if (isSelected) ...[
                                      const Spacer(),
                                      const Icon(
                                        Icons.check,
                                        color: Colors.green,
                                      ),
                                    ],
                                  ],
                                ),
                              );
                            }),
                          ],
                        );
                      },
                    ),
                    PopupMenuButton<String>(
                      icon: const Icon(Icons.menu, color: Colors.white),
                      color: Colors.white,
                      onSelected: (value) {
                        if (value == 'login') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoginScreen(),
                            ),
                          );
                        } else if (value == 'signup') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SignupScreen(),
                            ),
                          );
                        } else if (value == 'logout') {
                          context.read<AuthProvider>().logout();
                        } else if (value == 'settings') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SettingsScreen(),
                            ),
                          );
                        } else if (value == 'history') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ChatHistoryScreen(),
                            ),
                          );
                        }
                      },
                      itemBuilder: (context) {
                        final localizations = AppLocalizations.of(context);
                        final authProvider =
                            Provider.of<AuthProvider>(context, listen: false);
                        return [
                          if (!authProvider.isLoggedIn) ...[
                            PopupMenuItem(
                              value: 'login',
                              child: Text(localizations?.signIn ?? 'Sign In'),
                            ),
                            const PopupMenuItem(
                              value: 'signup',
                              child: Text('Create Account'),
                            ),
                          ],
                          if (authProvider.isLoggedIn)
                            const PopupMenuItem(
                              value: 'logout',
                              child: Text('Logout'),
                            ),
                          PopupMenuItem(
                            value: 'settings',
                            child: Text(localizations?.settings ?? 'Settings'),
                          ),
                          PopupMenuItem(
                            value: 'history',
                            child: Text(
                                localizations?.chatHistory ?? 'Chat History'),
                          ),
                        ];
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCreatePersonaCard(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const CreatePersonaScreen(),
          ),
        ).then((_) => _refreshPersonas());
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [
              Colors.white24,
              Colors.white12,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(color: Colors.white30, width: 2),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.add_circle_outline, size: 40, color: Colors.white70),
            SizedBox(height: 12),
            Text(
              'Create\nPersona',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(Persona persona) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Persona?'),
        content: Text('Are you sure you want to delete ${persona.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              await CustomPersonaService.deleteCustomPersona(
                  persona.personaKey);
              _refreshPersonas();
              if (mounted) Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class FloatingCard extends StatefulWidget {
  final Persona persona;
  final bool isCustom;
  final VoidCallback? onDelete;
  const FloatingCard({
    super.key,
    required this.persona,
    this.isCustom = false,
    this.onDelete,
  });

  @override
  State<FloatingCard> createState() => _FloatingCardState();
}

class _FloatingCardState extends State<FloatingCard> {
  bool isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovering = true),
      onExit: (_) => setState(() => isHovering = false),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ChatScreen(persona: widget.persona),
            ),
          );
        },
        onLongPress: widget.isCustom
            ? () {
                widget.onDelete?.call();
              }
            : null,
        child: Stack(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              transform: Matrix4.identity()
                ..translate(0, isHovering ? -8 : 0)
                ..scale(isHovering ? 1.03 : 1.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                  image: widget.persona.imageAsset.startsWith('http')
                      ? NetworkImage(widget.persona.imageAsset)
                      : AssetImage(widget.persona.imageAsset) as ImageProvider,
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.25),
                    BlendMode.darken,
                  ),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isHovering ? 0.35 : 0.2),
                    blurRadius: isHovering ? 20 : 12,
                    offset: Offset(0, isHovering ? 8 : 5),
                  ),
                ],
              ),
              child: Container(
                alignment: Alignment.bottomLeft,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.7),
                    ],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.persona.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              color: Colors.black,
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.persona.description,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          shadows: [
                            Shadow(
                              color: Colors.black,
                              blurRadius: 3,
                            ),
                          ],
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (widget.isCustom)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.8),
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(4),
                  child: const Icon(Icons.edit, size: 16, color: Colors.white),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
