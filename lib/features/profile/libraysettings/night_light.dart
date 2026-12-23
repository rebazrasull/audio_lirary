import 'package:audio_library/bottomnavbar/page/bottom_nav_bar.dart';
import 'package:audio_library/features/profile/wighet/library_settings.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';

final themeModeNotifier = ValueNotifier<ThemeMode>(ThemeMode.light);

class ThemeSelectorApp extends StatelessWidget {
  const ThemeSelectorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeModeNotifier,
      builder: (context, mode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          themeMode: mode,
          theme: FlexThemeData.light(
            scheme: FlexScheme.indigoM3,
            surfaceMode: FlexSurfaceMode.levelSurfacesLowScaffold,
            blendLevel: 7,
          ),
          darkTheme: FlexThemeData.dark(
            scheme: FlexScheme.indigoM3,
            surfaceMode: FlexSurfaceMode.levelSurfacesLowScaffold,
            blendLevel: 13,
          ),
          home: const ThemeModeSelectorPage(),
        );
      },
    );
  }
}

class ThemeModeSelectorPage extends StatelessWidget {
  const ThemeModeSelectorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final lightTheme = FlexThemeData.light(scheme: FlexScheme.indigoM3);
    final darkTheme = FlexThemeData.dark(scheme: FlexScheme.indigoM3);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dark_Light'
          ),
          centerTitle: true,
          automaticallyImplyLeading: false,
          leading: GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => BottomNavBar(
                  
                
                  )
                  ),
              );
            },
            child: Icon(
              Icons.arrow_back_ios
              )
              ),
          ),    
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ValueListenableBuilder<ThemeMode>(
          valueListenable: themeModeNotifier,
          builder: (context, currentMode, _) {
            return Row(
              children: [
                Expanded(
                  child: _ThemePreviewCard(
                    label: 'Dark',
                    themeData: darkTheme,
                    selected: currentMode == ThemeMode.dark,
                    onTap: () => themeModeNotifier.value = ThemeMode.dark,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _ThemePreviewCard(
                    label: 'Light',
                    themeData: lightTheme,
                    selected: currentMode == ThemeMode.light,
                    onTap: () => themeModeNotifier.value = ThemeMode.light,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ThemePreviewCard extends StatelessWidget {
  const _ThemePreviewCard({
    required this.label,
    required this.themeData,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final ThemeData themeData;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final activeColor = Theme.of(context).colorScheme.primary;
    final previewScheme = themeData.colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            height: 170,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: previewScheme.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: selected ? activeColor : Theme.of(context).dividerColor,
                width: selected ? 2.5 : 1.2,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 18,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: previewScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  height: 12,
                  width: 90,
                  decoration: BoxDecoration(
                    color: previewScheme.onSurface.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: previewScheme.secondaryContainer.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                ),
          ),
          const SizedBox(height: 6),
          _RadioCircle(selected: selected, activeColor: activeColor),
        ],
      ),
    );
  }
}

class _RadioCircle extends StatelessWidget {
  const _RadioCircle({required this.selected, required this.activeColor});

  final bool selected;
  final Color activeColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? activeColor : Theme.of(context).colorScheme.outline,
          width: 2,
        ),
      ),
      child: selected
          ? Center(
              child: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: activeColor,
                ),
              ),
            )
          : null,
    );
  }
}