#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

struct Elem0
{
    s32 field_0;
    u8 _pad0[11012];
};
s32 ConditionMeteorOfDestruction(struct CardEffectArgs *args) {
    struct Elem0 *p0;
    p0 = (struct Elem0 *)&Duelist;
    if ((u32)p0[OPPONENT(args->player)].field_0 > 3000) {
        return 1;
    } else {
        return 0;
    }
}
