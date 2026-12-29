#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelCard.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
s32 ConditionChaosSorcerer(struct CardEffectArgs *args, u32 target) {
    s32 result;
    if (!TestCardFlagAt(args->location, CARD_FLAG_CANNOT_ATTACK)) {
        result = (u16)ConditionOncePerTurn(args, target);
    } else {
        result = 0;
    }
    return result;
}
