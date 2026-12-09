
```
addons_maker_desktop
├─ .metadata
├─ AI_POLICY.md
├─ analysis_options.yaml
├─ android
│  ├─ app
│  │  ├─ build.gradle.kts
│  │  └─ src
│  │     ├─ debug
│  │     │  └─ AndroidManifest.xml
│  │     ├─ main
│  │     │  ├─ AndroidManifest.xml
│  │     │  ├─ java
│  │     │  │  └─ io
│  │     │  │     └─ flutter
│  │     │  │        └─ plugins
│  │     │  │           └─ GeneratedPluginRegistrant.java
│  │     │  ├─ kotlin
│  │     │  │  └─ com
│  │     │  │     └─ example
│  │     │  │        └─ addons_maker_desktop
│  │     │  │           └─ MainActivity.kt
│  │     │  └─ res
│  │     │     ├─ drawable
│  │     │     │  └─ launch_background.xml
│  │     │     ├─ drawable-v21
│  │     │     │  └─ launch_background.xml
│  │     │     ├─ mipmap-hdpi
│  │     │     │  ├─ ic_launcher.png
│  │     │     │  └─ launcher_icon.png
│  │     │     ├─ mipmap-mdpi
│  │     │     │  ├─ ic_launcher.png
│  │     │     │  └─ launcher_icon.png
│  │     │     ├─ mipmap-xhdpi
│  │     │     │  ├─ ic_launcher.png
│  │     │     │  └─ launcher_icon.png
│  │     │     ├─ mipmap-xxhdpi
│  │     │     │  ├─ ic_launcher.png
│  │     │     │  └─ launcher_icon.png
│  │     │     ├─ mipmap-xxxhdpi
│  │     │     │  ├─ ic_launcher.png
│  │     │     │  └─ launcher_icon.png
│  │     │     ├─ values
│  │     │     │  └─ styles.xml
│  │     │     └─ values-night
│  │     │        └─ styles.xml
│  │     └─ profile
│  │        └─ AndroidManifest.xml
│  ├─ build.gradle.kts
│  ├─ gradle
│  │  └─ wrapper
│  │     ├─ gradle-wrapper.jar
│  │     └─ gradle-wrapper.properties
│  ├─ gradle.properties
│  ├─ gradlew
│  ├─ gradlew.bat
│  ├─ local.properties
│  └─ settings.gradle.kts
├─ assets
│  ├─ bedrock_schemas
│  │  └─ 1_21_80
│  │     ├─ behavior
│  │     │  ├─ animations
│  │     │  │  └─ animations.json
│  │     │  ├─ animation_controllers
│  │     │  │  └─ animation_controller.json
│  │     │  ├─ biomes
│  │     │  │  └─ biomes.json
│  │     │  ├─ blocks
│  │     │  │  └─ blocks.json
│  │     │  ├─ cameras
│  │     │  │  └─ presets
│  │     │  │     └─ cameras.json
│  │     │  ├─ dialogue
│  │     │  │  └─ dialogue.json
│  │     │  ├─ entities
│  │     │  │  └─ entities.json
│  │     │  ├─ features
│  │     │  │  └─ features.json
│  │     │  ├─ feature_rules
│  │     │  │  └─ feature_rules.json
│  │     │  ├─ functions
│  │     │  │  └─ tick.json
│  │     │  ├─ items
│  │     │  │  └─ items.json
│  │     │  ├─ item_catalog
│  │     │  │  └─ crafting_item_catalog.json
│  │     │  ├─ lighting
│  │     │  │  ├─ atmospherics.json
│  │     │  │  └─ global.json
│  │     │  ├─ loot_tables
│  │     │  │  └─ loot_tables.json
│  │     │  ├─ NOTE.md
│  │     │  ├─ recipes
│  │     │  │  └─ recipes.json
│  │     │  ├─ spawn_rules
│  │     │  │  └─ spawn_rules.json
│  │     │  ├─ trading
│  │     │  │  └─ trading.json
│  │     │  └─ worldgen
│  │     │     ├─ jigsaw_structures
│  │     │     │  └─ jigsaw.json
│  │     │     ├─ processors
│  │     │     │  └─ processor_list.json
│  │     │     ├─ structure_sets
│  │     │     │  └─ structure_set.json
│  │     │     └─ template_pools
│  │     │        └─ template_pool.json
│  │     └─ resource
│  │        ├─ animations
│  │        │  └─ actor_animation.json
│  │        ├─ animation_controllers
│  │        │  └─ animation_controller.json
│  │        ├─ attachables
│  │        │  └─ attachables.json
│  │        ├─ biomes
│  │        │  └─ biomes.json
│  │        ├─ biomes_client.json
│  │        ├─ blocks.json
│  │        ├─ block_culling
│  │        │  └─ block_culling.json
│  │        ├─ entity
│  │        │  └─ entity.json
│  │        ├─ fog
│  │        │  └─ fog.json
│  │        ├─ items
│  │        │  └─ items.json
│  │        ├─ materials
│  │        │  └─ materials.json
│  │        ├─ models
│  │        │  └─ entity
│  │        │     └─ model_entity.json
│  │        ├─ NOTE.md
│  │        ├─ particles
│  │        │  └─ particles.json
│  │        ├─ render_controllers
│  │        │  └─ render_controllers.json
│  │        ├─ sounds
│  │        │  ├─ music_definitions.json
│  │        │  └─ sound_definitions.json
│  │        ├─ sounds.json
│  │        ├─ textures
│  │        │  ├─ flipbook_textures.json
│  │        │  ├─ item_texture.json
│  │        │  ├─ terrain_texture.json
│  │        │  ├─ textures_list.json
│  │        │  ├─ texture_set.json
│  │        │  └─ ui_texture_definition.json
│  │        └─ ui
│  │           ├─ ui.json
│  │           ├─ _global_variables.json
│  │           └─ _ui_defs.json
│  ├─ bedrock_templates
│  │  ├─ basic_3d_item
│  │  │  ├─ BP
│  │  │  │  ├─ items
│  │  │  │  │  └─ basic_3d_item.item.json
│  │  │  │  ├─ manifest.json
│  │  │  │  └─ pack_icon.png
│  │  │  ├─ RP
│  │  │  │  ├─ animations
│  │  │  │  │  └─ attachables
│  │  │  │  │     └─ basic_3d_item.animation.json
│  │  │  │  ├─ attachables
│  │  │  │  │  └─ basic_3d_item.attachable.json
│  │  │  │  ├─ manifest.json
│  │  │  │  ├─ models
│  │  │  │  │  └─ entity
│  │  │  │  │     └─ attachable
│  │  │  │  │        └─ basic_3d_item.geo.json
│  │  │  │  ├─ pack_icon.png
│  │  │  │  ├─ texts
│  │  │  │  │  ├─ en_US.lang
│  │  │  │  │  └─ languages.json
│  │  │  │  └─ textures
│  │  │  │     ├─ entity
│  │  │  │     │  └─ attachable
│  │  │  │     │     └─ basic_3d_item.png
│  │  │  │     ├─ items
│  │  │  │     │  └─ basic_3d_item.png
│  │  │  │     └─ item_texture.json
│  │  │  └─ TEMPLATE_METADATA.json
│  │  ├─ basic_block
│  │  │  ├─ BP
│  │  │  │  ├─ blocks
│  │  │  │  │  └─ basic_block.json
│  │  │  │  ├─ manifest.json
│  │  │  │  └─ pack_icon.png
│  │  │  ├─ RP
│  │  │  │  ├─ blocks.json
│  │  │  │  ├─ manifest.json
│  │  │  │  ├─ models
│  │  │  │  │  └─ block
│  │  │  │  ├─ pack_icon.png
│  │  │  │  ├─ texts
│  │  │  │  │  ├─ en_US.lang
│  │  │  │  │  └─ languages.json
│  │  │  │  └─ textures
│  │  │  │     ├─ blocks
│  │  │  │     │  └─ basic_block.png
│  │  │  │     └─ terrain_texture.json
│  │  │  └─ TEMPLATE_METADATA.json
│  │  ├─ basic_geometric_block
│  │  │  ├─ BP
│  │  │  │  ├─ blocks
│  │  │  │  │  └─ basic_geometric_block.block.json
│  │  │  │  ├─ manifest.json
│  │  │  │  └─ pack_icon.png
│  │  │  ├─ RP
│  │  │  │  ├─ blocks.json
│  │  │  │  ├─ manifest.json
│  │  │  │  ├─ models
│  │  │  │  │  └─ blocks
│  │  │  │  │     └─ basic_geometric_block.geo.json
│  │  │  │  ├─ pack_icon.png
│  │  │  │  ├─ texts
│  │  │  │  │  ├─ en_US.lang
│  │  │  │  │  └─ languages.json
│  │  │  │  └─ textures
│  │  │  │     ├─ blocks
│  │  │  │     │  └─ basic_geometric_block.png
│  │  │  │     └─ terrain_texture.json
│  │  │  └─ TEMPLATE_METADATA.json
│  │  ├─ basic_geometric_block_crafting_table
│  │  │  ├─ BP
│  │  │  │  ├─ blocks
│  │  │  │  │  └─ basic_geometric_block.block.json
│  │  │  │  ├─ manifest.json
│  │  │  │  └─ pack_icon.png
│  │  │  ├─ RP
│  │  │  │  ├─ blocks.json
│  │  │  │  ├─ manifest.json
│  │  │  │  ├─ models
│  │  │  │  │  └─ blocks
│  │  │  │  │     └─ basic_geometric_block.geo.json
│  │  │  │  ├─ pack_icon.png
│  │  │  │  ├─ texts
│  │  │  │  │  ├─ en_US.lang
│  │  │  │  │  └─ languages.json
│  │  │  │  └─ textures
│  │  │  │     ├─ blocks
│  │  │  │     │  └─ basic_geometric_block.png
│  │  │  │     └─ terrain_texture.json
│  │  │  └─ TEMPLATE_METADATA.json
│  │  ├─ basic_geometric_block_custom_components
│  │  │  ├─ BP
│  │  │  │  ├─ blocks
│  │  │  │  │  └─ basic_geometric_block.block.json
│  │  │  │  ├─ bun.lock
│  │  │  │  ├─ jsconfig.json
│  │  │  │  ├─ manifest.json
│  │  │  │  ├─ package.json
│  │  │  │  ├─ pack_icon.png
│  │  │  │  └─ scripts
│  │  │  │     ├─ components
│  │  │  │     │  └─ block.js
│  │  │  │     ├─ generator
│  │  │  │     │  └─ component.template.js
│  │  │  │     └─ main.js
│  │  │  ├─ generator
│  │  │  │  └─ component.template.js
│  │  │  ├─ RP
│  │  │  │  ├─ blocks.json
│  │  │  │  ├─ manifest.json
│  │  │  │  ├─ models
│  │  │  │  │  └─ blocks
│  │  │  │  │     └─ basic_geometric_block.geo.json
│  │  │  │  ├─ pack_icon.png
│  │  │  │  ├─ texts
│  │  │  │  │  ├─ en_US.lang
│  │  │  │  │  └─ languages.json
│  │  │  │  └─ textures
│  │  │  │     ├─ blocks
│  │  │  │     │  └─ basic_geometric_block.png
│  │  │  │     └─ terrain_texture.json
│  │  │  └─ TEMPLATE_METADATA.json
│  │  ├─ basic_geometric_block_stairs
│  │  │  ├─ BP
│  │  │  │  ├─ blocks
│  │  │  │  │  └─ basic_geometric_block.block.json
│  │  │  │  ├─ manifest.json
│  │  │  │  └─ pack_icon.png
│  │  │  ├─ RP
│  │  │  │  ├─ blocks.json
│  │  │  │  ├─ manifest.json
│  │  │  │  ├─ models
│  │  │  │  │  └─ blocks
│  │  │  │  │     └─ basic_geometric_block.geo.json
│  │  │  │  ├─ pack_icon.png
│  │  │  │  ├─ texts
│  │  │  │  │  ├─ en_US.lang
│  │  │  │  │  └─ languages.json
│  │  │  │  └─ textures
│  │  │  │     ├─ blocks
│  │  │  │     │  └─ basic_geometric_block.png
│  │  │  │     └─ terrain_texture.json
│  │  │  └─ TEMPLATE_METADATA.json
│  │  ├─ basic_item
│  │  │  ├─ BP
│  │  │  │  ├─ items
│  │  │  │  │  └─ basic_item.json
│  │  │  │  ├─ manifest.json
│  │  │  │  └─ pack_icon.png
│  │  │  ├─ RP
│  │  │  │  ├─ manifest.json
│  │  │  │  ├─ pack_icon.png
│  │  │  │  ├─ texts
│  │  │  │  │  ├─ en_US.lang
│  │  │  │  │  └─ languages.json
│  │  │  │  └─ textures
│  │  │  │     ├─ items
│  │  │  │     │  └─ basic_item.png
│  │  │  │     └─ item_texture.json
│  │  │  └─ TEMPLATE_METADATA.json
│  │  ├─ basic_mob
│  │  │  ├─ BP
│  │  │  │  ├─ entities
│  │  │  │  │  └─ basic_mob.json
│  │  │  │  ├─ manifest.json
│  │  │  │  └─ pack_icon.png
│  │  │  ├─ RP
│  │  │  │  ├─ entity
│  │  │  │  │  └─ basic_mob.entity.json
│  │  │  │  ├─ manifest.json
│  │  │  │  ├─ models
│  │  │  │  │  └─ entity
│  │  │  │  │     └─ basic_mob.geo.json
│  │  │  │  ├─ pack_icon.png
│  │  │  │  ├─ texts
│  │  │  │  │  ├─ en_US.lang
│  │  │  │  │  └─ languages.json
│  │  │  │  └─ textures
│  │  │  │     └─ entity
│  │  │  │        └─ basic_mob.png
│  │  │  └─ TEMPLATE_METADATA.json
│  │  ├─ basic_skeleton
│  │  │  ├─ BP
│  │  │  │  ├─ entities
│  │  │  │  │  └─ skeleton.json
│  │  │  │  ├─ loot_tables
│  │  │  │  │  └─ entities
│  │  │  │  │     ├─ skeleton.json
│  │  │  │  │     └─ skeleton_gear.json
│  │  │  │  └─ manifest.json
│  │  │  ├─ RP
│  │  │  │  ├─ animations
│  │  │  │  │  ├─ skeleton.animation.json
│  │  │  │  │  └─ skeleton.animations.v1.0.json
│  │  │  │  ├─ animation_controllers
│  │  │  │  │  └─ skeleton.animation_controllers.json
│  │  │  │  ├─ entity
│  │  │  │  │  └─ skeleton.entity.json
│  │  │  │  ├─ manifest.json
│  │  │  │  ├─ models
│  │  │  │  │  └─ entity
│  │  │  │  │     └─ skeleton.geo.json
│  │  │  │  ├─ render_controllers
│  │  │  │  │  └─ skeleton.render_controllers.json
│  │  │  │  ├─ texts
│  │  │  │  │  ├─ en_US.lang
│  │  │  │  │  └─ languages.json
│  │  │  │  └─ textures
│  │  │  │     ├─ entity
│  │  │  │     │  └─ skeleton
│  │  │  │     │     ├─ skeleton.png
│  │  │  │     │     ├─ skeleton.texture_set.json
│  │  │  │     │     └─ skeleton_mers.tga
│  │  │  │     ├─ items
│  │  │  │     │  └─ egg_skeleton.png
│  │  │  │     └─ item_texture.json
│  │  │  └─ TEMPLATE_METADATA.json
│  │  └─ basic_vehicle
│  │     ├─ BP
│  │     │  ├─ entities
│  │     │  │  └─ basic_vehicle.behavior.json
│  │     │  ├─ manifest.json
│  │     │  └─ pack_icon.png
│  │     ├─ RP
│  │     │  ├─ animations
│  │     │  │  └─ basic_vehicle.animation.json
│  │     │  ├─ entity
│  │     │  │  └─ basic_vehicle.entity.json
│  │     │  ├─ manifest.json
│  │     │  ├─ models
│  │     │  │  └─ entity
│  │     │  │     └─ basic_vehicle.geo.json
│  │     │  ├─ pack_icon.png
│  │     │  ├─ sounds.json
│  │     │  ├─ texts
│  │     │  │  └─ en_US.lang
│  │     │  └─ textures
│  │     │     └─ entity
│  │     │        └─ basic_vehicle.png
│  │     └─ TEMPLATE_METADATA.json
│  ├─ fonts
│  │  ├─ CascadiaMono-Italic-VariableFont_wght.ttf
│  │  ├─ CascadiaMono-VariableFont_wght.ttf
│  │  ├─ FiraCode-VariableFont_wght.ttf
│  │  ├─ JetBrainsMono-Bold.ttf
│  │  ├─ JetBrainsMono-BoldItalic.ttf
│  │  ├─ JetBrainsMono-ExtraBold.ttf
│  │  ├─ JetBrainsMono-ExtraBoldItalic.ttf
│  │  ├─ JetBrainsMono-ExtraLight.ttf
│  │  ├─ JetBrainsMono-ExtraLightItalic.ttf
│  │  ├─ JetBrainsMono-Italic.ttf
│  │  ├─ JetBrainsMono-Light.ttf
│  │  ├─ JetBrainsMono-LightItalic.ttf
│  │  ├─ JetBrainsMono-Medium.ttf
│  │  ├─ JetBrainsMono-MediumItalic.ttf
│  │  ├─ JetBrainsMono-Regular.ttf
│  │  ├─ JetBrainsMono-SemiBold.ttf
│  │  ├─ JetBrainsMono-SemiBoldItalic.ttf
│  │  ├─ JetBrainsMono-Thin.ttf
│  │  ├─ JetBrainsMono-ThinItalic.ttf
│  │  ├─ JetBrainsMonoNL-Bold.ttf
│  │  ├─ JetBrainsMonoNL-BoldItalic.ttf
│  │  ├─ JetBrainsMonoNL-ExtraBold.ttf
│  │  ├─ JetBrainsMonoNL-ExtraBoldItalic.ttf
│  │  ├─ JetBrainsMonoNL-ExtraLight.ttf
│  │  ├─ JetBrainsMonoNL-ExtraLightItalic.ttf
│  │  ├─ JetBrainsMonoNL-Italic.ttf
│  │  ├─ JetBrainsMonoNL-Light.ttf
│  │  ├─ JetBrainsMonoNL-LightItalic.ttf
│  │  ├─ JetBrainsMonoNL-Medium.ttf
│  │  ├─ JetBrainsMonoNL-MediumItalic.ttf
│  │  ├─ JetBrainsMonoNL-Regular.ttf
│  │  ├─ JetBrainsMonoNL-SemiBold.ttf
│  │  ├─ JetBrainsMonoNL-SemiBoldItalic.ttf
│  │  ├─ JetBrainsMonoNL-Thin.ttf
│  │  └─ JetBrainsMonoNL-ThinItalic.ttf
│  └─ icon.png
├─ CONTRIBUTING
├─ devtools_options.yaml
├─ forui.yaml
├─ icons_launcher.yaml
├─ ios
│  ├─ Flutter
│  │  ├─ AppFrameworkInfo.plist
│  │  ├─ Debug.xcconfig
│  │  ├─ ephemeral
│  │  │  ├─ .swift_pm.lock
│  │  │  ├─ flutter_lldbinit
│  │  │  ├─ flutter_lldb_helper.py
│  │  │  ├─ flutter_native_integration.env
│  │  │  └─ Packages
│  │  │     ├─ .packages
│  │  │     └─ FlutterGeneratedPluginSwiftPackage
│  │  │        ├─ Package.swift
│  │  │        └─ Sources
│  │  │           └─ FlutterGeneratedPluginSwiftPackage
│  │  │              └─ FlutterGeneratedPluginSwiftPackage.swift
│  │  ├─ flutter_export_environment.sh
│  │  ├─ Generated.xcconfig
│  │  └─ Release.xcconfig
│  ├─ Runner
│  │  ├─ AppDelegate.swift
│  │  ├─ Assets.xcassets
│  │  │  ├─ AppIcon.appiconset
│  │  │  │  ├─ Contents.json
│  │  │  │  ├─ Icon-App-1024x1024@1x.png
│  │  │  │  ├─ Icon-App-20x20@1x.png
│  │  │  │  ├─ Icon-App-20x20@2x.png
│  │  │  │  ├─ Icon-App-20x20@3x.png
│  │  │  │  ├─ Icon-App-29x29@1x.png
│  │  │  │  ├─ Icon-App-29x29@2x.png
│  │  │  │  ├─ Icon-App-29x29@3x.png
│  │  │  │  ├─ Icon-App-40x40@1x.png
│  │  │  │  ├─ Icon-App-40x40@2x.png
│  │  │  │  ├─ Icon-App-40x40@3x.png
│  │  │  │  ├─ Icon-App-50x50@1x.png
│  │  │  │  ├─ Icon-App-50x50@2x.png
│  │  │  │  ├─ Icon-App-57x57@1x.png
│  │  │  │  ├─ Icon-App-57x57@2x.png
│  │  │  │  ├─ Icon-App-60x60@2x.png
│  │  │  │  ├─ Icon-App-60x60@3x.png
│  │  │  │  ├─ Icon-App-72x72@1x.png
│  │  │  │  ├─ Icon-App-72x72@2x.png
│  │  │  │  ├─ Icon-App-76x76@1x.png
│  │  │  │  ├─ Icon-App-76x76@2x.png
│  │  │  │  └─ Icon-App-83.5x83.5@2x.png
│  │  │  └─ LaunchImage.imageset
│  │  │     ├─ Contents.json
│  │  │     ├─ LaunchImage.png
│  │  │     ├─ LaunchImage@2x.png
│  │  │     ├─ LaunchImage@3x.png
│  │  │     └─ README.md
│  │  ├─ Base.lproj
│  │  │  ├─ LaunchScreen.storyboard
│  │  │  └─ Main.storyboard
│  │  ├─ GeneratedPluginRegistrant.h
│  │  ├─ GeneratedPluginRegistrant.m
│  │  ├─ Info.plist
│  │  ├─ Runner-Bridging-Header.h
│  │  └─ SceneDelegate.swift
│  ├─ Runner.xcodeproj
│  │  ├─ project.pbxproj
│  │  ├─ project.xcworkspace
│  │  │  ├─ contents.xcworkspacedata
│  │  │  └─ xcshareddata
│  │  │     ├─ IDEWorkspaceChecks.plist
│  │  │     └─ WorkspaceSettings.xcsettings
│  │  └─ xcshareddata
│  │     └─ xcschemes
│  │        └─ Runner.xcscheme
│  ├─ Runner.xcworkspace
│  │  ├─ contents.xcworkspacedata
│  │  └─ xcshareddata
│  │     ├─ IDEWorkspaceChecks.plist
│  │     └─ WorkspaceSettings.xcsettings
│  └─ RunnerTests
│     └─ RunnerTests.swift
├─ lib
│  ├─ features
│  │  ├─ blocks_editor
│  │  ├─ entity_editor
│  │  ├─ items_editor
│  │  └─ shared_editor
│  ├─ main.dart
│  ├─ models
│  │  ├─ addon_tempate.dart
│  │  ├─ export_options.dart
│  │  └─ framework_config.dart
│  ├─ navigation_screen.dart
│  ├─ providers
│  │  ├─ basics
│  │  └─ blocks
│  ├─ screens
│  │  ├─ about_screen.dart
│  │  ├─ create_project_screen.dart
│  │  ├─ editor
│  │  │  ├─ raw_editor_screen.dart
│  │  │  ├─ template_picker_screen.dart
│  │  │  └─ visual_editor_screen.dart
│  │  ├─ editor_screen.dart
│  │  ├─ export_screen.dart
│  │  ├─ project_overview.dart
│  │  ├─ project_workspace.dart
│  │  └─ settings_screen.dart
│  ├─ services
│  │  ├─ app_settings.dart
│  │  ├─ bedrock_schema
│  │  │  ├─ bedrock_schema_snippets_service.dart
│  │  │  ├─ schema_autocomplete_builder.dart
│  │  │  ├─ schema_completion_service.dart
│  │  │  ├─ schema_edit_service.dart
│  │  │  ├─ schema_loader.dart
│  │  │  ├─ schema_registry.dart
│  │  │  ├─ schema_snippet.prompt.dart
│  │  │  └─ schema_snippet_services.dart
│  │  ├─ blockbench_launcher.dart
│  │  ├─ desktop_tools_settings.dart
│  │  ├─ diagnostics
│  │  ├─ export
│  │  │  └─ standard_bedrock_exporter.dart
│  │  ├─ framework_detector.dart
│  │  ├─ pack_artwork_service.dart
│  │  ├─ prerequisite_service.dart
│  │  ├─ project_generator.dart
│  │  ├─ recent_projects_service.dart
│  │  ├─ template_generator.dart
│  │  └─ template_installer.dart
│  ├─ theme
│  │  ├─ colors.dart
│  │  ├─ icons.dart
│  │  ├─ style.dart
│  │  ├─ styles
│  │  │  ├─ button_style.dart
│  │  │  └─ button_styles.dart
│  │  ├─ theme.dart
│  │  └─ typography.dart
│  ├─ utils
│  │  └─ bedrockPrompts.dart
│  └─ visual_editor
│     └─ shared
│        ├─ dialogs
│        └─ widgets
├─ LICENSE
├─ linux
│  ├─ CMakeLists.txt
│  ├─ flutter
│  │  ├─ CMakeLists.txt
│  │  ├─ ephemeral
│  │  │  └─ .plugin_symlinks
│  │  │     ├─ file_picker_linux
│  │  │     │  ├─ CHANGELOG.md
│  │  │     │  ├─ example
│  │  │     │  │  └─ example.dart
│  │  │     │  ├─ lib
│  │  │     │  │  ├─ file_picker_linux.dart
│  │  │     │  │  └─ src
│  │  │     │  │     ├─ file_picker_linux.dart
│  │  │     │  │     ├─ file_picker_linux_options.dart
│  │  │     │  │     ├─ filters.dart
│  │  │     │  │     ├─ linux_platform_file.dart
│  │  │     │  │     ├─ xdp_filechooser.dart
│  │  │     │  │     └─ xdp_request.dart
│  │  │     │  ├─ LICENSE
│  │  │     │  ├─ pubspec.yaml
│  │  │     │  ├─ README.md
│  │  │     │  └─ test
│  │  │     │     ├─ file_picker_linux_test.dart
│  │  │     │     └─ request_lifecycle_test.dart
│  │  │     ├─ jni
│  │  │     │  ├─ analysis_options.yaml
│  │  │     │  ├─ android
│  │  │     │  │  ├─ build.gradle
│  │  │     │  │  ├─ consumer-rules.pro
│  │  │     │  │  ├─ README.md
│  │  │     │  │  ├─ settings.gradle
│  │  │     │  │  └─ src
│  │  │     │  │     └─ main
│  │  │     │  │        ├─ AndroidManifest.xml
│  │  │     │  │        └─ java
│  │  │     │  │           └─ com
│  │  │     │  │              └─ github
│  │  │     │  │                 └─ dart_lang
│  │  │     │  │                    └─ jni
│  │  │     │  │                       └─ JniPlugin.java
│  │  │     │  ├─ bin
│  │  │     │  │  └─ setup.dart
│  │  │     │  ├─ CHANGELOG.md
│  │  │     │  ├─ dart_test.yaml
│  │  │     │  ├─ example
│  │  │     │  │  ├─ analysis_options.yaml
│  │  │     │  │  ├─ android
│  │  │     │  │  │  ├─ app
│  │  │     │  │  │  │  ├─ build.gradle
│  │  │     │  │  │  │  └─ src
│  │  │     │  │  │  │     ├─ debug
│  │  │     │  │  │  │     │  └─ AndroidManifest.xml
│  │  │     │  │  │  │     ├─ main
│  │  │     │  │  │  │     │  ├─ AndroidManifest.xml
│  │  │     │  │  │  │     │  ├─ java
│  │  │     │  │  │  │     │  │  ├─ com
│  │  │     │  │  │  │     │  │  │  └─ github
│  │  │     │  │  │  │     │  │  │     └─ dart_lang
│  │  │     │  │  │  │     │  │  │        └─ jni_example
│  │  │     │  │  │  │     │  │  │           └─ Toaster.java
│  │  │     │  │  │  │     │  │  └─ io
│  │  │     │  │  │  │     │  │     └─ flutter
│  │  │     │  │  │  │     │  │        └─ plugins
│  │  │     │  │  │  │     │  ├─ kotlin
│  │  │     │  │  │  │     │  │  └─ dev
│  │  │     │  │  │  │     │  │     └─ dart
│  │  │     │  │  │  │     │  │        └─ jni_example
│  │  │     │  │  │  │     │  │           └─ MainActivity.kt
│  │  │     │  │  │  │     │  └─ res
│  │  │     │  │  │  │     │     ├─ drawable
│  │  │     │  │  │  │     │     │  └─ launch_background.xml
│  │  │     │  │  │  │     │     ├─ drawable-v21
│  │  │     │  │  │  │     │     │  └─ launch_background.xml
│  │  │     │  │  │  │     │     ├─ mipmap-hdpi
│  │  │     │  │  │  │     │     │  └─ ic_launcher.png
│  │  │     │  │  │  │     │     ├─ mipmap-mdpi
│  │  │     │  │  │  │     │     │  └─ ic_launcher.png
│  │  │     │  │  │  │     │     ├─ mipmap-xhdpi
│  │  │     │  │  │  │     │     │  └─ ic_launcher.png
│  │  │     │  │  │  │     │     ├─ mipmap-xxhdpi
│  │  │     │  │  │  │     │     │  └─ ic_launcher.png
│  │  │     │  │  │  │     │     ├─ mipmap-xxxhdpi
│  │  │     │  │  │  │     │     │  └─ ic_launcher.png
│  │  │     │  │  │  │     │     ├─ values
│  │  │     │  │  │  │     │     │  └─ styles.xml
│  │  │     │  │  │  │     │     └─ values-night
│  │  │     │  │  │  │     │        └─ styles.xml
│  │  │     │  │  │  │     └─ profile
│  │  │     │  │  │  │        └─ AndroidManifest.xml
│  │  │     │  │  │  ├─ build.gradle
│  │  │     │  │  │  ├─ gradle
│  │  │     │  │  │  │  └─ wrapper
│  │  │     │  │  │  │     └─ gradle-wrapper.properties
│  │  │     │  │  │  ├─ gradle.properties
│  │  │     │  │  │  └─ settings.gradle
│  │  │     │  │  ├─ integration_test
│  │  │     │  │  │  └─ on_device_jni_test.dart
│  │  │     │  │  ├─ lib
│  │  │     │  │  │  └─ main.dart
│  │  │     │  │  ├─ linux
│  │  │     │  │  │  ├─ CMakeLists.txt
│  │  │     │  │  │  ├─ flutter
│  │  │     │  │  │  │  └─ CMakeLists.txt
│  │  │     │  │  │  ├─ main.cc
│  │  │     │  │  │  ├─ my_application.cc
│  │  │     │  │  │  └─ my_application.h
│  │  │     │  │  ├─ macos
│  │  │     │  │  │  ├─ Flutter
│  │  │     │  │  │  │  ├─ Flutter-Debug.xcconfig
│  │  │     │  │  │  │  └─ Flutter-Release.xcconfig
│  │  │     │  │  │  ├─ Podfile
│  │  │     │  │  │  ├─ Runner
│  │  │     │  │  │  │  ├─ AppDelegate.swift
│  │  │     │  │  │  │  ├─ Assets.xcassets
│  │  │     │  │  │  │  │  └─ AppIcon.appiconset
│  │  │     │  │  │  │  │     ├─ app_icon_1024.png
│  │  │     │  │  │  │  │     ├─ app_icon_128.png
│  │  │     │  │  │  │  │     ├─ app_icon_16.png
│  │  │     │  │  │  │  │     ├─ app_icon_256.png
│  │  │     │  │  │  │  │     ├─ app_icon_32.png
│  │  │     │  │  │  │  │     ├─ app_icon_512.png
│  │  │     │  │  │  │  │     ├─ app_icon_64.png
│  │  │     │  │  │  │  │     └─ Contents.json
│  │  │     │  │  │  │  ├─ Base.lproj
│  │  │     │  │  │  │  │  └─ MainMenu.xib
│  │  │     │  │  │  │  ├─ Configs
│  │  │     │  │  │  │  │  ├─ AppInfo.xcconfig
│  │  │     │  │  │  │  │  ├─ Debug.xcconfig
│  │  │     │  │  │  │  │  ├─ Release.xcconfig
│  │  │     │  │  │  │  │  └─ Warnings.xcconfig
│  │  │     │  │  │  │  ├─ DebugProfile.entitlements
│  │  │     │  │  │  │  ├─ Info.plist
│  │  │     │  │  │  │  ├─ MainFlutterWindow.swift
│  │  │     │  │  │  │  └─ Release.entitlements
│  │  │     │  │  │  ├─ Runner.xcodeproj
│  │  │     │  │  │  │  ├─ project.pbxproj
│  │  │     │  │  │  │  ├─ project.xcworkspace
│  │  │     │  │  │  │  │  └─ xcshareddata
│  │  │     │  │  │  │  │     ├─ IDEWorkspaceChecks.plist
│  │  │     │  │  │  │  │     └─ swiftpm
│  │  │     │  │  │  │  │        └─ configuration
│  │  │     │  │  │  │  └─ xcshareddata
│  │  │     │  │  │  │     └─ xcschemes
│  │  │     │  │  │  │        └─ Runner.xcscheme
│  │  │     │  │  │  └─ Runner.xcworkspace
│  │  │     │  │  │     ├─ contents.xcworkspacedata
│  │  │     │  │  │     └─ xcshareddata
│  │  │     │  │  │        └─ IDEWorkspaceChecks.plist
│  │  │     │  │  ├─ pubspec.yaml
│  │  │     │  │  ├─ README.md
│  │  │     │  │  └─ windows
│  │  │     │  │     ├─ CMakeLists.txt
│  │  │     │  │     ├─ flutter
│  │  │     │  │     │  └─ CMakeLists.txt
│  │  │     │  │     └─ runner
│  │  │     │  │        ├─ CMakeLists.txt
│  │  │     │  │        ├─ flutter_window.cpp
│  │  │     │  │        ├─ flutter_window.h
│  │  │     │  │        ├─ main.cpp
│  │  │     │  │        ├─ resource.h
│  │  │     │  │        ├─ resources
│  │  │     │  │        │  └─ app_icon.ico
│  │  │     │  │        ├─ runner.exe.manifest
│  │  │     │  │        ├─ Runner.rc
│  │  │     │  │        ├─ utils.cpp
│  │  │     │  │        ├─ utils.h
│  │  │     │  │        ├─ win32_window.cpp
│  │  │     │  │        └─ win32_window.h
│  │  │     │  ├─ ffigen.yaml
│  │  │     │  ├─ ffigen_exts.yaml
│  │  │     │  ├─ java
│  │  │     │  │  ├─ build.gradle.kts
│  │  │     │  │  ├─ gradle
│  │  │     │  │  │  ├─ libs.versions.toml
│  │  │     │  │  │  └─ wrapper
│  │  │     │  │  │     ├─ gradle-wrapper.jar
│  │  │     │  │  │     └─ gradle-wrapper.properties
│  │  │     │  │  ├─ gradlew
│  │  │     │  │  ├─ gradlew.bat
│  │  │     │  │  ├─ README.md
│  │  │     │  │  ├─ settings.gradle.kts
│  │  │     │  │  └─ src
│  │  │     │  │     └─ main
│  │  │     │  │        └─ java
│  │  │     │  │           └─ com
│  │  │     │  │              └─ github
│  │  │     │  │                 └─ dart_lang
│  │  │     │  │                    └─ jni
│  │  │     │  │                       ├─ JniUtils.java
│  │  │     │  │                       ├─ PortCleaner.java
│  │  │     │  │                       ├─ PortContinuation.java
│  │  │     │  │                       └─ PortProxyBuilder.java
│  │  │     │  ├─ lib
│  │  │     │  │  ├─ jni.dart
│  │  │     │  │  ├─ jni_symbols.yaml
│  │  │     │  │  ├─ src
│  │  │     │  │  │  ├─ accessors.dart
│  │  │     │  │  │  ├─ build_util
│  │  │     │  │  │  │  └─ build_util.dart
│  │  │     │  │  │  ├─ converter.dart
│  │  │     │  │  │  ├─ core_bindings.dart
│  │  │     │  │  │  ├─ errors.dart
│  │  │     │  │  │  ├─ jarray.dart
│  │  │     │  │  │  ├─ jclass.dart
│  │  │     │  │  │  ├─ jimplementer.dart
│  │  │     │  │  │  ├─ jni.dart
│  │  │     │  │  │  ├─ jobject.dart
│  │  │     │  │  │  ├─ jprimitives.dart
│  │  │     │  │  │  ├─ jreference.dart
│  │  │     │  │  │  ├─ jvalues.dart
│  │  │     │  │  │  ├─ kotlin.dart
│  │  │     │  │  │  ├─ lang
│  │  │     │  │  │  │  ├─ jboolean.dart
│  │  │     │  │  │  │  ├─ jbyte.dart
│  │  │     │  │  │  │  ├─ jcharacter.dart
│  │  │     │  │  │  │  ├─ jdouble.dart
│  │  │     │  │  │  │  ├─ jfloat.dart
│  │  │     │  │  │  │  ├─ jinteger.dart
│  │  │     │  │  │  │  ├─ jlong.dart
│  │  │     │  │  │  │  ├─ jnumber.dart
│  │  │     │  │  │  │  ├─ jshort.dart
│  │  │     │  │  │  │  ├─ jstring.dart
│  │  │     │  │  │  │  └─ lang.dart
│  │  │     │  │  │  ├─ method_invocation.dart
│  │  │     │  │  │  ├─ nio
│  │  │     │  │  │  │  ├─ jbuffer.dart
│  │  │     │  │  │  │  ├─ jbyte_buffer.dart
│  │  │     │  │  │  │  └─ nio.dart
│  │  │     │  │  │  ├─ primitive_jarrays.dart
│  │  │     │  │  │  ├─ third_party
│  │  │     │  │  │  │  ├─ generated_bindings.dart
│  │  │     │  │  │  │  ├─ global_env_extensions.dart
│  │  │     │  │  │  │  └─ jni_bindings_generated.dart
│  │  │     │  │  │  ├─ types.dart
│  │  │     │  │  │  ├─ util
│  │  │     │  │  │  │  ├─ jiterator.dart
│  │  │     │  │  │  │  ├─ jlist.dart
│  │  │     │  │  │  │  ├─ jmap.dart
│  │  │     │  │  │  │  ├─ jset.dart
│  │  │     │  │  │  │  └─ util.dart
│  │  │     │  │  │  └─ version_check.dart
│  │  │     │  │  └─ _internal.dart
│  │  │     │  ├─ LICENSE
│  │  │     │  ├─ linux
│  │  │     │  │  └─ CMakeLists.txt
│  │  │     │  ├─ pubspec.yaml
│  │  │     │  ├─ README.md
│  │  │     │  ├─ src
│  │  │     │  │  ├─ CMakeLists.txt
│  │  │     │  │  ├─ dartjni.c
│  │  │     │  │  ├─ dartjni.h
│  │  │     │  │  ├─ include
│  │  │     │  │  │  ├─ analyze_snapshot_api.h
│  │  │     │  │  │  ├─ bin
│  │  │     │  │  │  │  ├─ dart_io_api.h
│  │  │     │  │  │  │  └─ native_assets_api.h
│  │  │     │  │  │  ├─ BUILD.gn
│  │  │     │  │  │  ├─ dart_api.h
│  │  │     │  │  │  ├─ dart_api_dl.c
│  │  │     │  │  │  ├─ dart_api_dl.h
│  │  │     │  │  │  ├─ dart_embedder_api.h
│  │  │     │  │  │  ├─ dart_native_api.h
│  │  │     │  │  │  ├─ dart_tools_api.h
│  │  │     │  │  │  ├─ dart_version.h
│  │  │     │  │  │  └─ internal
│  │  │     │  │  │     └─ dart_api_dl_impl.h
│  │  │     │  │  ├─ jni_constants.h
│  │  │     │  │  ├─ README.md
│  │  │     │  │  └─ third_party
│  │  │     │  │     ├─ global_jni_env.c
│  │  │     │  │     └─ global_jni_env.h
│  │  │     │  ├─ test
│  │  │     │  │  ├─ boxed_test.dart
│  │  │     │  │  ├─ converter_test.dart
│  │  │     │  │  ├─ debug_release_test.dart
│  │  │     │  │  ├─ exception_test.dart
│  │  │     │  │  ├─ global_env_test.dart
│  │  │     │  │  ├─ isolate_test.dart
│  │  │     │  │  ├─ jarray_test.dart
│  │  │     │  │  ├─ jbyte_buffer_test.dart
│  │  │     │  │  ├─ jlist_test.dart
│  │  │     │  │  ├─ jmap_test.dart
│  │  │     │  │  ├─ jobject_test.dart
│  │  │     │  │  ├─ jset_test.dart
│  │  │     │  │  ├─ jstring_test.dart
│  │  │     │  │  ├─ load_test.dart
│  │  │     │  │  ├─ no_such_method_test.dart
│  │  │     │  │  ├─ test_util
│  │  │     │  │  │  └─ test_util.dart
│  │  │     │  │  ├─ version_check
│  │  │     │  │  │  ├─ fail_major.dart
│  │  │     │  │  │  ├─ fail_minor.dart
│  │  │     │  │  │  └─ pass.dart
│  │  │     │  │  └─ version_check_test.dart
│  │  │     │  ├─ third_party
│  │  │     │  │  └─ jni.h
│  │  │     │  └─ windows
│  │  │     │     └─ CMakeLists.txt
│  │  │     ├─ package_info_plus
│  │  │     │  ├─ android
│  │  │     │  │  ├─ build.gradle.kts
│  │  │     │  │  ├─ gradle.properties
│  │  │     │  │  ├─ settings.gradle.kts
│  │  │     │  │  └─ src
│  │  │     │  │     └─ main
│  │  │     │  │        ├─ AndroidManifest.xml
│  │  │     │  │        └─ kotlin
│  │  │     │  │           └─ dev
│  │  │     │  │              └─ fluttercommunity
│  │  │     │  │                 └─ plus
│  │  │     │  │                    └─ packageinfo
│  │  │     │  │                       └─ PackageInfoPlugin.kt
│  │  │     │  ├─ CHANGELOG.md
│  │  │     │  ├─ example
│  │  │     │  │  ├─ android
│  │  │     │  │  │  ├─ app
│  │  │     │  │  │  │  ├─ build.gradle.kts
│  │  │     │  │  │  │  └─ src
│  │  │     │  │  │  │     ├─ androidTest
│  │  │     │  │  │  │     │  └─ java
│  │  │     │  │  │  │     │     └─ io
│  │  │     │  │  │  │     │        └─ flutter
│  │  │     │  │  │  │     │           └─ plugins
│  │  │     │  │  │  │     │              └─ packageinfoexample
│  │  │     │  │  │  │     │                 ├─ EmbedderV1ActivityTest.java
│  │  │     │  │  │  │     │                 └─ MainActivityTest.java
│  │  │     │  │  │  │     └─ main
│  │  │     │  │  │  │        ├─ AndroidManifest.xml
│  │  │     │  │  │  │        ├─ java
│  │  │     │  │  │  │        │  └─ io
│  │  │     │  │  │  │        │     └─ flutter
│  │  │     │  │  │  │        │        └─ plugins
│  │  │     │  │  │  │        └─ res
│  │  │     │  │  │  │           ├─ mipmap-hdpi
│  │  │     │  │  │  │           │  └─ ic_launcher.png
│  │  │     │  │  │  │           ├─ mipmap-mdpi
│  │  │     │  │  │  │           │  └─ ic_launcher.png
│  │  │     │  │  │  │           ├─ mipmap-xhdpi
│  │  │     │  │  │  │           │  └─ ic_launcher.png
│  │  │     │  │  │  │           ├─ mipmap-xxhdpi
│  │  │     │  │  │  │           │  └─ ic_launcher.png
│  │  │     │  │  │  │           └─ mipmap-xxxhdpi
│  │  │     │  │  │  │              └─ ic_launcher.png
│  │  │     │  │  │  ├─ build.gradle.kts
│  │  │     │  │  │  ├─ gradle
│  │  │     │  │  │  │  └─ wrapper
│  │  │     │  │  │  │     └─ gradle-wrapper.properties
│  │  │     │  │  │  ├─ gradle.properties
│  │  │     │  │  │  └─ settings.gradle.kts
│  │  │     │  │  ├─ build.yaml
│  │  │     │  │  ├─ integration_test
│  │  │     │  │  │  ├─ driver.dart
│  │  │     │  │  │  ├─ package_info_plus_test.dart
│  │  │     │  │  │  ├─ package_info_plus_web_test.dart
│  │  │     │  │  │  └─ package_info_plus_web_test.mocks.dart
│  │  │     │  │  ├─ ios
│  │  │     │  │  │  ├─ Flutter
│  │  │     │  │  │  │  ├─ AppFrameworkInfo.plist
│  │  │     │  │  │  │  ├─ Debug.xcconfig
│  │  │     │  │  │  │  └─ Release.xcconfig
│  │  │     │  │  │  ├─ Runner
│  │  │     │  │  │  │  ├─ AppDelegate.swift
│  │  │     │  │  │  │  ├─ Assets.xcassets
│  │  │     │  │  │  │  │  ├─ AppIcon.appiconset
│  │  │     │  │  │  │  │  │  ├─ Contents.json
│  │  │     │  │  │  │  │  │  ├─ Icon-App-1024x1024@1x.png
│  │  │     │  │  │  │  │  │  ├─ Icon-App-20x20@1x.png
│  │  │     │  │  │  │  │  │  ├─ Icon-App-20x20@2x.png
│  │  │     │  │  │  │  │  │  ├─ Icon-App-20x20@3x.png
│  │  │     │  │  │  │  │  │  ├─ Icon-App-29x29@1x.png
│  │  │     │  │  │  │  │  │  ├─ Icon-App-29x29@2x.png
│  │  │     │  │  │  │  │  │  ├─ Icon-App-29x29@3x.png
│  │  │     │  │  │  │  │  │  ├─ Icon-App-40x40@1x.png
│  │  │     │  │  │  │  │  │  ├─ Icon-App-40x40@2x.png
│  │  │     │  │  │  │  │  │  ├─ Icon-App-40x40@3x.png
│  │  │     │  │  │  │  │  │  ├─ Icon-App-60x60@2x.png
│  │  │     │  │  │  │  │  │  ├─ Icon-App-60x60@3x.png
│  │  │     │  │  │  │  │  │  ├─ Icon-App-76x76@1x.png
│  │  │     │  │  │  │  │  │  ├─ Icon-App-76x76@2x.png
│  │  │     │  │  │  │  │  │  └─ Icon-App-83.5x83.5@2x.png
│  │  │     │  │  │  │  │  └─ LaunchImage.imageset
│  │  │     │  │  │  │  │     ├─ Contents.json
│  │  │     │  │  │  │  │     ├─ LaunchImage.png
│  │  │     │  │  │  │  │     ├─ LaunchImage@2x.png
│  │  │     │  │  │  │  │     ├─ LaunchImage@3x.png
│  │  │     │  │  │  │  │     └─ README.md
│  │  │     │  │  │  │  ├─ Base.lproj
│  │  │     │  │  │  │  │  ├─ LaunchScreen.storyboard
│  │  │     │  │  │  │  │  └─ Main.storyboard
│  │  │     │  │  │  │  ├─ Info.plist
│  │  │     │  │  │  │  └─ Runner-Bridging-Header.h
│  │  │     │  │  │  ├─ Runner.xcodeproj
│  │  │     │  │  │  │  ├─ project.pbxproj
│  │  │     │  │  │  │  ├─ project.xcworkspace
│  │  │     │  │  │  │  │  ├─ contents.xcworkspacedata
│  │  │     │  │  │  │  │  └─ xcshareddata
│  │  │     │  │  │  │  │     ├─ IDEWorkspaceChecks.plist
│  │  │     │  │  │  │  │     ├─ swiftpm
│  │  │     │  │  │  │  │     │  └─ configuration
│  │  │     │  │  │  │  │     └─ WorkspaceSettings.xcsettings
│  │  │     │  │  │  │  └─ xcshareddata
│  │  │     │  │  │  │     └─ xcschemes
│  │  │     │  │  │  │        └─ Runner.xcscheme
│  │  │     │  │  │  ├─ Runner.xcworkspace
│  │  │     │  │  │  │  ├─ contents.xcworkspacedata
│  │  │     │  │  │  │  └─ xcshareddata
│  │  │     │  │  │  │     ├─ IDEWorkspaceChecks.plist
│  │  │     │  │  │  │     ├─ swiftpm
│  │  │     │  │  │  │     │  └─ configuration
│  │  │     │  │  │  │     └─ WorkspaceSettings.xcsettings
│  │  │     │  │  │  └─ RunnerTests
│  │  │     │  │  │     └─ RunnerTests.swift
│  │  │     │  │  ├─ lib
│  │  │     │  │  │  └─ main.dart
│  │  │     │  │  ├─ linux
│  │  │     │  │  │  ├─ CMakeLists.txt
│  │  │     │  │  │  ├─ flutter
│  │  │     │  │  │  │  └─ CMakeLists.txt
│  │  │     │  │  │  ├─ main.cc
│  │  │     │  │  │  ├─ my_application.cc
│  │  │     │  │  │  └─ my_application.h
│  │  │     │  │  ├─ macos
│  │  │     │  │  │  ├─ Flutter
│  │  │     │  │  │  │  ├─ Flutter-Debug.xcconfig
│  │  │     │  │  │  │  └─ Flutter-Release.xcconfig
│  │  │     │  │  │  ├─ Runner
│  │  │     │  │  │  │  ├─ AppDelegate.swift
│  │  │     │  │  │  │  ├─ Assets.xcassets
│  │  │     │  │  │  │  │  └─ AppIcon.appiconset
│  │  │     │  │  │  │  │     ├─ app_icon_1024.png
│  │  │     │  │  │  │  │     ├─ app_icon_128.png
│  │  │     │  │  │  │  │     ├─ app_icon_16.png
│  │  │     │  │  │  │  │     ├─ app_icon_256.png
│  │  │     │  │  │  │  │     ├─ app_icon_32.png
│  │  │     │  │  │  │  │     ├─ app_icon_512.png
│  │  │     │  │  │  │  │     ├─ app_icon_64.png
│  │  │     │  │  │  │  │     └─ Contents.json
│  │  │     │  │  │  │  ├─ Base.lproj
│  │  │     │  │  │  │  │  └─ MainMenu.xib
│  │  │     │  │  │  │  ├─ Configs
│  │  │     │  │  │  │  │  ├─ AppInfo.xcconfig
│  │  │     │  │  │  │  │  ├─ Debug.xcconfig
│  │  │     │  │  │  │  │  ├─ Release.xcconfig
│  │  │     │  │  │  │  │  └─ Warnings.xcconfig
│  │  │     │  │  │  │  ├─ DebugProfile.entitlements
│  │  │     │  │  │  │  ├─ Info.plist
│  │  │     │  │  │  │  ├─ MainFlutterWindow.swift
│  │  │     │  │  │  │  └─ Release.entitlements
│  │  │     │  │  │  ├─ Runner.xcodeproj
│  │  │     │  │  │  │  ├─ project.pbxproj
│  │  │     │  │  │  │  ├─ project.xcworkspace
│  │  │     │  │  │  │  │  └─ xcshareddata
│  │  │     │  │  │  │  │     ├─ IDEWorkspaceChecks.plist
│  │  │     │  │  │  │  │     └─ swiftpm
│  │  │     │  │  │  │  │        └─ configuration
│  │  │     │  │  │  │  └─ xcshareddata
│  │  │     │  │  │  │     └─ xcschemes
│  │  │     │  │  │  │        └─ Runner.xcscheme
│  │  │     │  │  │  ├─ Runner.xcworkspace
│  │  │     │  │  │  │  ├─ contents.xcworkspacedata
│  │  │     │  │  │  │  └─ xcshareddata
│  │  │     │  │  │  │     ├─ IDEWorkspaceChecks.plist
│  │  │     │  │  │  │     └─ swiftpm
│  │  │     │  │  │  │        └─ configuration
│  │  │     │  │  │  └─ RunnerTests
│  │  │     │  │  │     └─ RunnerTests.swift
│  │  │     │  │  ├─ pubspec.yaml
│  │  │     │  │  ├─ README.md
│  │  │     │  │  ├─ test
│  │  │     │  │  ├─ web
│  │  │     │  │  │  ├─ favicon.png
│  │  │     │  │  │  ├─ icons
│  │  │     │  │  │  │  ├─ Icon-192.png
│  │  │     │  │  │  │  ├─ Icon-512.png
│  │  │     │  │  │  │  ├─ Icon-maskable-192.png
│  │  │     │  │  │  │  └─ Icon-maskable-512.png
│  │  │     │  │  │  ├─ index.html
│  │  │     │  │  │  └─ manifest.json
│  │  │     │  │  └─ windows
│  │  │     │  │     ├─ CMakeLists.txt
│  │  │     │  │     ├─ flutter
│  │  │     │  │     │  └─ CMakeLists.txt
│  │  │     │  │     └─ runner
│  │  │     │  │        ├─ CMakeLists.txt
│  │  │     │  │        ├─ flutter_window.cpp
│  │  │     │  │        ├─ flutter_window.h
│  │  │     │  │        ├─ main.cpp
│  │  │     │  │        ├─ resource.h
│  │  │     │  │        ├─ resources
│  │  │     │  │        │  └─ app_icon.ico
│  │  │     │  │        ├─ runner.exe.manifest
│  │  │     │  │        ├─ Runner.rc
│  │  │     │  │        ├─ utils.cpp
│  │  │     │  │        ├─ utils.h
│  │  │     │  │        ├─ win32_window.cpp
│  │  │     │  │        └─ win32_window.h
│  │  │     │  ├─ ios
│  │  │     │  │  ├─ package_info_plus
│  │  │     │  │  │  ├─ Package.swift
│  │  │     │  │  │  └─ Sources
│  │  │     │  │  │     └─ package_info_plus
│  │  │     │  │  │        ├─ FPPPackageInfoPlusPlugin.m
│  │  │     │  │  │        ├─ include
│  │  │     │  │  │        │  └─ package_info_plus
│  │  │     │  │  │        │     └─ FPPPackageInfoPlusPlugin.h
│  │  │     │  │  │        └─ PrivacyInfo.xcprivacy
│  │  │     │  │  └─ package_info_plus.podspec
│  │  │     │  ├─ lib
│  │  │     │  │  ├─ package_info_plus.dart
│  │  │     │  │  └─ src
│  │  │     │  │     ├─ file_attribute.dart
│  │  │     │  │     ├─ file_version_info.dart
│  │  │     │  │     ├─ package_info_plus_linux.dart
│  │  │     │  │     ├─ package_info_plus_macos.dart
│  │  │     │  │     ├─ package_info_plus_web.dart
│  │  │     │  │     └─ package_info_plus_windows.dart
│  │  │     │  ├─ LICENSE
│  │  │     │  ├─ macos
│  │  │     │  │  ├─ package_info_plus
│  │  │     │  │  │  ├─ Package.swift
│  │  │     │  │  │  └─ Sources
│  │  │     │  │  │     └─ package_info_plus
│  │  │     │  │  │        ├─ FPPPackageInfoPlusPlugin.m
│  │  │     │  │  │        ├─ include
│  │  │     │  │  │        │  └─ package_info_plus
│  │  │     │  │  │        │     └─ FPPPackageInfoPlusPlugin.h
│  │  │     │  │  │        └─ PrivacyInfo.xcprivacy
│  │  │     │  │  └─ package_info_plus.podspec
│  │  │     │  ├─ pubspec.yaml
│  │  │     │  ├─ README.md
│  │  │     │  └─ test
│  │  │     │     ├─ package_info_plus_linux_test.dart
│  │  │     │     ├─ package_info_plus_windows_test.dart
│  │  │     │     └─ package_info_test.dart
│  │  │     ├─ path_provider_linux
│  │  │     │  ├─ AUTHORS
│  │  │     │  ├─ CHANGELOG.md
│  │  │     │  ├─ example
│  │  │     │  │  ├─ integration_test
│  │  │     │  │  │  └─ path_provider_test.dart
│  │  │     │  │  ├─ lib
│  │  │     │  │  │  └─ main.dart
│  │  │     │  │  ├─ linux
│  │  │     │  │  │  ├─ CMakeLists.txt
│  │  │     │  │  │  ├─ flutter
│  │  │     │  │  │  │  └─ CMakeLists.txt
│  │  │     │  │  │  ├─ main.cc
│  │  │     │  │  │  ├─ my_application.cc
│  │  │     │  │  │  └─ my_application.h
│  │  │     │  │  ├─ pubspec.yaml
│  │  │     │  │  ├─ README.md
│  │  │     │  │  └─ test_driver
│  │  │     │  │     └─ integration_test.dart
│  │  │     │  ├─ lib
│  │  │     │  │  ├─ path_provider_linux.dart
│  │  │     │  │  └─ src
│  │  │     │  │     ├─ get_application_id.dart
│  │  │     │  │     ├─ get_application_id_real.dart
│  │  │     │  │     ├─ get_application_id_stub.dart
│  │  │     │  │     └─ path_provider_linux.dart
│  │  │     │  ├─ LICENSE
│  │  │     │  ├─ pubspec.yaml
│  │  │     │  ├─ README.md
│  │  │     │  └─ test
│  │  │     │     ├─ get_application_id_test.dart
│  │  │     │     └─ path_provider_linux_test.dart
│  │  │     ├─ screen_retriever_linux
│  │  │     │  ├─ analysis_options.yaml
│  │  │     │  ├─ CHANGELOG.md
│  │  │     │  ├─ LICENSE
│  │  │     │  ├─ linux
│  │  │     │  │  ├─ CMakeLists.txt
│  │  │     │  │  ├─ include
│  │  │     │  │  │  └─ screen_retriever_linux
│  │  │     │  │  │     └─ screen_retriever_linux_plugin.h
│  │  │     │  │  ├─ screen_retriever_linux_plugin.cc
│  │  │     │  │  ├─ screen_retriever_linux_plugin_private.h
│  │  │     │  │  └─ test
│  │  │     │  │     └─ screen_retriever_linux_plugin_test.cc
│  │  │     │  ├─ pubspec.yaml
│  │  │     │  └─ README.md
│  │  │     ├─ shared_preferences_linux
│  │  │     │  ├─ AUTHORS
│  │  │     │  ├─ CHANGELOG.md
│  │  │     │  ├─ example
│  │  │     │  │  ├─ integration_test
│  │  │     │  │  │  └─ shared_preferences_test.dart
│  │  │     │  │  ├─ lib
│  │  │     │  │  │  └─ main.dart
│  │  │     │  │  ├─ linux
│  │  │     │  │  │  ├─ CMakeLists.txt
│  │  │     │  │  │  ├─ flutter
│  │  │     │  │  │  │  ├─ CMakeLists.txt
│  │  │     │  │  │  │  └─ generated_plugins.cmake
│  │  │     │  │  │  ├─ main.cc
│  │  │     │  │  │  ├─ my_application.cc
│  │  │     │  │  │  └─ my_application.h
│  │  │     │  │  ├─ pubspec.yaml
│  │  │     │  │  ├─ README.md
│  │  │     │  │  └─ test_driver
│  │  │     │  │     └─ integration_test.dart
│  │  │     │  ├─ lib
│  │  │     │  │  └─ shared_preferences_linux.dart
│  │  │     │  ├─ LICENSE
│  │  │     │  ├─ pubspec.yaml
│  │  │     │  ├─ README.md
│  │  │     │  └─ test
│  │  │     │     ├─ fake_path_provider_linux.dart
│  │  │     │     ├─ legacy_shared_preferences_linux_test.dart
│  │  │     │     └─ shared_preferences_linux_async_test.dart
│  │  │     ├─ url_launcher_linux
│  │  │     │  ├─ AUTHORS
│  │  │     │  ├─ CHANGELOG.md
│  │  │     │  ├─ example
│  │  │     │  │  ├─ integration_test
│  │  │     │  │  │  └─ url_launcher_test.dart
│  │  │     │  │  ├─ lib
│  │  │     │  │  │  └─ main.dart
│  │  │     │  │  ├─ linux
│  │  │     │  │  │  ├─ CMakeLists.txt
│  │  │     │  │  │  ├─ flutter
│  │  │     │  │  │  │  └─ CMakeLists.txt
│  │  │     │  │  │  ├─ main.cc
│  │  │     │  │  │  ├─ my_application.cc
│  │  │     │  │  │  └─ my_application.h
│  │  │     │  │  ├─ pubspec.yaml
│  │  │     │  │  ├─ README.md
│  │  │     │  │  └─ test_driver
│  │  │     │  │     └─ integration_test.dart
│  │  │     │  ├─ lib
│  │  │     │  │  ├─ src
│  │  │     │  │  │  └─ messages.g.dart
│  │  │     │  │  └─ url_launcher_linux.dart
│  │  │     │  ├─ LICENSE
│  │  │     │  ├─ linux
│  │  │     │  │  ├─ CMakeLists.txt
│  │  │     │  │  ├─ include
│  │  │     │  │  │  └─ url_launcher_linux
│  │  │     │  │  │     └─ url_launcher_plugin.h
│  │  │     │  │  ├─ messages.g.cc
│  │  │     │  │  ├─ messages.g.h
│  │  │     │  │  ├─ test
│  │  │     │  │  │  └─ url_launcher_linux_test.cc
│  │  │     │  │  ├─ url_launcher_plugin.cc
│  │  │     │  │  └─ url_launcher_plugin_private.h
│  │  │     │  ├─ pigeons
│  │  │     │  │  ├─ copyright.txt
│  │  │     │  │  └─ messages.dart
│  │  │     │  ├─ pubspec.yaml
│  │  │     │  ├─ README.md
│  │  │     │  └─ test
│  │  │     │     └─ url_launcher_linux_test.dart
│  │  │     └─ window_manager
│  │  │        ├─ analysis_options.yaml
│  │  │        ├─ CHANGELOG.md
│  │  │        ├─ dart_dependency_validator.yaml
│  │  │        ├─ example
│  │  │        │  ├─ analysis_options.yaml
│  │  │        │  ├─ images
│  │  │        │  │  ├─ tray_icon.ico
│  │  │        │  │  ├─ tray_icon.png
│  │  │        │  │  ├─ tray_icon_original.ico
│  │  │        │  │  └─ tray_icon_original.png
│  │  │        │  ├─ integration_test
│  │  │        │  │  └─ window_manager_test.dart
│  │  │        │  ├─ lib
│  │  │        │  │  ├─ main.dart
│  │  │        │  │  ├─ pages
│  │  │        │  │  │  └─ home.dart
│  │  │        │  │  └─ utils
│  │  │        │  │     └─ config.dart
│  │  │        │  ├─ linux
│  │  │        │  │  ├─ CMakeLists.txt
│  │  │        │  │  ├─ flutter
│  │  │        │  │  │  ├─ CMakeLists.txt
│  │  │        │  │  │  ├─ generated_plugins.cmake
│  │  │        │  │  │  ├─ generated_plugin_registrant.cc
│  │  │        │  │  │  └─ generated_plugin_registrant.h
│  │  │        │  │  ├─ main.cc
│  │  │        │  │  ├─ my_application.cc
│  │  │        │  │  └─ my_application.h
│  │  │        │  ├─ macos
│  │  │        │  │  ├─ Flutter
│  │  │        │  │  │  ├─ Flutter-Debug.xcconfig
│  │  │        │  │  │  ├─ Flutter-Release.xcconfig
│  │  │        │  │  │  └─ GeneratedPluginRegistrant.swift
│  │  │        │  │  ├─ Runner
│  │  │        │  │  │  ├─ AppDelegate.swift
│  │  │        │  │  │  ├─ Assets.xcassets
│  │  │        │  │  │  │  └─ AppIcon.appiconset
│  │  │        │  │  │  │     ├─ app_icon_1024.png
│  │  │        │  │  │  │     ├─ app_icon_128.png
│  │  │        │  │  │  │     ├─ app_icon_16.png
│  │  │        │  │  │  │     ├─ app_icon_256.png
│  │  │        │  │  │  │     ├─ app_icon_32.png
│  │  │        │  │  │  │     ├─ app_icon_512.png
│  │  │        │  │  │  │     ├─ app_icon_64.png
│  │  │        │  │  │  │     └─ Contents.json
│  │  │        │  │  │  ├─ Base.lproj
│  │  │        │  │  │  │  └─ MainMenu.xib
│  │  │        │  │  │  ├─ Configs
│  │  │        │  │  │  │  ├─ AppInfo.xcconfig
│  │  │        │  │  │  │  ├─ Debug.xcconfig
│  │  │        │  │  │  │  ├─ Release.xcconfig
│  │  │        │  │  │  │  └─ Warnings.xcconfig
│  │  │        │  │  │  ├─ DebugProfile.entitlements
│  │  │        │  │  │  ├─ Info.plist
│  │  │        │  │  │  ├─ MainFlutterWindow.swift
│  │  │        │  │  │  └─ Release.entitlements
│  │  │        │  │  ├─ Runner.xcodeproj
│  │  │        │  │  │  ├─ project.pbxproj
│  │  │        │  │  │  ├─ project.xcworkspace
│  │  │        │  │  │  │  └─ xcshareddata
│  │  │        │  │  │  │     ├─ IDEWorkspaceChecks.plist
│  │  │        │  │  │  │     └─ swiftpm
│  │  │        │  │  │  │        └─ configuration
│  │  │        │  │  │  └─ xcshareddata
│  │  │        │  │  │     └─ xcschemes
│  │  │        │  │  │        └─ Runner.xcscheme
│  │  │        │  │  ├─ Runner.xcworkspace
│  │  │        │  │  │  ├─ contents.xcworkspacedata
│  │  │        │  │  │  └─ xcshareddata
│  │  │        │  │  │     ├─ IDEWorkspaceChecks.plist
│  │  │        │  │  │     └─ swiftpm
│  │  │        │  │  │        └─ configuration
│  │  │        │  │  └─ RunnerTests
│  │  │        │  │     └─ RunnerTests.swift
│  │  │        │  ├─ pubspec.yaml
│  │  │        │  ├─ README.md
│  │  │        │  ├─ test
│  │  │        │  │  └─ widget_test.dart
│  │  │        │  └─ windows
│  │  │        │     ├─ CMakeLists.txt
│  │  │        │     ├─ flutter
│  │  │        │     │  ├─ CMakeLists.txt
│  │  │        │     │  ├─ generated_plugins.cmake
│  │  │        │     │  ├─ generated_plugin_registrant.cc
│  │  │        │     │  └─ generated_plugin_registrant.h
│  │  │        │     └─ runner
│  │  │        │        ├─ CMakeLists.txt
│  │  │        │        ├─ flutter_window.cpp
│  │  │        │        ├─ flutter_window.h
│  │  │        │        ├─ main.cpp
│  │  │        │        ├─ resource.h
│  │  │        │        ├─ resources
│  │  │        │        │  └─ app_icon.ico
│  │  │        │        ├─ runner.exe.manifest
│  │  │        │        ├─ Runner.rc
│  │  │        │        ├─ utils.cpp
│  │  │        │        ├─ utils.h
│  │  │        │        ├─ win32_window.cpp
│  │  │        │        └─ win32_window.h
│  │  │        ├─ lib
│  │  │        │  ├─ src
│  │  │        │  │  ├─ resize_edge.dart
│  │  │        │  │  ├─ title_bar_style.dart
│  │  │        │  │  ├─ utils
│  │  │        │  │  │  └─ calc_window_position.dart
│  │  │        │  │  ├─ widgets
│  │  │        │  │  │  ├─ drag_to_move_area.dart
│  │  │        │  │  │  ├─ drag_to_resize_area.dart
│  │  │        │  │  │  ├─ virtual_window_frame.dart
│  │  │        │  │  │  ├─ window_caption.dart
│  │  │        │  │  │  └─ window_caption_button.dart
│  │  │        │  │  ├─ window_listener.dart
│  │  │        │  │  ├─ window_manager.dart
│  │  │        │  │  └─ window_options.dart
│  │  │        │  └─ window_manager.dart
│  │  │        ├─ LICENSE
│  │  │        ├─ linux
│  │  │        │  ├─ CMakeLists.txt
│  │  │        │  ├─ include
│  │  │        │  │  └─ window_manager
│  │  │        │  │     └─ window_manager_plugin.h
│  │  │        │  └─ window_manager_plugin.cc
│  │  │        ├─ macos
│  │  │        │  ├─ window_manager
│  │  │        │  │  ├─ Package.swift
│  │  │        │  │  └─ Sources
│  │  │        │  │     └─ window_manager
│  │  │        │  │        ├─ WindowManager.swift
│  │  │        │  │        └─ WindowManagerPlugin.swift
│  │  │        │  └─ window_manager.podspec
│  │  │        ├─ pubspec.yaml
│  │  │        ├─ README-ZH.md
│  │  │        ├─ README.md
│  │  │        ├─ test
│  │  │        │  └─ window_manager_test.dart
│  │  │        └─ windows
│  │  │           ├─ CMakeLists.txt
│  │  │           ├─ include
│  │  │           │  └─ window_manager
│  │  │           │     └─ window_manager_plugin.h
│  │  │           ├─ window_manager.cpp
│  │  │           └─ window_manager_plugin.cpp
│  │  ├─ generated_plugins.cmake
│  │  ├─ generated_plugin_registrant.cc
│  │  └─ generated_plugin_registrant.h
│  └─ runner
│     ├─ assets
│     │  └─ app_icon.png
│     ├─ CMakeLists.txt
│     ├─ main.cc
│     ├─ my_application.cc
│     └─ my_application.h
├─ macos
│  ├─ Flutter
│  │  ├─ ephemeral
│  │  │  ├─ .swift_pm.lock
│  │  │  ├─ Flutter-Generated.xcconfig
│  │  │  ├─ flutter_export_environment.sh
│  │  │  ├─ flutter_native_integration.env
│  │  │  └─ Packages
│  │  │     ├─ .packages
│  │  │     └─ FlutterGeneratedPluginSwiftPackage
│  │  │        ├─ Package.swift
│  │  │        └─ Sources
│  │  │           └─ FlutterGeneratedPluginSwiftPackage
│  │  │              └─ FlutterGeneratedPluginSwiftPackage.swift
│  │  ├─ Flutter-Debug.xcconfig
│  │  ├─ Flutter-Release.xcconfig
│  │  └─ GeneratedPluginRegistrant.swift
│  ├─ Runner
│  │  ├─ AppDelegate.swift
│  │  ├─ Assets.xcassets
│  │  │  └─ AppIcon.appiconset
│  │  │     ├─ app_icon_1024.png
│  │  │     ├─ app_icon_128.png
│  │  │     ├─ app_icon_16.png
│  │  │     ├─ app_icon_256.png
│  │  │     ├─ app_icon_32.png
│  │  │     ├─ app_icon_512.png
│  │  │     ├─ app_icon_64.png
│  │  │     └─ Contents.json
│  │  ├─ Base.lproj
│  │  │  └─ MainMenu.xib
│  │  ├─ Configs
│  │  │  ├─ AppInfo.xcconfig
│  │  │  ├─ Debug.xcconfig
│  │  │  ├─ Release.xcconfig
│  │  │  └─ Warnings.xcconfig
│  │  ├─ DebugProfile.entitlements
│  │  ├─ Info.plist
│  │  ├─ MainFlutterWindow.swift
│  │  └─ Release.entitlements
│  ├─ Runner.xcodeproj
│  │  ├─ project.pbxproj
│  │  ├─ project.xcworkspace
│  │  │  └─ xcshareddata
│  │  │     └─ IDEWorkspaceChecks.plist
│  │  └─ xcshareddata
│  │     └─ xcschemes
│  │        └─ Runner.xcscheme
│  ├─ Runner.xcworkspace
│  │  ├─ contents.xcworkspacedata
│  │  └─ xcshareddata
│  │     └─ IDEWorkspaceChecks.plist
│  └─ RunnerTests
│     └─ RunnerTests.swift
├─ pubspec.lock
├─ pubspec.yaml
├─ README.md
├─ snap
│  ├─ gui
│  │  ├─ addons_maker_desktop.desktop
│  │  └─ addons_maker_desktop.png
│  └─ snapcraft.yaml
├─ test
│  ├─ schema_edit_service_test.dart
│  ├─ schema_snippet_service_test.dart
│  └─ widget_test.dart
├─ web
│  ├─ favicon.png
│  ├─ icons
│  │  ├─ Icon-192.png
│  │  ├─ Icon-512.png
│  │  ├─ Icon-maskable-192.png
│  │  └─ Icon-maskable-512.png
│  ├─ index.html
│  └─ manifest.json
└─ windows
   ├─ CMakeLists.txt
   ├─ flutter
   │  ├─ CMakeLists.txt
   │  ├─ ephemeral
   │  │  ├─ .plugin_symlinks
   │  │  │  ├─ jni
   │  │  │  │  ├─ analysis_options.yaml
   │  │  │  │  ├─ android
   │  │  │  │  │  ├─ build.gradle
   │  │  │  │  │  ├─ consumer-rules.pro
   │  │  │  │  │  ├─ README.md
   │  │  │  │  │  ├─ settings.gradle
   │  │  │  │  │  └─ src
   │  │  │  │  │     └─ main
   │  │  │  │  │        ├─ AndroidManifest.xml
   │  │  │  │  │        └─ java
   │  │  │  │  │           └─ com
   │  │  │  │  │              └─ github
   │  │  │  │  │                 └─ dart_lang
   │  │  │  │  │                    └─ jni
   │  │  │  │  │                       └─ JniPlugin.java
   │  │  │  │  ├─ bin
   │  │  │  │  │  └─ setup.dart
   │  │  │  │  ├─ CHANGELOG.md
   │  │  │  │  ├─ dart_test.yaml
   │  │  │  │  ├─ example
   │  │  │  │  │  ├─ analysis_options.yaml
   │  │  │  │  │  ├─ android
   │  │  │  │  │  │  ├─ app
   │  │  │  │  │  │  │  ├─ build.gradle
   │  │  │  │  │  │  │  └─ src
   │  │  │  │  │  │  │     ├─ debug
   │  │  │  │  │  │  │     │  └─ AndroidManifest.xml
   │  │  │  │  │  │  │     ├─ main
   │  │  │  │  │  │  │     │  ├─ AndroidManifest.xml
   │  │  │  │  │  │  │     │  ├─ java
   │  │  │  │  │  │  │     │  │  ├─ com
   │  │  │  │  │  │  │     │  │  │  └─ github
   │  │  │  │  │  │  │     │  │  │     └─ dart_lang
   │  │  │  │  │  │  │     │  │  │        └─ jni_example
   │  │  │  │  │  │  │     │  │  │           └─ Toaster.java
   │  │  │  │  │  │  │     │  │  └─ io
   │  │  │  │  │  │  │     │  │     └─ flutter
   │  │  │  │  │  │  │     │  │        └─ plugins
   │  │  │  │  │  │  │     │  ├─ kotlin
   │  │  │  │  │  │  │     │  │  └─ dev
   │  │  │  │  │  │  │     │  │     └─ dart
   │  │  │  │  │  │  │     │  │        └─ jni_example
   │  │  │  │  │  │  │     │  │           └─ MainActivity.kt
   │  │  │  │  │  │  │     │  └─ res
   │  │  │  │  │  │  │     │     ├─ drawable
   │  │  │  │  │  │  │     │     │  └─ launch_background.xml
   │  │  │  │  │  │  │     │     ├─ drawable-v21
   │  │  │  │  │  │  │     │     │  └─ launch_background.xml
   │  │  │  │  │  │  │     │     ├─ mipmap-hdpi
   │  │  │  │  │  │  │     │     │  └─ ic_launcher.png
   │  │  │  │  │  │  │     │     ├─ mipmap-mdpi
   │  │  │  │  │  │  │     │     │  └─ ic_launcher.png
   │  │  │  │  │  │  │     │     ├─ mipmap-xhdpi
   │  │  │  │  │  │  │     │     │  └─ ic_launcher.png
   │  │  │  │  │  │  │     │     ├─ mipmap-xxhdpi
   │  │  │  │  │  │  │     │     │  └─ ic_launcher.png
   │  │  │  │  │  │  │     │     ├─ mipmap-xxxhdpi
   │  │  │  │  │  │  │     │     │  └─ ic_launcher.png
   │  │  │  │  │  │  │     │     ├─ values
   │  │  │  │  │  │  │     │     │  └─ styles.xml
   │  │  │  │  │  │  │     │     └─ values-night
   │  │  │  │  │  │  │     │        └─ styles.xml
   │  │  │  │  │  │  │     └─ profile
   │  │  │  │  │  │  │        └─ AndroidManifest.xml
   │  │  │  │  │  │  ├─ build.gradle
   │  │  │  │  │  │  ├─ gradle
   │  │  │  │  │  │  │  └─ wrapper
   │  │  │  │  │  │  │     └─ gradle-wrapper.properties
   │  │  │  │  │  │  ├─ gradle.properties
   │  │  │  │  │  │  └─ settings.gradle
   │  │  │  │  │  ├─ integration_test
   │  │  │  │  │  │  └─ on_device_jni_test.dart
   │  │  │  │  │  ├─ lib
   │  │  │  │  │  │  └─ main.dart
   │  │  │  │  │  ├─ linux
   │  │  │  │  │  │  ├─ CMakeLists.txt
   │  │  │  │  │  │  ├─ flutter
   │  │  │  │  │  │  │  └─ CMakeLists.txt
   │  │  │  │  │  │  ├─ main.cc
   │  │  │  │  │  │  ├─ my_application.cc
   │  │  │  │  │  │  └─ my_application.h
   │  │  │  │  │  ├─ macos
   │  │  │  │  │  │  ├─ Flutter
   │  │  │  │  │  │  │  ├─ Flutter-Debug.xcconfig
   │  │  │  │  │  │  │  └─ Flutter-Release.xcconfig
   │  │  │  │  │  │  ├─ Podfile
   │  │  │  │  │  │  ├─ Runner
   │  │  │  │  │  │  │  ├─ AppDelegate.swift
   │  │  │  │  │  │  │  ├─ Assets.xcassets
   │  │  │  │  │  │  │  │  └─ AppIcon.appiconset
   │  │  │  │  │  │  │  │     ├─ app_icon_1024.png
   │  │  │  │  │  │  │  │     ├─ app_icon_128.png
   │  │  │  │  │  │  │  │     ├─ app_icon_16.png
   │  │  │  │  │  │  │  │     ├─ app_icon_256.png
   │  │  │  │  │  │  │  │     ├─ app_icon_32.png
   │  │  │  │  │  │  │  │     ├─ app_icon_512.png
   │  │  │  │  │  │  │  │     ├─ app_icon_64.png
   │  │  │  │  │  │  │  │     └─ Contents.json
   │  │  │  │  │  │  │  ├─ Base.lproj
   │  │  │  │  │  │  │  │  └─ MainMenu.xib
   │  │  │  │  │  │  │  ├─ Configs
   │  │  │  │  │  │  │  │  ├─ AppInfo.xcconfig
   │  │  │  │  │  │  │  │  ├─ Debug.xcconfig
   │  │  │  │  │  │  │  │  ├─ Release.xcconfig
   │  │  │  │  │  │  │  │  └─ Warnings.xcconfig
   │  │  │  │  │  │  │  ├─ DebugProfile.entitlements
   │  │  │  │  │  │  │  ├─ Info.plist
   │  │  │  │  │  │  │  ├─ MainFlutterWindow.swift
   │  │  │  │  │  │  │  └─ Release.entitlements
   │  │  │  │  │  │  ├─ Runner.xcodeproj
   │  │  │  │  │  │  │  ├─ project.pbxproj
   │  │  │  │  │  │  │  ├─ project.xcworkspace
   │  │  │  │  │  │  │  │  └─ xcshareddata
   │  │  │  │  │  │  │  │     ├─ IDEWorkspaceChecks.plist
   │  │  │  │  │  │  │  │     └─ swiftpm
   │  │  │  │  │  │  │  │        └─ configuration
   │  │  │  │  │  │  │  └─ xcshareddata
   │  │  │  │  │  │  │     └─ xcschemes
   │  │  │  │  │  │  │        └─ Runner.xcscheme
   │  │  │  │  │  │  └─ Runner.xcworkspace
   │  │  │  │  │  │     ├─ contents.xcworkspacedata
   │  │  │  │  │  │     └─ xcshareddata
   │  │  │  │  │  │        └─ IDEWorkspaceChecks.plist
   │  │  │  │  │  ├─ pubspec.yaml
   │  │  │  │  │  ├─ README.md
   │  │  │  │  │  └─ windows
   │  │  │  │  │     ├─ CMakeLists.txt
   │  │  │  │  │     ├─ flutter
   │  │  │  │  │     │  └─ CMakeLists.txt
   │  │  │  │  │     └─ runner
   │  │  │  │  │        ├─ CMakeLists.txt
   │  │  │  │  │        ├─ flutter_window.cpp
   │  │  │  │  │        ├─ flutter_window.h
   │  │  │  │  │        ├─ main.cpp
   │  │  │  │  │        ├─ resource.h
   │  │  │  │  │        ├─ resources
   │  │  │  │  │        │  └─ app_icon.ico
   │  │  │  │  │        ├─ runner.exe.manifest
   │  │  │  │  │        ├─ Runner.rc
   │  │  │  │  │        ├─ utils.cpp
   │  │  │  │  │        ├─ utils.h
   │  │  │  │  │        ├─ win32_window.cpp
   │  │  │  │  │        └─ win32_window.h
   │  │  │  │  ├─ ffigen.yaml
   │  │  │  │  ├─ ffigen_exts.yaml
   │  │  │  │  ├─ java
   │  │  │  │  │  ├─ build.gradle.kts
   │  │  │  │  │  ├─ gradle
   │  │  │  │  │  │  ├─ libs.versions.toml
   │  │  │  │  │  │  └─ wrapper
   │  │  │  │  │  │     ├─ gradle-wrapper.jar
   │  │  │  │  │  │     └─ gradle-wrapper.properties
   │  │  │  │  │  ├─ gradlew
   │  │  │  │  │  ├─ gradlew.bat
   │  │  │  │  │  ├─ README.md
   │  │  │  │  │  ├─ settings.gradle.kts
   │  │  │  │  │  └─ src
   │  │  │  │  │     └─ main
   │  │  │  │  │        └─ java
   │  │  │  │  │           └─ com
   │  │  │  │  │              └─ github
   │  │  │  │  │                 └─ dart_lang
   │  │  │  │  │                    └─ jni
   │  │  │  │  │                       ├─ JniUtils.java
   │  │  │  │  │                       ├─ PortCleaner.java
   │  │  │  │  │                       ├─ PortContinuation.java
   │  │  │  │  │                       └─ PortProxyBuilder.java
   │  │  │  │  ├─ lib
   │  │  │  │  │  ├─ jni.dart
   │  │  │  │  │  ├─ jni_symbols.yaml
   │  │  │  │  │  ├─ src
   │  │  │  │  │  │  ├─ accessors.dart
   │  │  │  │  │  │  ├─ build_util
   │  │  │  │  │  │  │  └─ build_util.dart
   │  │  │  │  │  │  ├─ converter.dart
   │  │  │  │  │  │  ├─ core_bindings.dart
   │  │  │  │  │  │  ├─ errors.dart
   │  │  │  │  │  │  ├─ jarray.dart
   │  │  │  │  │  │  ├─ jclass.dart
   │  │  │  │  │  │  ├─ jimplementer.dart
   │  │  │  │  │  │  ├─ jni.dart
   │  │  │  │  │  │  ├─ jobject.dart
   │  │  │  │  │  │  ├─ jprimitives.dart
   │  │  │  │  │  │  ├─ jreference.dart
   │  │  │  │  │  │  ├─ jvalues.dart
   │  │  │  │  │  │  ├─ kotlin.dart
   │  │  │  │  │  │  ├─ lang
   │  │  │  │  │  │  │  ├─ jboolean.dart
   │  │  │  │  │  │  │  ├─ jbyte.dart
   │  │  │  │  │  │  │  ├─ jcharacter.dart
   │  │  │  │  │  │  │  ├─ jdouble.dart
   │  │  │  │  │  │  │  ├─ jfloat.dart
   │  │  │  │  │  │  │  ├─ jinteger.dart
   │  │  │  │  │  │  │  ├─ jlong.dart
   │  │  │  │  │  │  │  ├─ jnumber.dart
   │  │  │  │  │  │  │  ├─ jshort.dart
   │  │  │  │  │  │  │  ├─ jstring.dart
   │  │  │  │  │  │  │  └─ lang.dart
   │  │  │  │  │  │  ├─ method_invocation.dart
   │  │  │  │  │  │  ├─ nio
   │  │  │  │  │  │  │  ├─ jbuffer.dart
   │  │  │  │  │  │  │  ├─ jbyte_buffer.dart
   │  │  │  │  │  │  │  └─ nio.dart
   │  │  │  │  │  │  ├─ primitive_jarrays.dart
   │  │  │  │  │  │  ├─ third_party
   │  │  │  │  │  │  │  ├─ generated_bindings.dart
   │  │  │  │  │  │  │  ├─ global_env_extensions.dart
   │  │  │  │  │  │  │  └─ jni_bindings_generated.dart
   │  │  │  │  │  │  ├─ types.dart
   │  │  │  │  │  │  ├─ util
   │  │  │  │  │  │  │  ├─ jiterator.dart
   │  │  │  │  │  │  │  ├─ jlist.dart
   │  │  │  │  │  │  │  ├─ jmap.dart
   │  │  │  │  │  │  │  ├─ jset.dart
   │  │  │  │  │  │  │  └─ util.dart
   │  │  │  │  │  │  └─ version_check.dart
   │  │  │  │  │  └─ _internal.dart
   │  │  │  │  ├─ LICENSE
   │  │  │  │  ├─ linux
   │  │  │  │  │  └─ CMakeLists.txt
   │  │  │  │  ├─ pubspec.yaml
   │  │  │  │  ├─ README.md
   │  │  │  │  ├─ src
   │  │  │  │  │  ├─ CMakeLists.txt
   │  │  │  │  │  ├─ dartjni.c
   │  │  │  │  │  ├─ dartjni.h
   │  │  │  │  │  ├─ include
   │  │  │  │  │  │  ├─ analyze_snapshot_api.h
   │  │  │  │  │  │  ├─ bin
   │  │  │  │  │  │  │  ├─ dart_io_api.h
   │  │  │  │  │  │  │  └─ native_assets_api.h
   │  │  │  │  │  │  ├─ BUILD.gn
   │  │  │  │  │  │  ├─ dart_api.h
   │  │  │  │  │  │  ├─ dart_api_dl.c
   │  │  │  │  │  │  ├─ dart_api_dl.h
   │  │  │  │  │  │  ├─ dart_embedder_api.h
   │  │  │  │  │  │  ├─ dart_native_api.h
   │  │  │  │  │  │  ├─ dart_tools_api.h
   │  │  │  │  │  │  ├─ dart_version.h
   │  │  │  │  │  │  └─ internal
   │  │  │  │  │  │     └─ dart_api_dl_impl.h
   │  │  │  │  │  ├─ jni_constants.h
   │  │  │  │  │  ├─ README.md
   │  │  │  │  │  └─ third_party
   │  │  │  │  │     ├─ global_jni_env.c
   │  │  │  │  │     └─ global_jni_env.h
   │  │  │  │  ├─ test
   │  │  │  │  │  ├─ boxed_test.dart
   │  │  │  │  │  ├─ converter_test.dart
   │  │  │  │  │  ├─ debug_release_test.dart
   │  │  │  │  │  ├─ exception_test.dart
   │  │  │  │  │  ├─ global_env_test.dart
   │  │  │  │  │  ├─ isolate_test.dart
   │  │  │  │  │  ├─ jarray_test.dart
   │  │  │  │  │  ├─ jbyte_buffer_test.dart
   │  │  │  │  │  ├─ jlist_test.dart
   │  │  │  │  │  ├─ jmap_test.dart
   │  │  │  │  │  ├─ jobject_test.dart
   │  │  │  │  │  ├─ jset_test.dart
   │  │  │  │  │  ├─ jstring_test.dart
   │  │  │  │  │  ├─ load_test.dart
   │  │  │  │  │  ├─ no_such_method_test.dart
   │  │  │  │  │  ├─ test_util
   │  │  │  │  │  │  └─ test_util.dart
   │  │  │  │  │  ├─ version_check
   │  │  │  │  │  │  ├─ fail_major.dart
   │  │  │  │  │  │  ├─ fail_minor.dart
   │  │  │  │  │  │  └─ pass.dart
   │  │  │  │  │  └─ version_check_test.dart
   │  │  │  │  ├─ third_party
   │  │  │  │  │  └─ jni.h
   │  │  │  │  └─ windows
   │  │  │  │     └─ CMakeLists.txt
   │  │  │  ├─ package_info_plus
   │  │  │  │  ├─ android
   │  │  │  │  │  ├─ build.gradle.kts
   │  │  │  │  │  ├─ gradle.properties
   │  │  │  │  │  ├─ settings.gradle.kts
   │  │  │  │  │  └─ src
   │  │  │  │  │     └─ main
   │  │  │  │  │        ├─ AndroidManifest.xml
   │  │  │  │  │        └─ kotlin
   │  │  │  │  │           └─ dev
   │  │  │  │  │              └─ fluttercommunity
   │  │  │  │  │                 └─ plus
   │  │  │  │  │                    └─ packageinfo
   │  │  │  │  │                       └─ PackageInfoPlugin.kt
   │  │  │  │  ├─ CHANGELOG.md
   │  │  │  │  ├─ example
   │  │  │  │  │  ├─ android
   │  │  │  │  │  │  ├─ app
   │  │  │  │  │  │  │  ├─ build.gradle.kts
   │  │  │  │  │  │  │  └─ src
   │  │  │  │  │  │  │     ├─ androidTest
   │  │  │  │  │  │  │     │  └─ java
   │  │  │  │  │  │  │     │     └─ io
   │  │  │  │  │  │  │     │        └─ flutter
   │  │  │  │  │  │  │     │           └─ plugins
   │  │  │  │  │  │  │     │              └─ packageinfoexample
   │  │  │  │  │  │  │     │                 ├─ EmbedderV1ActivityTest.java
   │  │  │  │  │  │  │     │                 └─ MainActivityTest.java
   │  │  │  │  │  │  │     └─ main
   │  │  │  │  │  │  │        ├─ AndroidManifest.xml
   │  │  │  │  │  │  │        ├─ java
   │  │  │  │  │  │  │        │  └─ io
   │  │  │  │  │  │  │        │     └─ flutter
   │  │  │  │  │  │  │        │        └─ plugins
   │  │  │  │  │  │  │        └─ res
   │  │  │  │  │  │  │           ├─ mipmap-hdpi
   │  │  │  │  │  │  │           │  └─ ic_launcher.png
   │  │  │  │  │  │  │           ├─ mipmap-mdpi
   │  │  │  │  │  │  │           │  └─ ic_launcher.png
   │  │  │  │  │  │  │           ├─ mipmap-xhdpi
   │  │  │  │  │  │  │           │  └─ ic_launcher.png
   │  │  │  │  │  │  │           ├─ mipmap-xxhdpi
   │  │  │  │  │  │  │           │  └─ ic_launcher.png
   │  │  │  │  │  │  │           └─ mipmap-xxxhdpi
   │  │  │  │  │  │  │              └─ ic_launcher.png
   │  │  │  │  │  │  ├─ build.gradle.kts
   │  │  │  │  │  │  ├─ gradle
   │  │  │  │  │  │  │  └─ wrapper
   │  │  │  │  │  │  │     └─ gradle-wrapper.properties
   │  │  │  │  │  │  ├─ gradle.properties
   │  │  │  │  │  │  └─ settings.gradle.kts
   │  │  │  │  │  ├─ build.yaml
   │  │  │  │  │  ├─ integration_test
   │  │  │  │  │  │  ├─ driver.dart
   │  │  │  │  │  │  ├─ package_info_plus_test.dart
   │  │  │  │  │  │  ├─ package_info_plus_web_test.dart
   │  │  │  │  │  │  └─ package_info_plus_web_test.mocks.dart
   │  │  │  │  │  ├─ ios
   │  │  │  │  │  │  ├─ Flutter
   │  │  │  │  │  │  │  ├─ AppFrameworkInfo.plist
   │  │  │  │  │  │  │  ├─ Debug.xcconfig
   │  │  │  │  │  │  │  └─ Release.xcconfig
   │  │  │  │  │  │  ├─ Runner
   │  │  │  │  │  │  │  ├─ AppDelegate.swift
   │  │  │  │  │  │  │  ├─ Assets.xcassets
   │  │  │  │  │  │  │  │  ├─ AppIcon.appiconset
   │  │  │  │  │  │  │  │  │  ├─ Contents.json
   │  │  │  │  │  │  │  │  │  ├─ Icon-App-1024x1024@1x.png
   │  │  │  │  │  │  │  │  │  ├─ Icon-App-20x20@1x.png
   │  │  │  │  │  │  │  │  │  ├─ Icon-App-20x20@2x.png
   │  │  │  │  │  │  │  │  │  ├─ Icon-App-20x20@3x.png
   │  │  │  │  │  │  │  │  │  ├─ Icon-App-29x29@1x.png
   │  │  │  │  │  │  │  │  │  ├─ Icon-App-29x29@2x.png
   │  │  │  │  │  │  │  │  │  ├─ Icon-App-29x29@3x.png
   │  │  │  │  │  │  │  │  │  ├─ Icon-App-40x40@1x.png
   │  │  │  │  │  │  │  │  │  ├─ Icon-App-40x40@2x.png
   │  │  │  │  │  │  │  │  │  ├─ Icon-App-40x40@3x.png
   │  │  │  │  │  │  │  │  │  ├─ Icon-App-60x60@2x.png
   │  │  │  │  │  │  │  │  │  ├─ Icon-App-60x60@3x.png
   │  │  │  │  │  │  │  │  │  ├─ Icon-App-76x76@1x.png
   │  │  │  │  │  │  │  │  │  ├─ Icon-App-76x76@2x.png
   │  │  │  │  │  │  │  │  │  └─ Icon-App-83.5x83.5@2x.png
   │  │  │  │  │  │  │  │  └─ LaunchImage.imageset
   │  │  │  │  │  │  │  │     ├─ Contents.json
   │  │  │  │  │  │  │  │     ├─ LaunchImage.png
   │  │  │  │  │  │  │  │     ├─ LaunchImage@2x.png
   │  │  │  │  │  │  │  │     ├─ LaunchImage@3x.png
   │  │  │  │  │  │  │  │     └─ README.md
   │  │  │  │  │  │  │  ├─ Base.lproj
   │  │  │  │  │  │  │  │  ├─ LaunchScreen.storyboard
   │  │  │  │  │  │  │  │  └─ Main.storyboard
   │  │  │  │  │  │  │  ├─ Info.plist
   │  │  │  │  │  │  │  └─ Runner-Bridging-Header.h
   │  │  │  │  │  │  ├─ Runner.xcodeproj
   │  │  │  │  │  │  │  ├─ project.pbxproj
   │  │  │  │  │  │  │  ├─ project.xcworkspace
   │  │  │  │  │  │  │  │  ├─ contents.xcworkspacedata
   │  │  │  │  │  │  │  │  └─ xcshareddata
   │  │  │  │  │  │  │  │     ├─ IDEWorkspaceChecks.plist
   │  │  │  │  │  │  │  │     ├─ swiftpm
   │  │  │  │  │  │  │  │     │  └─ configuration
   │  │  │  │  │  │  │  │     └─ WorkspaceSettings.xcsettings
   │  │  │  │  │  │  │  └─ xcshareddata
   │  │  │  │  │  │  │     └─ xcschemes
   │  │  │  │  │  │  │        └─ Runner.xcscheme
   │  │  │  │  │  │  ├─ Runner.xcworkspace
   │  │  │  │  │  │  │  ├─ contents.xcworkspacedata
   │  │  │  │  │  │  │  └─ xcshareddata
   │  │  │  │  │  │  │     ├─ IDEWorkspaceChecks.plist
   │  │  │  │  │  │  │     ├─ swiftpm
   │  │  │  │  │  │  │     │  └─ configuration
   │  │  │  │  │  │  │     └─ WorkspaceSettings.xcsettings
   │  │  │  │  │  │  └─ RunnerTests
   │  │  │  │  │  │     └─ RunnerTests.swift
   │  │  │  │  │  ├─ lib
   │  │  │  │  │  │  └─ main.dart
   │  │  │  │  │  ├─ linux
   │  │  │  │  │  │  ├─ CMakeLists.txt
   │  │  │  │  │  │  ├─ flutter
   │  │  │  │  │  │  │  └─ CMakeLists.txt
   │  │  │  │  │  │  ├─ main.cc
   │  │  │  │  │  │  ├─ my_application.cc
   │  │  │  │  │  │  └─ my_application.h
   │  │  │  │  │  ├─ macos
   │  │  │  │  │  │  ├─ Flutter
   │  │  │  │  │  │  │  ├─ Flutter-Debug.xcconfig
   │  │  │  │  │  │  │  └─ Flutter-Release.xcconfig
   │  │  │  │  │  │  ├─ Runner
   │  │  │  │  │  │  │  ├─ AppDelegate.swift
   │  │  │  │  │  │  │  ├─ Assets.xcassets
   │  │  │  │  │  │  │  │  └─ AppIcon.appiconset
   │  │  │  │  │  │  │  │     ├─ app_icon_1024.png
   │  │  │  │  │  │  │  │     ├─ app_icon_128.png
   │  │  │  │  │  │  │  │     ├─ app_icon_16.png
   │  │  │  │  │  │  │  │     ├─ app_icon_256.png
   │  │  │  │  │  │  │  │     ├─ app_icon_32.png
   │  │  │  │  │  │  │  │     ├─ app_icon_512.png
   │  │  │  │  │  │  │  │     ├─ app_icon_64.png
   │  │  │  │  │  │  │  │     └─ Contents.json
   │  │  │  │  │  │  │  ├─ Base.lproj
   │  │  │  │  │  │  │  │  └─ MainMenu.xib
   │  │  │  │  │  │  │  ├─ Configs
   │  │  │  │  │  │  │  │  ├─ AppInfo.xcconfig
   │  │  │  │  │  │  │  │  ├─ Debug.xcconfig
   │  │  │  │  │  │  │  │  ├─ Release.xcconfig
   │  │  │  │  │  │  │  │  └─ Warnings.xcconfig
   │  │  │  │  │  │  │  ├─ DebugProfile.entitlements
   │  │  │  │  │  │  │  ├─ Info.plist
   │  │  │  │  │  │  │  ├─ MainFlutterWindow.swift
   │  │  │  │  │  │  │  └─ Release.entitlements
   │  │  │  │  │  │  ├─ Runner.xcodeproj
   │  │  │  │  │  │  │  ├─ project.pbxproj
   │  │  │  │  │  │  │  ├─ project.xcworkspace
   │  │  │  │  │  │  │  │  └─ xcshareddata
   │  │  │  │  │  │  │  │     ├─ IDEWorkspaceChecks.plist
   │  │  │  │  │  │  │  │     └─ swiftpm
   │  │  │  │  │  │  │  │        └─ configuration
   │  │  │  │  │  │  │  └─ xcshareddata
   │  │  │  │  │  │  │     └─ xcschemes
   │  │  │  │  │  │  │        └─ Runner.xcscheme
   │  │  │  │  │  │  ├─ Runner.xcworkspace
   │  │  │  │  │  │  │  ├─ contents.xcworkspacedata
   │  │  │  │  │  │  │  └─ xcshareddata
   │  │  │  │  │  │  │     ├─ IDEWorkspaceChecks.plist
   │  │  │  │  │  │  │     └─ swiftpm
   │  │  │  │  │  │  │        └─ configuration
   │  │  │  │  │  │  └─ RunnerTests
   │  │  │  │  │  │     └─ RunnerTests.swift
   │  │  │  │  │  ├─ pubspec.yaml
   │  │  │  │  │  ├─ README.md
   │  │  │  │  │  ├─ test
   │  │  │  │  │  ├─ web
   │  │  │  │  │  │  ├─ favicon.png
   │  │  │  │  │  │  ├─ icons
   │  │  │  │  │  │  │  ├─ Icon-192.png
   │  │  │  │  │  │  │  ├─ Icon-512.png
   │  │  │  │  │  │  │  ├─ Icon-maskable-192.png
   │  │  │  │  │  │  │  └─ Icon-maskable-512.png
   │  │  │  │  │  │  ├─ index.html
   │  │  │  │  │  │  └─ manifest.json
   │  │  │  │  │  └─ windows
   │  │  │  │  │     ├─ CMakeLists.txt
   │  │  │  │  │     ├─ flutter
   │  │  │  │  │     │  └─ CMakeLists.txt
   │  │  │  │  │     └─ runner
   │  │  │  │  │        ├─ CMakeLists.txt
   │  │  │  │  │        ├─ flutter_window.cpp
   │  │  │  │  │        ├─ flutter_window.h
   │  │  │  │  │        ├─ main.cpp
   │  │  │  │  │        ├─ resource.h
   │  │  │  │  │        ├─ resources
   │  │  │  │  │        │  └─ app_icon.ico
   │  │  │  │  │        ├─ runner.exe.manifest
   │  │  │  │  │        ├─ Runner.rc
   │  │  │  │  │        ├─ utils.cpp
   │  │  │  │  │        ├─ utils.h
   │  │  │  │  │        ├─ win32_window.cpp
   │  │  │  │  │        └─ win32_window.h
   │  │  │  │  ├─ ios
   │  │  │  │  │  ├─ package_info_plus
   │  │  │  │  │  │  ├─ Package.swift
   │  │  │  │  │  │  └─ Sources
   │  │  │  │  │  │     └─ package_info_plus
   │  │  │  │  │  │        ├─ FPPPackageInfoPlusPlugin.m
   │  │  │  │  │  │        ├─ include
   │  │  │  │  │  │        │  └─ package_info_plus
   │  │  │  │  │  │        │     └─ FPPPackageInfoPlusPlugin.h
   │  │  │  │  │  │        └─ PrivacyInfo.xcprivacy
   │  │  │  │  │  └─ package_info_plus.podspec
   │  │  │  │  ├─ lib
   │  │  │  │  │  ├─ package_info_plus.dart
   │  │  │  │  │  └─ src
   │  │  │  │  │     ├─ file_attribute.dart
   │  │  │  │  │     ├─ file_version_info.dart
   │  │  │  │  │     ├─ package_info_plus_linux.dart
   │  │  │  │  │     ├─ package_info_plus_macos.dart
   │  │  │  │  │     ├─ package_info_plus_web.dart
   │  │  │  │  │     └─ package_info_plus_windows.dart
   │  │  │  │  ├─ LICENSE
   │  │  │  │  ├─ macos
   │  │  │  │  │  ├─ package_info_plus
   │  │  │  │  │  │  ├─ Package.swift
   │  │  │  │  │  │  └─ Sources
   │  │  │  │  │  │     └─ package_info_plus
   │  │  │  │  │  │        ├─ FPPPackageInfoPlusPlugin.m
   │  │  │  │  │  │        ├─ include
   │  │  │  │  │  │        │  └─ package_info_plus
   │  │  │  │  │  │        │     └─ FPPPackageInfoPlusPlugin.h
   │  │  │  │  │  │        └─ PrivacyInfo.xcprivacy
   │  │  │  │  │  └─ package_info_plus.podspec
   │  │  │  │  ├─ pubspec.yaml
   │  │  │  │  ├─ README.md
   │  │  │  │  └─ test
   │  │  │  │     ├─ package_info_plus_linux_test.dart
   │  │  │  │     ├─ package_info_plus_windows_test.dart
   │  │  │  │     └─ package_info_test.dart
   │  │  │  ├─ path_provider_windows
   │  │  │  │  ├─ AUTHORS
   │  │  │  │  ├─ CHANGELOG.md
   │  │  │  │  ├─ example
   │  │  │  │  │  ├─ integration_test
   │  │  │  │  │  │  └─ path_provider_test.dart
   │  │  │  │  │  ├─ lib
   │  │  │  │  │  │  └─ main.dart
   │  │  │  │  │  ├─ pubspec.yaml
   │  │  │  │  │  ├─ README.md
   │  │  │  │  │  ├─ test_driver
   │  │  │  │  │  │  └─ integration_test.dart
   │  │  │  │  │  └─ windows
   │  │  │  │  │     ├─ CMakeLists.txt
   │  │  │  │  │     ├─ flutter
   │  │  │  │  │     │  ├─ CMakeLists.txt
   │  │  │  │  │     │  └─ generated_plugins.cmake
   │  │  │  │  │     └─ runner
   │  │  │  │  │        ├─ CMakeLists.txt
   │  │  │  │  │        ├─ flutter_window.cpp
   │  │  │  │  │        ├─ flutter_window.h
   │  │  │  │  │        ├─ main.cpp
   │  │  │  │  │        ├─ resource.h
   │  │  │  │  │        ├─ resources
   │  │  │  │  │        │  └─ app_icon.ico
   │  │  │  │  │        ├─ runner.exe.manifest
   │  │  │  │  │        ├─ Runner.rc
   │  │  │  │  │        ├─ run_loop.cpp
   │  │  │  │  │        ├─ run_loop.h
   │  │  │  │  │        ├─ utils.cpp
   │  │  │  │  │        ├─ utils.h
   │  │  │  │  │        ├─ win32_window.cpp
   │  │  │  │  │        └─ win32_window.h
   │  │  │  │  ├─ lib
   │  │  │  │  │  ├─ path_provider_windows.dart
   │  │  │  │  │  └─ src
   │  │  │  │  │     ├─ folders.dart
   │  │  │  │  │     ├─ folders_stub.dart
   │  │  │  │  │     ├─ guid.dart
   │  │  │  │  │     ├─ path_provider_windows_real.dart
   │  │  │  │  │     ├─ path_provider_windows_stub.dart
   │  │  │  │  │     └─ win32_wrappers.dart
   │  │  │  │  ├─ LICENSE
   │  │  │  │  ├─ pubspec.yaml
   │  │  │  │  ├─ README.md
   │  │  │  │  └─ test
   │  │  │  │     ├─ guid_test.dart
   │  │  │  │     └─ path_provider_windows_test.dart
   │  │  │  ├─ screen_retriever_windows
   │  │  │  │  ├─ analysis_options.yaml
   │  │  │  │  ├─ CHANGELOG.md
   │  │  │  │  ├─ LICENSE
   │  │  │  │  ├─ pubspec.yaml
   │  │  │  │  ├─ README.md
   │  │  │  │  └─ windows
   │  │  │  │     ├─ CMakeLists.txt
   │  │  │  │     ├─ include
   │  │  │  │     │  └─ screen_retriever_windows
   │  │  │  │     │     └─ screen_retriever_windows_plugin_c_api.h
   │  │  │  │     ├─ screen_retriever_windows_plugin.cpp
   │  │  │  │     ├─ screen_retriever_windows_plugin.h
   │  │  │  │     ├─ screen_retriever_windows_plugin_c_api.cpp
   │  │  │  │     └─ test
   │  │  │  │        └─ screen_retriever_windows_plugin_test.cpp
   │  │  │  ├─ shared_preferences_windows
   │  │  │  │  ├─ AUTHORS
   │  │  │  │  ├─ CHANGELOG.md
   │  │  │  │  ├─ example
   │  │  │  │  │  ├─ AUTHORS
   │  │  │  │  │  ├─ integration_test
   │  │  │  │  │  │  └─ shared_preferences_test.dart
   │  │  │  │  │  ├─ lib
   │  │  │  │  │  │  └─ main.dart
   │  │  │  │  │  ├─ LICENSE
   │  │  │  │  │  ├─ pubspec.yaml
   │  │  │  │  │  ├─ README.md
   │  │  │  │  │  ├─ test_driver
   │  │  │  │  │  │  └─ integration_test.dart
   │  │  │  │  │  └─ windows
   │  │  │  │  │     ├─ CMakeLists.txt
   │  │  │  │  │     ├─ flutter
   │  │  │  │  │     │  ├─ CMakeLists.txt
   │  │  │  │  │     │  └─ generated_plugins.cmake
   │  │  │  │  │     └─ runner
   │  │  │  │  │        ├─ CMakeLists.txt
   │  │  │  │  │        ├─ flutter_window.cpp
   │  │  │  │  │        ├─ flutter_window.h
   │  │  │  │  │        ├─ main.cpp
   │  │  │  │  │        ├─ resource.h
   │  │  │  │  │        ├─ resources
   │  │  │  │  │        │  └─ app_icon.ico
   │  │  │  │  │        ├─ runner.exe.manifest
   │  │  │  │  │        ├─ Runner.rc
   │  │  │  │  │        ├─ run_loop.cpp
   │  │  │  │  │        ├─ run_loop.h
   │  │  │  │  │        ├─ utils.cpp
   │  │  │  │  │        ├─ utils.h
   │  │  │  │  │        ├─ win32_window.cpp
   │  │  │  │  │        └─ win32_window.h
   │  │  │  │  ├─ lib
   │  │  │  │  │  └─ shared_preferences_windows.dart
   │  │  │  │  ├─ LICENSE
   │  │  │  │  ├─ pubspec.yaml
   │  │  │  │  ├─ README.md
   │  │  │  │  └─ test
   │  │  │  │     ├─ fake_path_provider_windows.dart
   │  │  │  │     ├─ legacy_shared_preferences_windows_test.dart
   │  │  │  │     └─ shared_preferences_windows_async_test.dart
   │  │  │  ├─ url_launcher_windows
   │  │  │  │  ├─ AUTHORS
   │  │  │  │  ├─ CHANGELOG.md
   │  │  │  │  ├─ example
   │  │  │  │  │  ├─ integration_test
   │  │  │  │  │  │  └─ url_launcher_test.dart
   │  │  │  │  │  ├─ lib
   │  │  │  │  │  │  └─ main.dart
   │  │  │  │  │  ├─ pubspec.yaml
   │  │  │  │  │  ├─ README.md
   │  │  │  │  │  ├─ test_driver
   │  │  │  │  │  │  └─ integration_test.dart
   │  │  │  │  │  └─ windows
   │  │  │  │  │     ├─ CMakeLists.txt
   │  │  │  │  │     ├─ flutter
   │  │  │  │  │     │  └─ CMakeLists.txt
   │  │  │  │  │     └─ runner
   │  │  │  │  │        ├─ CMakeLists.txt
   │  │  │  │  │        ├─ flutter_window.cpp
   │  │  │  │  │        ├─ flutter_window.h
   │  │  │  │  │        ├─ main.cpp
   │  │  │  │  │        ├─ resource.h
   │  │  │  │  │        ├─ resources
   │  │  │  │  │        │  └─ app_icon.ico
   │  │  │  │  │        ├─ runner.exe.manifest
   │  │  │  │  │        ├─ Runner.rc
   │  │  │  │  │        ├─ run_loop.cpp
   │  │  │  │  │        ├─ run_loop.h
   │  │  │  │  │        ├─ utils.cpp
   │  │  │  │  │        ├─ utils.h
   │  │  │  │  │        ├─ win32_window.cpp
   │  │  │  │  │        └─ win32_window.h
   │  │  │  │  ├─ lib
   │  │  │  │  │  ├─ src
   │  │  │  │  │  │  └─ messages.g.dart
   │  │  │  │  │  └─ url_launcher_windows.dart
   │  │  │  │  ├─ LICENSE
   │  │  │  │  ├─ pigeons
   │  │  │  │  │  ├─ copyright.txt
   │  │  │  │  │  └─ messages.dart
   │  │  │  │  ├─ pubspec.yaml
   │  │  │  │  ├─ README.md
   │  │  │  │  ├─ test
   │  │  │  │  │  └─ url_launcher_windows_test.dart
   │  │  │  │  └─ windows
   │  │  │  │     ├─ CMakeLists.txt
   │  │  │  │     ├─ include
   │  │  │  │     │  └─ url_launcher_windows
   │  │  │  │     │     └─ url_launcher_windows.h
   │  │  │  │     ├─ messages.g.cpp
   │  │  │  │     ├─ messages.g.h
   │  │  │  │     ├─ system_apis.cpp
   │  │  │  │     ├─ system_apis.h
   │  │  │  │     ├─ test
   │  │  │  │     │  └─ url_launcher_windows_test.cpp
   │  │  │  │     ├─ url_launcher_plugin.cpp
   │  │  │  │     ├─ url_launcher_plugin.h
   │  │  │  │     └─ url_launcher_windows.cpp
   │  │  │  ├─ windows_file_picker
   │  │  │  │  ├─ CHANGELOG.md
   │  │  │  │  ├─ example
   │  │  │  │  │  └─ example.dart
   │  │  │  │  ├─ lib
   │  │  │  │  │  ├─ src
   │  │  │  │  │  │  ├─ file_picker_windows.dart
   │  │  │  │  │  │  ├─ file_picker_windows_ffi_types.dart
   │  │  │  │  │  │  ├─ file_picker_windows_options.dart
   │  │  │  │  │  │  ├─ open_save_file_args.dart
   │  │  │  │  │  │  └─ windows_platform_file.dart
   │  │  │  │  │  └─ windows_file_picker.dart
   │  │  │  │  ├─ LICENSE
   │  │  │  │  ├─ pubspec.yaml
   │  │  │  │  ├─ README.md
   │  │  │  │  └─ test
   │  │  │  │     └─ file_picker_windows_test.dart
   │  │  │  └─ window_manager
   │  │  │     ├─ analysis_options.yaml
   │  │  │     ├─ CHANGELOG.md
   │  │  │     ├─ dart_dependency_validator.yaml
   │  │  │     ├─ example
   │  │  │     │  ├─ analysis_options.yaml
   │  │  │     │  ├─ images
   │  │  │     │  │  ├─ tray_icon.ico
   │  │  │     │  │  ├─ tray_icon.png
   │  │  │     │  │  ├─ tray_icon_original.ico
   │  │  │     │  │  └─ tray_icon_original.png
   │  │  │     │  ├─ integration_test
   │  │  │     │  │  └─ window_manager_test.dart
   │  │  │     │  ├─ lib
   │  │  │     │  │  ├─ main.dart
   │  │  │     │  │  ├─ pages
   │  │  │     │  │  │  └─ home.dart
   │  │  │     │  │  └─ utils
   │  │  │     │  │     └─ config.dart
   │  │  │     │  ├─ linux
   │  │  │     │  │  ├─ CMakeLists.txt
   │  │  │     │  │  ├─ flutter
   │  │  │     │  │  │  ├─ CMakeLists.txt
   │  │  │     │  │  │  ├─ generated_plugins.cmake
   │  │  │     │  │  │  ├─ generated_plugin_registrant.cc
   │  │  │     │  │  │  └─ generated_plugin_registrant.h
   │  │  │     │  │  ├─ main.cc
   │  │  │     │  │  ├─ my_application.cc
   │  │  │     │  │  └─ my_application.h
   │  │  │     │  ├─ macos
   │  │  │     │  │  ├─ Flutter
   │  │  │     │  │  │  ├─ Flutter-Debug.xcconfig
   │  │  │     │  │  │  ├─ Flutter-Release.xcconfig
   │  │  │     │  │  │  └─ GeneratedPluginRegistrant.swift
   │  │  │     │  │  ├─ Runner
   │  │  │     │  │  │  ├─ AppDelegate.swift
   │  │  │     │  │  │  ├─ Assets.xcassets
   │  │  │     │  │  │  │  └─ AppIcon.appiconset
   │  │  │     │  │  │  │     ├─ app_icon_1024.png
   │  │  │     │  │  │  │     ├─ app_icon_128.png
   │  │  │     │  │  │  │     ├─ app_icon_16.png
   │  │  │     │  │  │  │     ├─ app_icon_256.png
   │  │  │     │  │  │  │     ├─ app_icon_32.png
   │  │  │     │  │  │  │     ├─ app_icon_512.png
   │  │  │     │  │  │  │     ├─ app_icon_64.png
   │  │  │     │  │  │  │     └─ Contents.json
   │  │  │     │  │  │  ├─ Base.lproj
   │  │  │     │  │  │  │  └─ MainMenu.xib
   │  │  │     │  │  │  ├─ Configs
   │  │  │     │  │  │  │  ├─ AppInfo.xcconfig
   │  │  │     │  │  │  │  ├─ Debug.xcconfig
   │  │  │     │  │  │  │  ├─ Release.xcconfig
   │  │  │     │  │  │  │  └─ Warnings.xcconfig
   │  │  │     │  │  │  ├─ DebugProfile.entitlements
   │  │  │     │  │  │  ├─ Info.plist
   │  │  │     │  │  │  ├─ MainFlutterWindow.swift
   │  │  │     │  │  │  └─ Release.entitlements
   │  │  │     │  │  ├─ Runner.xcodeproj
   │  │  │     │  │  │  ├─ project.pbxproj
   │  │  │     │  │  │  ├─ project.xcworkspace
   │  │  │     │  │  │  │  └─ xcshareddata
   │  │  │     │  │  │  │     ├─ IDEWorkspaceChecks.plist
   │  │  │     │  │  │  │     └─ swiftpm
   │  │  │     │  │  │  │        └─ configuration
   │  │  │     │  │  │  └─ xcshareddata
   │  │  │     │  │  │     └─ xcschemes
   │  │  │     │  │  │        └─ Runner.xcscheme
   │  │  │     │  │  ├─ Runner.xcworkspace
   │  │  │     │  │  │  ├─ contents.xcworkspacedata
   │  │  │     │  │  │  └─ xcshareddata
   │  │  │     │  │  │     ├─ IDEWorkspaceChecks.plist
   │  │  │     │  │  │     └─ swiftpm
   │  │  │     │  │  │        └─ configuration
   │  │  │     │  │  └─ RunnerTests
   │  │  │     │  │     └─ RunnerTests.swift
   │  │  │     │  ├─ pubspec.yaml
   │  │  │     │  ├─ README.md
   │  │  │     │  ├─ test
   │  │  │     │  │  └─ widget_test.dart
   │  │  │     │  └─ windows
   │  │  │     │     ├─ CMakeLists.txt
   │  │  │     │     ├─ flutter
   │  │  │     │     │  ├─ CMakeLists.txt
   │  │  │     │     │  ├─ generated_plugins.cmake
   │  │  │     │     │  ├─ generated_plugin_registrant.cc
   │  │  │     │     │  └─ generated_plugin_registrant.h
   │  │  │     │     └─ runner
   │  │  │     │        ├─ CMakeLists.txt
   │  │  │     │        ├─ flutter_window.cpp
   │  │  │     │        ├─ flutter_window.h
   │  │  │     │        ├─ main.cpp
   │  │  │     │        ├─ resource.h
   │  │  │     │        ├─ resources
   │  │  │     │        │  └─ app_icon.ico
   │  │  │     │        ├─ runner.exe.manifest
   │  │  │     │        ├─ Runner.rc
   │  │  │     │        ├─ utils.cpp
   │  │  │     │        ├─ utils.h
   │  │  │     │        ├─ win32_window.cpp
   │  │  │     │        └─ win32_window.h
   │  │  │     ├─ lib
   │  │  │     │  ├─ src
   │  │  │     │  │  ├─ resize_edge.dart
   │  │  │     │  │  ├─ title_bar_style.dart
   │  │  │     │  │  ├─ utils
   │  │  │     │  │  │  └─ calc_window_position.dart
   │  │  │     │  │  ├─ widgets
   │  │  │     │  │  │  ├─ drag_to_move_area.dart
   │  │  │     │  │  │  ├─ drag_to_resize_area.dart
   │  │  │     │  │  │  ├─ virtual_window_frame.dart
   │  │  │     │  │  │  ├─ window_caption.dart
   │  │  │     │  │  │  └─ window_caption_button.dart
   │  │  │     │  │  ├─ window_listener.dart
   │  │  │     │  │  ├─ window_manager.dart
   │  │  │     │  │  └─ window_options.dart
   │  │  │     │  └─ window_manager.dart
   │  │  │     ├─ LICENSE
   │  │  │     ├─ linux
   │  │  │     │  ├─ CMakeLists.txt
   │  │  │     │  ├─ include
   │  │  │     │  │  └─ window_manager
   │  │  │     │  │     └─ window_manager_plugin.h
   │  │  │     │  └─ window_manager_plugin.cc
   │  │  │     ├─ macos
   │  │  │     │  ├─ window_manager
   │  │  │     │  │  ├─ Package.swift
   │  │  │     │  │  └─ Sources
   │  │  │     │  │     └─ window_manager
   │  │  │     │  │        ├─ WindowManager.swift
   │  │  │     │  │        └─ WindowManagerPlugin.swift
   │  │  │     │  └─ window_manager.podspec
   │  │  │     ├─ pubspec.yaml
   │  │  │     ├─ README-ZH.md
   │  │  │     ├─ README.md
   │  │  │     ├─ test
   │  │  │     │  └─ window_manager_test.dart
   │  │  │     └─ windows
   │  │  │        ├─ CMakeLists.txt
   │  │  │        ├─ include
   │  │  │        │  └─ window_manager
   │  │  │        │     └─ window_manager_plugin.h
   │  │  │        ├─ window_manager.cpp
   │  │  │        └─ window_manager_plugin.cpp
   │  │  ├─ cpp_client_wrapper
   │  │  │  ├─ binary_messenger_impl.h
   │  │  │  ├─ byte_buffer_streams.h
   │  │  │  ├─ core_implementations.cc
   │  │  │  ├─ engine_method_result.cc
   │  │  │  ├─ flutter_engine.cc
   │  │  │  ├─ flutter_view_controller.cc
   │  │  │  ├─ include
   │  │  │  │  └─ flutter
   │  │  │  │     ├─ basic_message_channel.h
   │  │  │  │     ├─ binary_messenger.h
   │  │  │  │     ├─ byte_streams.h
   │  │  │  │     ├─ dart_project.h
   │  │  │  │     ├─ encodable_value.h
   │  │  │  │     ├─ engine_method_result.h
   │  │  │  │     ├─ event_channel.h
   │  │  │  │     ├─ event_sink.h
   │  │  │  │     ├─ event_stream_handler.h
   │  │  │  │     ├─ event_stream_handler_functions.h
   │  │  │  │     ├─ flutter_engine.h
   │  │  │  │     ├─ flutter_view.h
   │  │  │  │     ├─ flutter_view_controller.h
   │  │  │  │     ├─ message_codec.h
   │  │  │  │     ├─ method_call.h
   │  │  │  │     ├─ method_channel.h
   │  │  │  │     ├─ method_codec.h
   │  │  │  │     ├─ method_result.h
   │  │  │  │     ├─ method_result_functions.h
   │  │  │  │     ├─ plugin_registrar.h
   │  │  │  │     ├─ plugin_registrar_windows.h
   │  │  │  │     ├─ plugin_registry.h
   │  │  │  │     ├─ standard_codec_serializer.h
   │  │  │  │     ├─ standard_message_codec.h
   │  │  │  │     ├─ standard_method_codec.h
   │  │  │  │     └─ texture_registrar.h
   │  │  │  ├─ plugin_registrar.cc
   │  │  │  ├─ readme
   │  │  │  ├─ standard_codec.cc
   │  │  │  └─ texture_registrar_impl.h
   │  │  ├─ flutter_export.h
   │  │  ├─ flutter_messenger.h
   │  │  ├─ flutter_plugin_registrar.h
   │  │  ├─ flutter_texture_registrar.h
   │  │  ├─ flutter_windows.dll
   │  │  ├─ flutter_windows.dll.exp
   │  │  ├─ flutter_windows.dll.lib
   │  │  ├─ flutter_windows.dll.pdb
   │  │  ├─ flutter_windows.h
   │  │  ├─ generated_config.cmake
   │  │  └─ icudtl.dat
   │  ├─ generated_plugins.cmake
   │  ├─ generated_plugin_registrant.cc
   │  └─ generated_plugin_registrant.h
   └─ runner
      ├─ CMakeLists.txt
      ├─ flutter_window.cpp
      ├─ flutter_window.h
      ├─ main.cpp
      ├─ resource.h
      ├─ resources
      │  └─ app_icon.ico
      ├─ runner.exe.manifest
      ├─ Runner.rc
      ├─ utils.cpp
      ├─ utils.h
      ├─ win32_window.cpp
      └─ win32_window.h

```