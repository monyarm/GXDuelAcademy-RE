#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelCard.h"

u16 TestCardFlagAt(u32 location, u32 flag);
s32 ConditionChaosSorcerer(struct CardEffectArgs *args, u32 a1) {
    s32 v0;
    if (!TestCardFlagAt(args->location, CARD_FLAG_CANNOT_ATTACK)) {
        v0 = (u16)ConditionOncePerTurn(args, a1);
    } else {
        v0 = 0;
    }
    return v0;
}
