
import { world } from "@minecraft/server";

world.beforeEvents.worldInitialize.subscribe(
  ({ blockComponentRegistry }) => {
    blockComponentRegistry.registerCustomComponent(
      "rmstarter:interact",
      {
        onPlayerInteract(event) {
          const { player, block } = event;

          player?.sendMessage(
            `You interacted with ${block.typeId}`
          );
        },

        beforeOnPlayerPlace(event) {
          // Optional: event.cancel = true;
          // Avoid changing the world here.
        },

        onPlace(event) {
          // Optional block placement behavior.
        },

        onPlayerDestroy(event) {
          // Optional block destruction behavior.
        },
      }
    );
  }
);
