#include "global.h"
#include "structs/CardEffectArgs.h"

void MoveCardToHand(u32, u32, u32);
u16 GetMonsterCardNumber(u32 player, u32 slot);
s32 EffectCut5246(struct CardEffectArgs *args) {
    if (args->target_count == 1 && GetMonsterCardNumber(args->targets[0], 0)) return 0;
    return 0;
}
