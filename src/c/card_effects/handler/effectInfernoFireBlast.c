#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectInfernoFireBlast(struct CardEffectArgs *args) {
    if (!args->negated && args->target_count == 1 && CallCanTarget(args, args->targets[0])) {
        InflictDamage(OPPONENT(args->player), GetOriginalAtk(args->targets[0]));
        Duelist[args->player].inferno_fire_blast_used = 1;
    }
    return 0;
}
