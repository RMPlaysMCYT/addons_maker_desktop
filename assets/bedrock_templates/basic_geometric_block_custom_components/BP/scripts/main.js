import { Player, world } from "@minecraft/server";

world.beforeEvents.worldInitialize.subscribe(({blockComponentRegistry})=>{
    blockComponentRegistry.registerCustomComponent("rmstarter:interact",{
        onPlayerInteract(event){
            const {player, block, face} = event;
            player?.sendMessage("Item Touched");
        },
        onEntityFallOn(event){
            const {entity, fallDistance} = event;
            if(entity instanceof Player){
                entity.sendMessage(
                    `You landed in the block :${fallDistance}`
                );
            }
        },
        beforeOnPlayerPlace(event){
            const {player, block} = event;
            player?.sendMessage(`You placed a block of ${block.typeId}`)
        },
        onPlace(event){
        },
        onPlayerDestroy(event){
        },
        onRandomTick(event){
        },
        onStepOff(event){
        },
        onStepOn(event){
        },
        onTick(event){
        },
        
    });
});