#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectYamataDragon(struct CardEffectArgs *args) {
    if ((u32)Duelist[args->player].hand_count < 5)
        DrawCards(args->player, 5 - Duelist[args->player].hand_count);
    return 0;
}
