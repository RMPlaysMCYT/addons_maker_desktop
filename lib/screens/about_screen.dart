import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  String version = '';
  String buildNumber = '';

  @override
  void initState() {
    super.initState();
    _loadAppInfo();
  }

  Future<void> _loadAppInfo() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      setState(() {
        version = packageInfo.version;
        buildNumber = packageInfo.buildNumber;
      });
    } on PlatformException catch (e) {
      print('Failed to get app info: $e');
    }
  }

  Future<void> _copySystemInfo() async {
    final systemInfo =
        '''
        Addons Maker Ultimate
        Version: $version
        Build: $buildNumber
        OS: ${Platform.operatingSystem}
        OS Version: ${Platform.operatingSystemVersion}
        CPU Threads: ${Platform.numberOfProcessors}
        Dart Version: ${Platform.version}
        ''';

    await Clipboard.setData(ClipboardData(text: systemInfo));

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('System information copied.')));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dialog(
      insetPadding: const EdgeInsets.all(24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 600,
          maxHeight: 650,
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Dialog header
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'About the application',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close',
                    onPressed: () =>
                        Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),

              const Divider(),

              // Scrollable content
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 24),

                      // Replace with your application logo
                      Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          color: theme.colorScheme
                              .primaryContainer,
                          borderRadius:
                              BorderRadius.circular(20),
                        ),
                        child: Icon(
                          Icons.widgets_outlined,
                          size: 52,
                          color: theme.colorScheme
                              .onPrimaryContainer,
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        'Addons Maker Ultimate',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Version $version'
                        '${buildNumber.isNotEmpty ? ' · Build $buildNumber' : ''}',
                        style: theme.textTheme.bodyMedium,
                      ),

                      const SizedBox(height: 16),

                      const Text(
                        'Developed by RMPlaysMCYT',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 12),

                      const Text(
                        'A cross-platform development '
                        'environment for creating Minecraft '
                        'Bedrock add-ons.',
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 24),
                      const Divider(),
                      const SizedBox(height: 12),

                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          OutlinedButton.icon(
                            icon: const Icon(
                              Icons.description_outlined,
                            ),
                            label: const Text(
                              'Third-party Licenses',
                            ),
                            onPressed: () {
                              showLicensePage(
                                context: context,
                                applicationName:
                                    'Addons Maker Ultimate',
                                applicationVersion: version,
                                applicationLegalese:
                                    'Copyright © 2026 '
                                    'RMPlaysMCYT',
                              );
                            },
                          ),
                          OutlinedButton.icon(
                            icon: const Icon(Icons.copy),
                            label: const Text(
                              'Copy System Info',
                            ),
                            onPressed: _copySystemInfo,
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),
                      const Divider(),
                      const SizedBox(height: 12),

                      Text(
                        'Not an official Minecraft product. '
                        'Not approved by or associated with '
                        'Mojang or Microsoft.',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall,
                      ),

                      const SizedBox(height: 12),

                      Text(
                        'Copyright © 2026 RMPlaysMCYT',
                        style: theme.textTheme.bodySmall,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () =>
                      Navigator.of(context).pop(),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
