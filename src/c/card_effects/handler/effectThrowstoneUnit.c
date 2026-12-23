#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectThrowstoneUnit(struct CardEffectArgs *args) {
    u32 atk;
    if (args->target_count == 4) {
        s32 target = args->targets[3];
        atk = LOCATION_CARD(args->location).atk;
        if (args->targets[2] == args->location) atk = args->targets[1] << 8 | args->targets[0];
        if ((u32)LOCATION_CARD(target).def <= atk) DestroyCard(args->player, target, args->location);
    }
    return 0;
}
