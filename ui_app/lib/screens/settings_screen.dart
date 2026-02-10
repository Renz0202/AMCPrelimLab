import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../language_provider.dart';
import '../localizations/app_localizations.dart';
import '../theme_provider.dart';
import '../app_themes.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _selectedLanguage = 'en';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final languageProvider = context.watch<LanguageProvider>();
    final themeProvider = context.watch<ThemeProvider>();
    final localizations = AppLocalizations.of(context);
    _selectedLanguage = languageProvider.locale.languageCode;
    return Scaffold(
      appBar: AppBar(
        title: Text(localizations?.settings ?? 'Settings'),
        backgroundColor: theme.colorScheme.primary,
        iconTheme: IconThemeData(color: theme.colorScheme.onPrimary),
        titleTextStyle: TextStyle(
          color: theme.colorScheme.onPrimary,
          fontSize: 20,
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: ListView(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              children: [
                // Theme Section
                Text(
                  'Theme Settings',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  elevation: 2,
                  color: isDark ? Colors.grey[850] : Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Theme Mode Selection
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Text(
                            'Theme Mode',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white : Colors.black,
                            ),
                          ),
                        ),
                        RadioListTile<ThemeMode>(
                          value: ThemeMode.light,
                          groupValue: themeProvider.themeMode,
                          onChanged: (value) {
                            if (value != null) {
                              themeProvider.setTheme(value);
                            }
                          },
                          title: Text(
                            'Light',
                            style: TextStyle(
                              color: isDark ? Colors.white : Colors.black,
                            ),
                          ),
                          secondary: const Icon(Icons.light_mode),
                          activeColor: theme.colorScheme.primary,
                        ),
                        RadioListTile<ThemeMode>(
                          value: ThemeMode.dark,
                          groupValue: themeProvider.themeMode,
                          onChanged: (value) {
                            if (value != null) {
                              themeProvider.setTheme(value);
                            }
                          },
                          title: Text(
                            'Dark',
                            style: TextStyle(
                              color: isDark ? Colors.white : Colors.black,
                            ),
                          ),
                          secondary: const Icon(Icons.dark_mode),
                          activeColor: theme.colorScheme.primary,
                        ),
                        RadioListTile<ThemeMode>(
                          value: ThemeMode.system,
                          groupValue: themeProvider.themeMode,
                          onChanged: (value) {
                            if (value != null) {
                              themeProvider.setTheme(value);
                            }
                          },
                          title: Text(
                            'System',
                            style: TextStyle(
                              color: isDark ? Colors.white : Colors.black,
                            ),
                          ),
                          secondary: const Icon(Icons.settings_suggest),
                          activeColor: theme.colorScheme.primary,
                        ),
                        const Divider(),
                        // Theme Style Selection
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Text(
                            'Theme Style',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white : Colors.black,
                            ),
                          ),
                        ),
                        ...AppThemeStyle.values.map((style) {
                          final isSelected = themeProvider.themeStyle == style;
                          return RadioListTile<AppThemeStyle>(
                            value: style,
                            groupValue: themeProvider.themeStyle,
                            onChanged: (value) {
                              if (value != null) {
                                themeProvider.setThemeStyle(value);
                              }
                            },
                            title: Row(
                              children: [
                                Icon(
                                  AppThemes.getThemeIcon(style),
                                  color: AppThemes.getThemeColor(style),
                                  size: 24,
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  AppThemes.getThemeName(style),
                                  style: TextStyle(
                                    color: isDark ? Colors.white : Colors.black,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                            activeColor: AppThemes.getThemeColor(style),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // Language Section
                Text(
                  '${localizations?.language} ${localizations?.chooseLanguage.toLowerCase() ?? 'Support'}',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  elevation: 2,
                  color: isDark ? Colors.grey[850] : Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: DropdownButtonFormField<String>(
                      initialValue: _selectedLanguage,
                      decoration: InputDecoration(
                        labelText: localizations?.chooseLanguage,
                        labelStyle: TextStyle(
                            color: isDark ? Colors.white70 : Colors.black54),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                              color: isDark ? Colors.white24 : Colors.black26),
                        ),
                        prefixIcon: Icon(
                          Icons.language,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                      style: TextStyle(
                          color: isDark ? Colors.white : Colors.black),
                      dropdownColor: isDark ? Colors.grey[900] : null,
                      items: [
                        DropdownMenuItem(
                            value: 'en',
                            child: Text(localizations?.english ?? 'English',
                                style: TextStyle(
                                    color:
                                        isDark ? Colors.white : Colors.black))),
                        DropdownMenuItem(
                            value: 'es',
                            child: Text(localizations?.spanish ?? 'Spanish',
                                style: TextStyle(
                                    color:
                                        isDark ? Colors.white : Colors.black))),
                        DropdownMenuItem(
                            value: 'fr',
                            child: Text(localizations?.french ?? 'French',
                                style: TextStyle(
                                    color:
                                        isDark ? Colors.white : Colors.black))),
                        DropdownMenuItem(
                            value: 'de',
                            child: Text(localizations?.german ?? 'German',
                                style: TextStyle(
                                    color:
                                        isDark ? Colors.white : Colors.black))),
                        DropdownMenuItem(
                            value: 'tl',
                            child: Text(localizations?.tagalog ?? 'Tagalog',
                                style: TextStyle(
                                    color:
                                        isDark ? Colors.white : Colors.black))),
                        DropdownMenuItem(
                            value: 'zh',
                            child: Text(localizations?.chinese ?? 'Chinese',
                                style: TextStyle(
                                    color:
                                        isDark ? Colors.white : Colors.black))),
                        DropdownMenuItem(
                            value: 'ja',
                            child: Text(localizations?.japanese ?? 'Japanese',
                                style: TextStyle(
                                    color:
                                        isDark ? Colors.white : Colors.black))),
                        DropdownMenuItem(
                            value: 'ko',
                            child: Text(localizations?.korean ?? 'Korean',
                                style: TextStyle(
                                    color:
                                        isDark ? Colors.white : Colors.black))),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            _selectedLanguage = value;
                          });
                          languageProvider.setLocale(Locale(value));
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
