import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

import '../models/addon_tempate.dart';

class TemplateInstaller {
  const TemplateInstaller();

  static const _assets = 'assets/bedrock_templates';
  static final _idPattern = RegExp(r'^[a-z][a-z0-9_]*:[a-z][a-z0-9_]*$');

  static const Map<String, String> _customComponentHandlers = {
    'onPlayerInteract': r'''    onPlayerInteract(event) {
      const { player, block } = event;
      player?.sendMessage(`Interacted with ${block.typeId}`);
    }''',
    'beforeOnPlayerPlace': r'''    beforeOnPlayerPlace(event) {
      // Before-event context: use event.cancel to prevent placement.
    }''',
    'onPlace': r'''    onPlace(event) {
      // Add a visual action for block placement here.
    }''',
    'onPlayerDestroy': r'''    onPlayerDestroy(event) {
      // Add a visual action for player destruction here.
    }''',
    'onEntityFallOn': r'''    onEntityFallOn(event) {
      // Configure a fall-on action here.
    }''',
    'onStepOn': r'''    onStepOn(event) {
      // Configure a step-on action here.
    }''',
    'onStepOff': r'''    onStepOff(event) {
      // Configure a step-off action here.
    }''',
    'onRandomTick': r'''    onRandomTick(event) {
      // Configure a random-tick action here.
    }''',
    'onTick': r'''    onTick(event) {
      // Configure a scheduled-tick action here.
    }''',
  };

  Future<GeneratedTemplate> install(
    TemplateRequestfromUser request, {
    required String bpPath,
    required String rpPath,
  }) async {
    final id = request.identifier.trim();
    if (!_idPattern.hasMatch(id) || id.startsWith('minecraft:')) {
      throw const FormatException(
        'Use an identifier such as myaddon:my_block.',
      );
    }

    final ns = id.split(':').first;
    final name = id.split(':').last;
    final label = request.displayName.trim().isEmpty
        ? name.replaceAll('_', ' ')
        : request.displayName.trim();
    final alias = '${ns}_$name';

    if (!await File(p.join(bpPath, 'manifest.json')).exists() ||
        !await File(p.join(rpPath, 'manifest.json')).exists()) {
      throw const FileSystemException(
        'Existing BP and RP manifests are required.',
      );
    }

    final newFiles = <String, Uint8List>{};
    final sharedFiles = <String, Uint8List>{};
    final languageEntries = <String, String>{};
    final assetPath = p.join(rpPath, 'textures');
    String mainFile;

    switch (request.template) {
      case AddonTemplate.basicBlock:
        mainFile = p.join(bpPath, 'blocks', '$name.json');
        newFiles[mainFile] = await _loadJsonTemplate(
          '$_assets/basic_block/BP/blocks/basic_block.json',
          {'rmstarter:basic_block': id, 'rmstarter_basic_block': alias},
          formatVersion: request.minecraftFormatVersion,
        );
        newFiles[p.join(
          assetPath,
          'blocks',
          ns,
          '$name.png',
        )] = await _loadAsset(
          '$_assets/basic_block/RP/textures/blocks/basic_block.png',
        );
        await _mergeAtlas(
          sharedFiles,
          p.join(assetPath, 'terrain_texture.json'),
          alias: alias,
          texture: 'textures/blocks/$ns/$name',
          atlas: 'atlas.terrain',
        );
        await _mergeJsonEntry(
          sharedFiles,
          p.join(rpPath, 'blocks.json'),
          id,
          {'sound': 'stone'},
          defaults: {'format_version': '1.19.30'},
        );
        languageEntries['tile.$id.name'] = label;

      case AddonTemplate.basicItem:
        mainFile = p.join(bpPath, 'items', '$name.json');
        newFiles[mainFile] = await _loadJsonTemplate(
          '$_assets/basic_item/BP/items/basic_item.json',
          {'rmstarter:basic_item': id, 'rmstarter_basic_item': alias},
          formatVersion: request.minecraftFormatVersion,
        );
        newFiles[p.join(
          assetPath,
          'items',
          ns,
          '$name.png',
        )] = await _loadAsset(
          '$_assets/basic_item/RP/textures/items/basic_item.png',
        );
        await _mergeAtlas(
          sharedFiles,
          p.join(assetPath, 'item_texture.json'),
          alias: alias,
          texture: 'textures/items/$ns/$name',
          atlas: 'atlas.items',
        );
        languageEntries['item.$id.name'] = label;

      case AddonTemplate.basicMob:
        mainFile = p.join(bpPath, 'entities', '$name.json');
        final replacements = <String, String>{
          'rmstarter:basic_mob': id,
          'rmstarter_basic_mob': alias,
          'geometry.rmstarter.basic_mob': 'geometry.$ns.$name',
          'textures/entity/basic_mob': 'textures/entity/$ns/$name',
        };
        newFiles[mainFile] = await _loadJsonTemplate(
          '$_assets/basic_mob/BP/entities/basic_mob.json',
          replacements,
        );
        newFiles[p.join(
          rpPath,
          'entity',
          '$name.entity.json',
        )] = await _loadJsonTemplate(
          '$_assets/basic_mob/RP/entity/basic_mob.entity.json',
          replacements,
        );
        newFiles[p.join(
          rpPath,
          'models',
          'entity',
          '$name.geo.json',
        )] = await _loadJsonTemplate(
          '$_assets/basic_mob/RP/models/entity/basic_mob.geo.json',
          replacements,
        );
        newFiles[p.join(
          assetPath,
          'entity',
          ns,
          '$name.png',
        )] = await _loadAsset(
          '$_assets/basic_mob/RP/textures/entity/basic_mob.png',
        );
        languageEntries['entity.$id.name'] = label;
        languageEntries['item.spawn_egg.entity.$id.name'] = 'Spawn $label';

      case AddonTemplate.geometryBlock:
        // A custom geometry block: model and texture are independent of the
        // Basic Block's fixed full-cube workflow.
        mainFile = p.join(bpPath, 'blocks', '$name.json');
        final geometryReplacements = <String, String>{
          'rmstarter:basic_geometric_block': id,
          'geometry.basic_geometric_block': 'geometry.$ns.$name',
          '"texture": "basic_geometric_block"': '"texture": "$alias"',
        };
        final blockBytes = await _loadJsonTemplate(
          '$_assets/basic_geometric_block/BP/blocks/basic_geometric_block.block.json',
          geometryReplacements,
          // Preserve the sample's own 1.21.100 format version. Do not
          // silently force it down to a project's older format version.
        );
        newFiles[mainFile] = _withBlockDisplayName(blockBytes, 'tile.$id.name');
        newFiles[p.join(
          rpPath,
          'models',
          'blocks',
          '$name.geo.json',
        )] = await _loadJsonTemplate(
          '$_assets/basic_geometric_block/RP/models/blocks/basic_geometric_block.geo.json',
          geometryReplacements,
        );
        newFiles[p.join(
          assetPath,
          'blocks',
          ns,
          '$name.png',
        )] = await _loadAsset(
          '$_assets/basic_geometric_block/RP/textures/blocks/basic_geometric_block.png',
        );
        await _mergeAtlas(
          sharedFiles,
          p.join(assetPath, 'terrain_texture.json'),
          alias: alias,
          texture: 'textures/blocks/$ns/$name',
          atlas: 'atlas.terrain',
        );
        await _mergeJsonEntry(
          sharedFiles,
          p.join(rpPath, 'blocks.json'),
          id,
          {'sound': 'stone'},
          defaults: {'format_version': '1.21.0'},
        );
        languageEntries['tile.$id.name'] = label;

      case AddonTemplate.attachableItem:
        mainFile = p.join(bpPath, 'items', '$name.json');
        final attachableReplacements = <String, String>{
          'rmstarter:basic_3d_item': id,
          'geometry.basic_3d_item': 'geometry.$ns.$name',
          'animation.basic_3d_item.': 'animation.$ns.$name.',
          'textures/entity/attachable/basic_3d_item':
              'textures/entity/attachable/$ns/$name',
          '"basic_3d_item"': '"$alias"',
        };
        final itemBytes = await _loadJsonTemplate(
          '$_assets/basic_3d_item/BP/items/basic_3d_item.item.json',
          attachableReplacements,
        );
        newFiles[mainFile] = _withItemDisplayName(itemBytes, 'item.$id.name');
        newFiles[p.join(
          rpPath,
          'attachables',
          '$name.attachable.json',
        )] = await _loadJsonTemplate(
          '$_assets/basic_3d_item/RP/attachables/basic_3d_item.attachable.json',
          attachableReplacements,
        );
        newFiles[p.join(
          rpPath,
          'models',
          'entity',
          'attachable',
          '$name.geo.json',
        )] = await _loadJsonTemplate(
          '$_assets/basic_3d_item/RP/models/entity/attachable/basic_3d_item.geo.json',
          attachableReplacements,
        );
        newFiles[p.join(
          rpPath,
          'animations',
          'attachables',
          '$name.animation.json',
        )] = await _loadJsonTemplate(
          '$_assets/basic_3d_item/RP/animations/attachables/basic_3d_item.animation.json',
          attachableReplacements,
        );
        newFiles[p.join(
          assetPath,
          'entity',
          'attachable',
          ns,
          '$name.png',
        )] = await _loadAsset(
          '$_assets/basic_3d_item/RP/textures/entity/attachable/basic_3d_item.png',
        );
        newFiles[p.join(
          assetPath,
          'items',
          ns,
          '$name.png',
        )] = await _loadAsset(
          '$_assets/basic_3d_item/RP/textures/items/basic_3d_item.png',
        );
        await _mergeAtlas(
          sharedFiles,
          p.join(assetPath, 'item_texture.json'),
          alias: alias,
          texture: 'textures/items/$ns/$name',
          atlas: 'atlas.items',
        );
        languageEntries['item.$id.name'] = label;

      case AddonTemplate.skeletonMob:
        // Adapt only the custom skeleton-specific resources. Humanoid
        // animation references in the sample are vanilla dependencies.
        // Avoid copying skeleton.animations.v1.0.json as-is: it defines
        // global animation.humanoid.* identifiers that can collide.
        mainFile = p.join(bpPath, 'entities', '$name.json');
        final skeletonReplacements = <String, String>{
          'loot_tables/entities/skeleton_gear.json':
              'loot_tables/entities/$ns/${name}_gear.json',
          'loot_tables/entities/skeleton.json':
              'loot_tables/entities/$ns/$name.json',
          'rmstarter:skeleton': id,
          'geometry.skeleton.v1.8': 'geometry.$ns.$name',
          'textures/entity/skeleton/skeleton': 'textures/entity/$ns/$name',
          'controller.render.skeleton': 'controller.render.$ns.$name',
          'controller.animation.skeleton.attack':
              'controller.animation.$ns.$name.attack',
          'animation.skeleton.attack': 'animation.$ns.$name.attack',
          '"skeleton_egg"': '"${alias}_egg"',
        };
        newFiles[mainFile] = await _loadJsonTemplate(
          '$_assets/basic_skeleton/BP/entities/skeleton.json',
          skeletonReplacements,
        );
        newFiles[p.join(
          bpPath,
          'loot_tables',
          'entities',
          ns,
          '$name.json',
        )] = await _loadJsonTemplate(
          '$_assets/basic_skeleton/BP/loot_tables/entities/skeleton.json',
          skeletonReplacements,
        );
        newFiles[p.join(
          bpPath,
          'loot_tables',
          'entities',
          ns,
          '${name}_gear.json',
        )] = await _loadJsonTemplate(
          '$_assets/basic_skeleton/BP/loot_tables/entities/skeleton_gear.json',
          skeletonReplacements,
        );
        newFiles[p.join(
          rpPath,
          'entity',
          '$name.entity.json',
        )] = await _loadJsonTemplate(
          '$_assets/basic_skeleton/RP/entity/skeleton.entity.json',
          skeletonReplacements,
        );
        newFiles[p.join(
          rpPath,
          'models',
          'entity',
          '$name.geo.json',
        )] = await _loadJsonTemplate(
          '$_assets/basic_skeleton/RP/models/entity/skeleton.geo.json',
          skeletonReplacements,
        );
        newFiles[p.join(
          rpPath,
          'animations',
          '$name.animation.json',
        )] = await _loadJsonTemplate(
          '$_assets/basic_skeleton/RP/animations/skeleton.animation.json',
          skeletonReplacements,
        );
        newFiles[p.join(
          rpPath,
          'animation_controllers',
          '$name.animation_controllers.json',
        )] = await _loadJsonTemplate(
          '$_assets/basic_skeleton/RP/animation_controllers/skeleton.animation_controllers.json',
          skeletonReplacements,
        );
        newFiles[p.join(
          rpPath,
          'render_controllers',
          '$name.render_controllers.json',
        )] = await _loadJsonTemplate(
          '$_assets/basic_skeleton/RP/render_controllers/skeleton.render_controllers.json',
          skeletonReplacements,
        );
        newFiles[p.join(
          assetPath,
          'entity',
          ns,
          '$name.png',
        )] = await _loadAsset(
          '$_assets/basic_skeleton/RP/textures/entity/skeleton/skeleton.png',
        );
        newFiles[p.join(
          assetPath,
          'items',
          ns,
          'egg_$name.png',
        )] = await _loadAsset(
          '$_assets/basic_skeleton/RP/textures/items/egg_skeleton.png',
        );
        await _mergeAtlas(
          sharedFiles,
          p.join(assetPath, 'item_texture.json'),
          alias: '${alias}_egg',
          texture: 'textures/items/$ns/egg_$name',
          atlas: 'atlas.items',
        );
        languageEntries['entity.$id.name'] = label;
        languageEntries['item.spawn_egg.entity.$id.name'] = 'Spawn $label';

      case AddonTemplate.vehicle:
        mainFile = p.join(bpPath, 'entities', '$name.json');
        final vehicleReplacements = <String, String>{
          'rmstarter:basic_vehicle': id,
          'geometry.basic_vehicle': 'geometry.$ns.$name',
          'animation.basic_vehicle.drive': 'animation.$ns.$name.drive',
          'textures/entity/basic_vehicle': 'textures/entity/$ns/$name',
        };
        newFiles[mainFile] = await _loadJsonTemplate(
          '$_assets/basic_vehicle/BP/entities/basic_vehicle.behavior.json',
          vehicleReplacements,
        );
        newFiles[p.join(
          rpPath,
          'entity',
          '$name.entity.json',
        )] = await _loadJsonTemplate(
          '$_assets/basic_vehicle/RP/entity/basic_vehicle.entity.json',
          vehicleReplacements,
        );
        newFiles[p.join(
          rpPath,
          'models',
          'entity',
          '$name.geo.json',
        )] = await _loadJsonTemplate(
          '$_assets/basic_vehicle/RP/models/entity/basic_vehicle.geo.json',
          vehicleReplacements,
        );
        newFiles[p.join(
          rpPath,
          'animations',
          '$name.animation.json',
        )] = await _loadJsonTemplate(
          '$_assets/basic_vehicle/RP/animations/basic_vehicle.animation.json',
          vehicleReplacements,
        );
        newFiles[p.join(
          assetPath,
          'entity',
          ns,
          '$name.png',
        )] = await _loadAsset(
          '$_assets/basic_vehicle/RP/textures/entity/basic_vehicle.png',
        );
        languageEntries['entity.$id.name'] = label;
        languageEntries['item.spawn_egg.entity.$id.name'] = 'Spawn $label';

      case AddonTemplate.interactiveBlock:
        mainFile = p.join(bpPath, 'blocks', '$name.json');
        final componentId = '$ns:${name}_component';
        final eventNames = request.enabledCustomComponentEvents;
        if (eventNames.isEmpty) {
          throw const FormatException(
            'At least one custom component event must be enabled.',
          );
        }

        final unknownEvents = eventNames.difference(
          _customComponentHandlers.keys.toSet(),
        );
        if (unknownEvents.isNotEmpty) {
          throw FormatException(
            'Unknown custom component events: ${unknownEvents.join(', ')}',
          );
        }

        final ccReplacements = <String, String>{
          'rmstarter:basic_geometric_block_cc': id,
          'geometry.basic_geometric_block': 'geometry.$ns.$name',
          '"texture": "basic_geometric_block"': '"texture": "$alias"',
        };
        final ccBytes = await _loadJsonTemplate(
          '$_assets/basic_geometric_block_custom_components/BP/blocks/basic_geometric_block.block.json',
          ccReplacements,
        );
        final ccData = jsonDecode(utf8.decode(ccBytes)) as Map<String, dynamic>;
        final ccBlock = ccData['minecraft:block'] as Map<String, dynamic>;
        final ccComponents = Map<String, dynamic>.from(
          ccBlock['components'] as Map,
        );
        ccComponents['minecraft:custom_components'] = [componentId];
        if (eventNames.contains('onTick')) {
          ccComponents['minecraft:tick'] = {
            'interval_range': [20, 20],
            'looping': true,
          };
        } else {
          ccComponents.remove('minecraft:tick');
        }
        ccBlock['components'] = ccComponents;
        newFiles[mainFile] = _withBlockDisplayName(
          _asJsonBytes(ccData),
          'tile.$id.name',
        );
        newFiles[p.join(
          rpPath,
          'models',
          'blocks',
          '$name.geo.json',
        )] = await _loadJsonTemplate(
          '$_assets/basic_geometric_block_custom_components/RP/models/blocks/basic_geometric_block.geo.json',
          ccReplacements,
        );
        newFiles[p.join(
          assetPath,
          'blocks',
          ns,
          '$name.png',
        )] = await _loadAsset(
          '$_assets/basic_geometric_block_custom_components/RP/textures/blocks/basic_geometric_block.png',
        );
        await _mergeAtlas(
          sharedFiles,
          p.join(assetPath, 'terrain_texture.json'),
          alias: alias,
          texture: 'textures/blocks/$ns/$name',
          atlas: 'atlas.terrain',
        );
        await _mergeJsonEntry(
          sharedFiles,
          p.join(rpPath, 'blocks.json'),
          id,
          {'sound': 'stone'},
          defaults: {'format_version': '1.21.0'},
        );
        languageEntries['tile.$id.name'] = label;

        // One registered component per generated block.
        final scriptTemplate = await rootBundle.loadString(
          '$_assets/basic_geometric_block_custom_components/generator/component.template.js',
        );
        final activeHandlers = _customComponentHandlers.entries
            .where((entry) => eventNames.contains(entry.key))
            .map((entry) => entry.value)
            .join(',\n\n');
        final componentJs = scriptTemplate
            .replaceAll('__COMPONENT_ID__', componentId)
            .replaceAll(' // __EVENT_HANDLERS__', activeHandlers);
        if (componentJs.contains('__COMPONENT_ID__') ||
            componentJs.contains(' // __EVENT_HANDLERS__')) {
          throw const FormatException(
            'Custom Component JS template placeholders were not replaced.',
          );
        }
        final componentRelativePath = 'scripts/custom_components/$alias.js';
        newFiles[p.join(bpPath, 'scripts', 'custom_components', '$alias.js')] =
            Uint8List.fromList(utf8.encode(componentJs));
        await _planScriptIntegration(
          bpPath: bpPath,
          componentRelativePath: componentRelativePath,
          sharedFiles: sharedFiles,
        );

      case AddonTemplate.crafttingTableBlock:
        mainFile = p.join(bpPath, 'blocks', '$name.json');
        final craftingReplacements = <String, String>{
          'rmstarter:basic_geometric_block_crafting_table': id,
          'geometry.basic_geometric_block': 'geometry.$ns.$name',
          '"texture": "basic_geometric_block"': '"texture": "$alias"',
        };
        final craftingBytes = await _loadJsonTemplate(
          '$_assets/basic_geometric_block_crafting_table/BP/blocks/basic_geometric_block.block.json',
          craftingReplacements,
        );
        final craftingData =
            jsonDecode(utf8.decode(craftingBytes)) as Map<String, dynamic>;
        final craftingBlock =
            craftingData['minecraft:block'] as Map<String, dynamic>;
        final craftingComponents = Map<String, dynamic>.from(
          craftingBlock['components'] as Map,
        );
        final craftingKey = 'tile.$id.crafting.name';
        craftingComponents['minecraft:crafting_table'] = {
          'crafting_tags': ['${alias}_crafting'],
          'table_name': craftingKey,
        };
        craftingBlock['components'] = craftingComponents;
        newFiles[mainFile] = _withBlockDisplayName(
          _asJsonBytes(craftingData),
          'tile.$id.name',
        );
        newFiles[p.join(
          rpPath,
          'models',
          'blocks',
          '$name.geo.json',
        )] = await _loadJsonTemplate(
          '$_assets/basic_geometric_block_crafting_table/RP/models/blocks/basic_geometric_block.geo.json',
          craftingReplacements,
        );
        newFiles[p.join(
          assetPath,
          'blocks',
          ns,
          '$name.png',
        )] = await _loadAsset(
          '$_assets/basic_geometric_block_crafting_table/RP/textures/blocks/basic_geometric_block.png',
        );
        await _mergeAtlas(
          sharedFiles,
          p.join(assetPath, 'terrain_texture.json'),
          alias: alias,
          texture: 'textures/blocks/$ns/$name',
          atlas: 'atlas.terrain',
        );
        await _mergeJsonEntry(
          sharedFiles,
          p.join(rpPath, 'blocks.json'),
          id,
          {'sound': 'stone'},
          defaults: {'format_version': '1.21.0'},
        );
        languageEntries['tile.$id.name'] = label;
        languageEntries[craftingKey] = '$label Crafting';
    }

    await _mergeLang(
      sharedFiles,
      p.join(rpPath, 'texts', 'en_US.lang'),
      languageEntries,
    );
    await _mergeLanguagesJson(
      sharedFiles,
      p.join(rpPath, 'texts', 'languages.json'),
    );

    for (final filename in newFiles.keys) {
      if (await File(filename).exists() || await Directory(filename).exists()) {
        throw FileSystemException(
          'Content already exists; choose another identifier.',
          filename,
        );
      }
    }

    final planned = <String, Uint8List>{...newFiles, ...sharedFiles};
    final previous = <String, Uint8List?>{};
    for (final path in planned.keys) {
      previous[path] = await File(path).exists()
          ? await File(path).readAsBytes()
          : null;
    }
    final written = <String>[];
    try {
      for (final entry in planned.entries) {
        final file = File(entry.key);
        await file.parent.create(recursive: true);
        written.add(file.path);
        await file.writeAsBytes(entry.value, flush: true);
      }
    } catch (_) {
      for (final filename in written.reversed) {
        try {
          final old = previous[filename];
          if (old == null) {
            if (await File(filename).exists()) await File(filename).delete();
          } else {
            await File(filename).writeAsBytes(old, flush: true);
          }
        } catch (_) {}
      }
      rethrow;
    }

    return GeneratedTemplate(
      paths: [mainFile, ...planned.keys.where((path) => path != mainFile)],
      isScaffold: request.template.requiresFollowUp,
      notes: 'Created BP/RP files and merged en_US.lang without replacing unrelated entries. Advanced entity presets may require in-game testing.',
    );
  }

  static Future<void> _planScriptIntegration({
    required String bpPath,
    required String componentRelativePath,
    required Map<String, Uint8List> sharedFiles,
  }) async {
    final manifestPath = p.join(bpPath, 'manifest.json');
    final manifest = await _readJsonObject(manifestPath);
    final rawModules = manifest['modules'];
    if (rawModules is! List) {
      throw FormatException(
        'BP manifest modules must be a list: $manifestPath',
      );
    }
    final modules = rawModules.map((module) {
      if (module is! Map) {
        throw const FormatException('Invalid manifest module');
      }
      return Map<String, dynamic>.from(module);
    }).toList();
    final scriptModules = modules.where((m) => m['type'] == 'script').toList();
    if (scriptModules.length > 1) {
      throw StateError(
        'Multiple script modules found. Choose the desired entry point manually.',
      );
    }

    String entry;
    if (scriptModules.isEmpty) {
      entry = 'scripts/main.js';
      modules.add({
        'type': 'script',
        'language': 'javascript',
        'entry': entry,
        'uuid': const Uuid().v4(),
        'version': [1, 0, 0],
      });
    } else {
      final script = scriptModules.single;
      if (script['language'] != 'javascript' || script['entry'] is! String) {
        throw StateError(
          'The existing script entry must be a JavaScript file.',
        );
      }
      entry = script['entry'] as String;
    }
    final rawDependencies = manifest['dependencies'];
    if (rawDependencies != null && rawDependencies is! List) {
      throw FormatException('BP dependencies must be a list: $manifestPath');
    }
    final dependencies = (rawDependencies as List? ?? []).map((value) {
      if (value is! Map) {
        throw const FormatException('Invalid manifest dependency');
      }
      return Map<String, dynamic>.from(value);
    }).toList();
    final serverDependencies = dependencies
        .where((d) => d['module_name'] == '@minecraft/server')
        .toList();
    if (serverDependencies.length > 1) {
      throw const FormatException(
        'Duplicate @minecraft/server dependencies in BP manifest.',
      );
    }
    if (serverDependencies.isEmpty) {
      dependencies.add({
        'module_name': '@minecraft/server',
        'version': '1.19.0',
      });
    } else if (serverDependencies.single['version'] != '1.19.0') {
      throw StateError(
        'This 1.21.80 legacy template requires @minecraft/server 1.19.0. '
        'The project has ${serverDependencies.single['version']}; '
        'change the compatibility profile deliberately instead of overwriting it.',
      );
    }
    // A script entry is a path inside BP, not an absolute/user-specified file.
    entry = entry.replaceAll('\\', '/');
    if (p.posix.isAbsolute(entry) ||
        !entry.endsWith('.js') ||
        entry.contains(':') ||
        entry.split('/').contains('..')) {
      throw StateError('Invalid script entry in existing manifest: $entry');
    }
    final entryFile = p.normalize(
      p.join(bpPath, p.joinAll(p.posix.split(entry))),
    );
    if (!p.isWithin(bpPath, entryFile)) {
      throw StateError('Script entry must stay inside BP: $entry');
    }
    final relativeImport = p.posix.relative(
      componentRelativePath,
      from: p.posix.dirname(entry),
    );
    final importPath = relativeImport.startsWith('.')
        ? relativeImport
        : './$relativeImport';
    final statement = 'import "$importPath";';
    final entryObject = File(entryFile);
    final previousText = await entryObject.exists()
        ? await entryObject.readAsString()
        : '';
    final updatedText = previousText.contains(statement)
        ? previousText
        : '$previousText${previousText.endsWith('\n') || previousText.isEmpty ? '' : '\n'}$statement\n';
    manifest['modules'] = modules;
    manifest['dependencies'] = dependencies;
    sharedFiles[entryFile] = Uint8List.fromList(utf8.encode(updatedText));
    sharedFiles[manifestPath] = _asJsonBytes(manifest);
  }

  /// Insert/override item display key without depending on source JSON
  /// whitespace or existing component order.
  static Uint8List _withItemDisplayName(Uint8List bytes, String key) {
    final data = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
    final item = data['minecraft:item'] as Map<String, dynamic>;
    final components = Map<String, dynamic>.from(item['components'] as Map);
    components['minecraft:display_name'] = {'value': key};
    item['components'] = components;
    return _asJsonBytes(data);
  }

  /// Same localization patch for custom blocks.
  static Uint8List _withBlockDisplayName(Uint8List bytes, String key) {
    final data = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
    final block = data['minecraft:block'] as Map<String, dynamic>;
    final components = Map<String, dynamic>.from(block['components'] as Map);
    components['minecraft:display_name'] = key;
    block['components'] = components;
    return _asJsonBytes(data);
  }

  static Future<Uint8List> _loadAsset(String assetPath) async {
    final data = await rootBundle.load(assetPath);
    return Uint8List.fromList(
      data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
    );
  }

  static Future<Uint8List> _loadJsonTemplate(
    String path,
    Map<String, String> replacements, {
    String? formatVersion,
  }) async {
    final source = await rootBundle.loadString(path);
    var contents = source;
    if (replacements.isNotEmpty) {
      final keys = replacements.keys.toList()
        ..sort((a, b) => b.length.compareTo(a.length));
      final pattern = RegExp(keys.map(RegExp.escape).join('|'));
      contents = source.replaceAllMapped(
        pattern,
        (match) => replacements[match.group(0)!]!,
      );
    }
    final data = jsonDecode(contents);
    if (data is! Map<String, dynamic>) {
      throw FormatException('Bad template JSON: $path');
    }
    if (formatVersion != null) data['format_version'] = formatVersion;
    return _asJsonBytes(data);
  }

  static Uint8List _asJsonBytes(Object data) => Uint8List.fromList(
    utf8.encode('${const JsonEncoder.withIndent('  ').convert(data)}\n'),
  );

  static Future<Map<String, dynamic>> _readJsonObject(
    String filename, {
    Map<String, dynamic>? defaults,
  }) async {
    final file = File(filename);
    if (!await file.exists()) return {...?defaults};
    final decoded = jsonDecode(await file.readAsString());
    if (decoded is! Map<String, dynamic>) {
      throw FormatException('Expected JSON object: $filename');
    }
    return decoded;
  }

  static Future<void> _mergeJsonEntry(
    Map<String, Uint8List> writes,
    String filename,
    String key,
    Object value, {
    Map<String, dynamic>? defaults,
  }) async {
    final doc = await _readJsonObject(filename, defaults: defaults);
    if (doc.containsKey(key)) {
      throw FileSystemException(
        'Entry already exists in shared JSON.',
        filename,
      );
    }
    doc[key] = value;
    writes[filename] = _asJsonBytes(doc);
  }

  static Future<void> _mergeAtlas(
    Map<String, Uint8List> writes,
    String filename, {
    required String alias,
    required String texture,
    required String atlas,
  }) async {
    final doc = await _readJsonObject(
      filename,
      defaults: {
        'resource_pack_name': 'generated',
        'texture_name': atlas,
        'texture_data': <String, dynamic>{},
      },
    );
    if (doc['texture_name'] != atlas) {
      throw FormatException('Unexpected atlas type in $filename');
    }
    final sourceData = doc['texture_data'];
    if (sourceData is! Map) {
      throw FormatException('Invalid texture_data in $filename');
    }
    final entries = Map<String, dynamic>.from(sourceData);
    if (entries.containsKey(alias)) {
      throw FileSystemException('Texture alias already exists.', filename);
    }
    entries[alias] = {'textures': texture};
    doc['texture_data'] = entries;
    writes[filename] = _asJsonBytes(doc);
  }

  static Future<void> _mergeLang(
    Map<String, Uint8List> writes,
    String filename,
    Map<String, String> entries,
  ) async {
    final file = File(filename);
    final oldText = await file.exists() ? await file.readAsString() : '';
    final lineBreak = oldText.contains('\r\n') ? '\r\n' : '\n';
    final lines = oldText.isEmpty
        ? <String>[]
        : oldText.replaceAll('\r\n', '\n').split('\n');
    if (lines.isNotEmpty && lines.last.isEmpty) lines.removeLast();

    for (final entry in entries.entries) {
      final index = lines.indexWhere(
        (line) => line.startsWith('${entry.key}='),
      );
      final sanitized = entry.value.replaceAll(RegExp(r'[\r\n]'), ' ').trim();
      final line = '${entry.key}=$sanitized';
      if (index >= 0) {
        lines[index] = line;
        // Remove only duplicate occurrences of THIS key; preserve all others.
        for (var i = lines.length - 1; i > index; i--) {
          if (lines[i].startsWith('${entry.key}=')) lines.removeAt(i);
        }
      } else {
        lines.add(line);
      }
    }
    writes[filename] = Uint8List.fromList(
      utf8.encode('${lines.join(lineBreak)}$lineBreak'),
    );
  }

  static Future<void> _mergeLanguagesJson(
    Map<String, Uint8List> writes,
    String filename,
  ) async {
    final file = File(filename);
    final value = await file.exists()
        ? jsonDecode(await file.readAsString())
        : <dynamic>[];
    if (value is! List) {
      throw FormatException('Expected languages JSON list: $filename');
    }
    final languages = List<String>.from(value);
    if (!languages.contains('en_US')) languages.add('en_US');
    writes[filename] = _asJsonBytes(languages);
  }
}
