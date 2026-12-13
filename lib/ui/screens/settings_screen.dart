import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'package:ayas_languageland/logic/services/app_state.dart';
import 'package:ayas_languageland/logic/services/app_localizations.dart';
import 'package:ayas_languageland/logic/services/audio_service.dart';
import 'package:ayas_languageland/logic/services/tts_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    const accent = AppColors.errorPink;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF0F0F17) : const Color(0xFFFFF5F8);
    final cardColor = isDark ? const Color(0xFF1C1C28) : Colors.white;
    final textColor = isDark ? const Color(0xFFEDEDF2) : const Color(0xFF2C2C2C);
    final subTextColor = isDark ? const Color(0xFFA0A0B0) : Colors.grey.shade600;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [const Icon(Icons.settings, color: accent, size: 32), const SizedBox(width: 12), Text(AppLoc.t('settings_title'), style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: textColor))]),
              const SizedBox(height: 32),
              _SectionTitle(title: AppLoc.t('appearance'), textColor: subTextColor),
              _SettingCard(
                cardColor: cardColor,
                child: Column(
                  children: [
                    SwitchListTile(
                      title: Text(AppLoc.t('dark_theme'), style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
                      subtitle: Text(AppLoc.t('dark_theme_sub'), style: TextStyle(color: subTextColor, fontSize: 12)),
                      secondary: Icon(Icons.dark_mode, color: isDark ? accent : Colors.grey),
                      activeColor: Colors.white, activeTrackColor: accent,
                      value: AppState.isDarkMode,
                      onChanged: (value) { AudioService.playSound('tap.mp3'); setState(() => AppState.toggleTheme()); },
                    ),
                    Divider(color: isDark ? Colors.grey.shade800 : Colors.grey.shade200, height: 1),
                    ListTile(
                      leading: Icon(Icons.language, color: accent),
                      title: Text(AppLoc.t('language'), style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
                      trailing: PopupMenuButton<String>(
                        icon: Icon(Icons.language, color: accent),
                        tooltip: 'Change language',
                        onSelected: (String newValue) {
                          AudioService.playSound('tap.mp3');
                          setState(() { AppState.setLanguage(newValue); });
                        },
                        itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                          PopupMenuItem<String>(value: 'ru', child: Text(AppLoc.t('russian'), style: TextStyle(color: textColor))),
                          PopupMenuItem<String>(value: 'en', child: Text(AppLoc.t('english'), style: TextStyle(color: textColor))),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _SectionTitle(title: AppLoc.t('sound_tts'), textColor: subTextColor),
              _SettingCard(
                cardColor: cardColor,
                child: Column(
                  children: [
                    SwitchListTile(
                      title: Text(AppLoc.t('sound_fx'), style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
                      subtitle: Text(AppLoc.t('sound_fx_sub'), style: TextStyle(color: subTextColor, fontSize: 12)),
                      secondary: Icon(Icons.volume_up, color: AppState.isSoundEnabled ? accent : Colors.grey),
                      activeColor: Colors.white, activeTrackColor: accent,
                      value: AppState.isSoundEnabled,
                      onChanged: (value) { setState(() { AppState.isSoundEnabled = value; AppState.save(); if (AudioService.isSoundEnabled != value) AudioService.toggleSound(); }); },
                    ),
                    Divider(color: isDark ? Colors.grey.shade800 : Colors.grey.shade200, height: 1),
                    SwitchListTile(
                      title: Text(AppLoc.t('bg_music'), style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
                      subtitle: Text(AppLoc.t('bg_music_sub'), style: TextStyle(color: subTextColor, fontSize: 12)),
                      secondary: Icon(Icons.music_note, color: AppState.isMusicEnabled ? accent : Colors.grey),
                      activeColor: Colors.white, activeTrackColor: accent,
                      value: AppState.isMusicEnabled,
                      onChanged: (value) { setState(() { AppState.isMusicEnabled = value; AppState.save(); if (AudioService.isMusicEnabled != value) AudioService.toggleMusic(); }); },
                    ),
                    Divider(color: isDark ? Colors.grey.shade800 : Colors.grey.shade200, height: 1),
                    SwitchListTile(
                      title: Text(AppLoc.t('tts_voice'), style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
                      subtitle: Text(AppLoc.t('tts_voice_sub'), style: TextStyle(color: subTextColor, fontSize: 12)),
                      secondary: Icon(Icons.record_voice_over, color: AppState.isTTSEnabled ? accent : Colors.grey),
                      activeColor: Colors.white, activeTrackColor: accent,
                      value: AppState.isTTSEnabled,
                      onChanged: (value) { setState(() { AppState.isTTSEnabled = value; AppState.save(); TtsService.instance.setEnabled(value); }); },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _SectionTitle(title: AppLoc.t('data'), textColor: subTextColor),
              _SettingCard(
                cardColor: cardColor,
                child: ListTile(
                  leading: const Icon(Icons.delete_forever, color: Colors.red),
                  title: Text(AppLoc.t('reset'), style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                  subtitle: Text(AppLoc.t('reset_sub'), style: TextStyle(color: subTextColor, fontSize: 12)),
                  trailing: const Icon(Icons.chevron_right, color: Colors.red),
                  onTap: () => _showResetDialog(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showResetDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Theme.of(context).cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Are you sure?', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text('All progress will be deleted.', textAlign: TextAlign.center),
        actions: [
          Row(
            children: [
              Expanded(child: TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel'))),
              Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white), onPressed: () async { Navigator.pop(ctx); await AppState.resetProgress(); }, child: const Text('Delete'))),
            ],
          )
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title; final Color textColor;
  const _SectionTitle({required this.title, required this.textColor});
  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.only(bottom: 8, left: 8), child: Text(title.toUpperCase(), style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2, color: textColor)));
  }
}

class _SettingCard extends StatelessWidget {
  final Widget child; final Color cardColor;
  const _SettingCard({required this.child, required this.cardColor});
  @override
  Widget build(BuildContext context) {
    return Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))]), child: Material(color: cardColor, borderRadius: BorderRadius.circular(16), clipBehavior: Clip.antiAlias, child: child));
  }
}