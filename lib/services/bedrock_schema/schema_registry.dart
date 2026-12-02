
class BedrockSchemaRegistry {
  static String? find(String filePath) {
    final path = filePath
        .replaceAll('\\', '/')
        .toLowerCase();

    final fileName = path.split('/').last;

    final isBP = path.contains('/bp/') ||
        path.contains('/behavior_packs/');

    final isRP = path.contains('/rp/') ||
        path.contains('/resource_packs/');

    if (isBP) {
      if (path.contains('/blocks/')) {
        return 'behavior/blocks/blocks.json';
      }
      if (path.contains('/items/')) {
        return 'behavior/items/items.json';
      }
      if (path.contains('/entities/')) {
        return 'behavior/entities/entities.json';
      }
    }

    if (isRP) {
      // Block resources
      if (fileName == 'blocks.json') {
        return 'resource/blocks.json';
      }
      if (fileName == 'terrain_texture.json') {
        return 'resource/textures/terrain_texture.json';
      }

      // Item resources
      if (fileName == 'item_texture.json') {
        return 'resource/textures/item_texture.json';
      }
      if (path.contains('/items/')) {
        return 'resource/items/items.json';
      }
      if (path.contains('/attachables/')) {
        return 'resource/attachables/attachables.json';
      }

      // Entity resources
      if (path.contains('/entity/')) {
        return 'resource/entity/entity.json';
      }

      // Geometry used by blocks, items and entities
      if (path.contains('/models/') &&
          fileName.endsWith('.json')) {
        return 'resource/models/entity/model_entity.json';
      }

      // Animations
      if (path.contains('/animation_controllers/')) {
        return 'resource/animation_controllers/animation_controller.json';
      }
      if (path.contains('/animations/')) {
        return 'resource/animations/actor_animation.json';
      }
    }

    return null;
  }
}
