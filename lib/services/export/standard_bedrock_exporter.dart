import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:archive/archive_io.dart';
import 'package:path/path.dart' as p;

import '../../models/export_options.dart';

typedef ExportProgress = void Function(
  double progress,
  String message,
);

class StandardBedrockExporter {
  const StandardBedrockExporter();

  Future<File> export(
    ExportOptions options, {
    ExportProgress? onProgress,
  }) async {
    if (!options.includeBehaviorPack &&
        !options.includeResourcePack) {
      throw StateError('Select at least one pack.');
    }

    final fileName = _safeFileName(options.fileName);

    final outputDirectory =
        Directory(options.outputDirectory);

    await outputDirectory.create(recursive: true);

    final outputFile = File(
      p.join(outputDirectory.path, '$fileName.mcaddon'),
    );

    if (await outputFile.exists()) {
      throw StateError(
        'An add-on with this filename already exists.',
      );
    }

    final tempDirectory =
        await Directory.systemTemp.createTemp(
      'amu_export_',
    );

    try {
      final packs = <File>[];

      // Behavior Pack
      if (options.includeBehaviorPack) {
        onProgress?.call(
          0.10,
          'Preparing Behavior Pack...',
        );

        final directory = Directory(
          options.behaviorPackPath ??
              p.join(options.projectPath, 'BP'),
        );

        await _validatePack(
          directory,
          options.validateManifests,
        );

        onProgress?.call(
          0.25,
          'Compressing Behavior Pack...',
        );

        final pack = await _createMcpack(
          directory: directory,
          destination: p.join(
            tempDirectory.path,
            '${fileName}_BP.mcpack',
          ),
        );

        packs.add(pack);
      }

      // Resource Pack
      if (options.includeResourcePack) {
        onProgress?.call(
          0.40,
          'Preparing Resource Pack...',
        );

        final directory = Directory(
          options.resourcePackPath ??
              p.join(options.projectPath, 'RP'),
        );

        await _validatePack(
          directory,
          options.validateManifests,
        );

        onProgress?.call(
          0.55,
          'Compressing Resource Pack...',
        );

        final pack = await _createMcpack(
          directory: directory,
          destination: p.join(
            tempDirectory.path,
            '${fileName}_RP.mcpack',
          ),
        );

        packs.add(pack);
      }

      onProgress?.call(
        0.80,
        'Creating Minecraft Add-On...',
      );

      final temporaryAddon = p.join(
        tempDirectory.path,
        '$fileName.mcaddon',
      );

      await _createMcaddon(
        packs: packs,
        destination: temporaryAddon,
      );

      // Avoid publishing an incomplete archive.
      await File(temporaryAddon).copy(outputFile.path);

      onProgress?.call(
        1.0,
        'Export completed successfully.',
      );

      return outputFile;
    } finally {
      if (await tempDirectory.exists()) {
        await tempDirectory.delete(recursive: true);
      }
    }
  }

  Future<void> _validatePack(
    Directory directory,
    bool validateManifest,
  ) async {
    if (!await directory.exists()) {
      throw StateError(
        'Pack directory not found: ${directory.path}',
      );
    }

    final manifestFile = File(
      p.join(directory.path, 'manifest.json'),
    );

    if (!await manifestFile.exists()) {
      throw StateError(
        'Missing manifest.json in ${directory.path}',
      );
    }

    if (!validateManifest) return;

    final decoded = jsonDecode(
      await manifestFile.readAsString(),
    );

    if (decoded is! Map<String, dynamic>) {
      throw FormatException(
        'Invalid manifest: ${directory.path}',
      );
    }

    final header = decoded['header'];
    final modules = decoded['modules'];

    if (header is! Map ||
        header['uuid'] is! String ||
        header['name'] is! String ||
        !header.containsKey('version')) {
      throw FormatException(
        'Invalid manifest header: ${directory.path}',
      );
    }

    if (modules is! List || modules.isEmpty) {
      throw FormatException(
        'Missing manifest modules: ${directory.path}',
      );
    }
  }

  Future<File> _createMcpack({
    required Directory directory,
    required String destination,
  }) async {
    final sourcePath = directory.path;

    await Isolate.run(() {
      final encoder = ZipFileEncoder();

      encoder.create(destination);

      try {
        encoder.addDirectorySync(
          Directory(sourcePath),

          // Important: manifest.json must be at the root.
          includeDirName: false,

          // Avoid following external symbolic links.
          followLinks: false,
        );
      } finally {
        encoder.closeSync();
      }
    });

    return File(destination);
  }

  Future<void> _createMcaddon({
    required List<File> packs,
    required String destination,
  }) async {
    final packPaths = packs
        .map((file) => file.path)
        .toList();

    await Isolate.run(() {
      final encoder = ZipFileEncoder();

      // The internal .mcpack files are already compressed.
      encoder.create(
        destination,
        level: ZipFileEncoder.store,
      );

      try {
        for (final packPath in packPaths) {
          encoder.addFileSync(
            File(packPath),
            p.basename(packPath),
          );
        }
      } finally {
        encoder.closeSync();
      }
    });
  }

  String _safeFileName(String input) {
    var name = input.trim();

    if (name.toLowerCase().endsWith('.mcaddon')) {
      name = name.substring(0, name.length - 8);
    }

    name = name.replaceAll(
      RegExp(r'[<>:"/\\|?*\x00-\x1F]'),
      '_',
    );

    name = name.replaceAll(RegExp(r'[. ]+$'), '');

    if (name.isEmpty) {
      throw ArgumentError('Invalid export filename.');
    }

    if (RegExp(
      r'^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(\.|$)',
      caseSensitive: false,
    ).hasMatch(name)) {
      name = '_$name';
    }

    return name;
  }
}