import 'package:addons_maker_desktop/services/app_settings.dart';
import 'package:addons_maker_desktop/screens/about_screen.dart';
import 'package:addons_maker_desktop/screens/create_project_screen.dart';
import 'package:addons_maker_desktop/screens/project_workspace.dart';
import 'package:addons_maker_desktop/screens/settings_screen.dart';
import 'package:addons_maker_desktop/theme/theme.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:addons_maker_desktop/services/recent_projects_service.dart';
import 'package:forui/forui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppSettings.instance.load();
  runApp(const Application());
}

class Application extends StatelessWidget {
  const Application({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = AppSettings.instance;

    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) {
        final touch = const <TargetPlatform>{
          TargetPlatform.android,
          TargetPlatform.iOS,
          TargetPlatform.fuchsia,
        }.contains(defaultTargetPlatform);

        // Material UI theme using Light Steel
        // and the user's selected accent.
        ThemeData material(ThemeData base) {
          final accent = ColorScheme.fromSeed(
            seedColor: Color(settings.accent),
            brightness: base.brightness,
          );

          final scheme = base.colorScheme.copyWith(
            primary: accent.primary,
            onPrimary: accent.onPrimary,
            primaryContainer: accent.primaryContainer,
            onPrimaryContainer: accent.onPrimaryContainer,
          );

          return ThemeData(
            useMaterial3: true,
            colorScheme: scheme,
            scaffoldBackgroundColor: scheme.surface,
            fontFamily: settings.uiFont == 'Default' ? null : settings.uiFont,
          );
        }

        final materialLight = material(AppTheme.light);
        final materialDark = material(AppTheme.dark);

        // Match ForUI to the Material color scheme.
        FThemeData forui(ThemeData materialTheme) {
          final scheme = materialTheme.colorScheme;

          final base = scheme.brightness == Brightness.dark
              ? (touch
                    ? FTheme.neutral.dark.touch
                    : FTheme.neutral.dark.desktop)
              : (touch
                    ? FTheme.neutral.light.touch
                    : FTheme.neutral.light.desktop);

          final colors = FColors(
            brightness: scheme.brightness,
            systemOverlayStyle: base.colors.systemOverlayStyle,
            barrier: base.colors.barrier,

            background: scheme.surface,
            foreground: scheme.onSurface,

            primary: scheme.primary,
            primaryForeground: scheme.onPrimary,

            secondary: scheme.surfaceContainer,
            secondaryForeground: scheme.onSurface,

            muted: scheme.surfaceContainer,
            mutedForeground: scheme.onSurfaceVariant,

            destructive: scheme.error,
            destructiveForeground: scheme.onError,

            error: scheme.error,
            errorForeground: scheme.onError,

            card: scheme.surfaceContainerLowest,
            border: scheme.outlineVariant,
          );

          final font = settings.uiFont == 'Default'
              ? FTypeface.defaultFontFamily
              : settings.uiFont;

          return FThemeData(
            touch: touch,
            colors: colors,
            typography: base.typography.copyWith(
              body: FTypeface.inherit(
                colors: colors,
                touch: touch,
                fontFamily: font,
              ),
              display: FTypeface.inherit(
                colors: colors,
                touch: touch,
                fontFamily: font,
              ),
            ),
          );
        }

        final foruiLight = forui(materialLight);
        final foruiDark = forui(materialDark);

        return MaterialApp(
          supportedLocales: FLocalizations.supportedLocales,
          localizationsDelegates: const [
            ...FLocalizations.localizationsDelegates,
          ],

          theme: materialLight,
          darkTheme: materialDark,

          // Respect the user's saved preference.
          themeMode: settings.themeMode,

          debugShowCheckedModeBanner: false,

          builder: (context, child) {
            final isDark = Theme.brightnessOf(context) == Brightness.dark;

            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.linear(
                  MediaQuery.textScalerOf(context).scale(1) *
                      settings.textScale,
                ),
              ),
              child: FTheme(
                data: isDark ? foruiDark : foruiLight,
                child: FToaster(child: FTooltipGroup(child: child!)),
              ),
            );
          },

          home: const HomeScreen(),
        );
      },
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _recentService = RecentProjectsService();

  List<String> _recentProjects = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadRecentProjects();
    _loadAppVersion();
  }

  Future<void> _loadRecentProjects() async {
    try {
      final projects = await _recentService.load();

      if (!mounted) return;

      setState(() {
        _recentProjects = projects;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() => _loading = false);
      _showError('Cannot load recent projects: $e');
    }
  }

  Future<void> _showError(String message) async {
    if (!mounted) return;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Project Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> _openProject(String path) async {
    final root = p.normalize(p.absolute(path));

    if (!await Directory(root).exists()) {
      await _showError('Project folder does not exist:\n$root');
      return;
    }

    try {
      final updated = await _recentService.add(root);

      if (!mounted) return;

      setState(() {
        _recentProjects = updated;
      });

      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) =>
              ProjectWorkspaceScreen(key: ValueKey(root), projectPath: root),
        ),
      );

      if (mounted) {
        await _loadRecentProjects();
      }
    } catch (e) {
      await _showError('Unable to open project: $e');
    }
  }

  Future<void> _pickProject() async {
    try {
      final uri = await FilePicker.pickDirectory(
        dialogTitle: 'Open Minecraft Bedrock Project',
      );

      if (uri == null || !mounted) return;

      if (uri.scheme != 'file') {
        throw UnsupportedError('Only local filesystem folders are supported.');
      }

      await _openProject(uri.toFilePath());
    } catch (e) {
      await _showError('Cannot select project: $e');
    }
  }

  Future<void> _createProject() async {
    final path = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const CreateProjectScreen(),
    );

    if (path == null || !mounted) return;

    await _openProject(path);
  }

  Future<void> _aboutScreen() async {
    final path = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const AboutScreen(),
    );

    if (path == null || !mounted) return;

    await _openProject(path);
  }

  Future<void> _removeRecentProject(String path) async {
    try {
      final updated = await _recentService.remove(path);

      if (!mounted) return;

      setState(() {
        _recentProjects = updated;
      });
    } catch (e) {
      await _showError('Cannot update recent projects: $e');
    }
  }

  String _appVersion = 'Loading...';

  Future<void> _loadAppVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();

      if (!mounted) return;

      setState(() {
        _appVersion = '${info.version}+${info.buildNumber}';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _appVersion = 'Unknown');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMac = Platform.isMacOS;

    return CallbackShortcuts(
      bindings: {
        SingleActivator(LogicalKeyboardKey.keyO, control: !isMac, meta: isMac):
            _pickProject,
        SingleActivator(LogicalKeyboardKey.keyN, control: !isMac, meta: isMac):
            _createProject,
      },
      child: Focus(
        autofocus: true,
        child: FScaffold(
          child: LayoutBuilder(
            builder: (context, viewport) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: viewport.maxHeight),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 850),
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text(
                              'Minecraft Addons Maker Ultimate',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 8),

                            const Text(
                              'Pick up the project where you left off.',
                              textAlign: TextAlign.center,
                            ),

                            const SizedBox(height: 24),

                            Center(
                              child: Wrap(
                                spacing: 12,
                                runSpacing: 12,
                                alignment: WrapAlignment.center,
                                children: [
                                  FButton(
                                    variant: .primary,
                                    prefix: const Icon(Icons.folder_open),
                                    onPress: _pickProject,
                                    child: const Text('Open Project'),
                                  ),
                                  FButton(
                                    variant: .secondary,
                                    prefix: const Icon(Icons.add),
                                    onPress: _createProject,
                                    child: const Text('New Project'),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 32),

                            const Text(
                              'Recent Projects',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 16),

                            if (_loading)
                              const Center(child: CircularProgressIndicator())
                            else if (_recentProjects.isEmpty)
                              const Card(
                                child: Padding(
                                  padding: EdgeInsets.all(24),
                                  child: Center(
                                    child: Text('No recent projects found.'),
                                  ),
                                ),
                              )
                            else
                              for (final path in _recentProjects)
                                Card(
                                  child: ListTile(
                                    leading: const Icon(Icons.folder_outlined),
                                    title: Text(p.basename(path)),
                                    subtitle: Text(
                                      path,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    onTap: () => _openProject(path),
                                    trailing: IconButton(
                                      tooltip: 'Remove from recent list',
                                      icon: const Icon(Icons.close),
                                      onPressed: () =>
                                          _removeRecentProject(path),
                                    ),
                                  ),
                                ),
                            const SizedBox(height: 24),
                            Wrap(
                              alignment: WrapAlignment.spaceBetween,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 16,
                              runSpacing: 12,
                              children: [
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Text(
                                      isMac
                                          ? '⌘+O  Open Project   •   ⌘+N  New Project'
                                          : 'Ctrl+O  Open Project   •   Ctrl+N  New Project',
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                    Text(
                                      'Version $_appVersion',
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Row(
                                      children: [
                                        Wrap(
                                          spacing: 8,
                                          runSpacing: 8,
                                          crossAxisAlignment:
                                              WrapCrossAlignment.center,
                                          children: [
                                            FButton(
                                              prefix: const Icon(
                                                Icons.settings,
                                              ),
                                              onPress: () => Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      SettingsScreen(),
                                                ),
                                              ),
                                              child: const Text('Settings'),
                                            ),

                                            FButton(
                                              prefix: const Icon(Icons.info),
                                              onPress: _aboutScreen,
                                              child: const Text('About'),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
