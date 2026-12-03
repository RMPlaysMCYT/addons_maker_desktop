
import { world } from "@minecraft/server";

world.beforeEvents.worldInitialize.subscribe(
    ({ blockComponentRegistry }) => {
        blockComponentRegistry.registerCustomComponent(
            "__COMPONENT_ID__",
            {
                // __EVENT_HANDLERS__
            }
        );
    }
);
