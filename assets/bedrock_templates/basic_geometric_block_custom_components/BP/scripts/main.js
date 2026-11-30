import { world } from "@minecraft/server";

world.beforeEvents.worldInitialize.subscribe(({blockComponentRegistry})=>{
    blockComponentRegistry.registerCustomComponent("rmstarter:interact",{
        onPlayerInteract(event){
            const {player, block, face} = event;
            player?.sendMessage("Item Touched");
        },
        onEntityFallOn(event){
            const {player, }
        },
        beforeOnPlayerPlace,
        onPlace,
        onPlayerDestroy,
        onRandomTick,
        onStepOff,
        onStepOn,
        onTick
        
    });
});