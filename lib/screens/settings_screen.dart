import 'package:addons_maker_desktop/services/pack_artwork_service.dart';
import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:forui/forui.dart' show FButton;
import 'package:url_launcher/url_launcher.dart';

import '../models/framework_config.dart';
import '../services/prerequisite_service.dart';
import '../services/project_generator.dart';

import 'dart:io';

import 'package:path/path.dart' as p;

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _frameworkConfig = FrameworkConfig();

  @override
  void initState() {
    super.initState();
    // _loadFrameworkConfig();
  }

  // Future<void> _loadFrameworkConfig() async {
  //   final config = await FrameworkConfig.load();
  //   setState(() {
  //     _frameworkConfig.frameworkPath = config.frameworkPath;
  //     _frameworkConfig.projectPath = config.projectPath;
  //     _frameworkConfig.packArtworkPath = config.packArtworkPath;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Column(children: [
        SizedBox(child: Row(children: [],),),
        const Divider(height: 1),
        Expanded(child: Container(),)
      ],)
    );
  }
}