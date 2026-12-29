#include "global.h"
#include "structs/CardStats.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/duel.h"

u16 CardHasAttribute(u32 location, enum Attribute attribute);
s32 ConditionSendToGraveyard(struct CardEffectArgs *args);

/* a LIGHT monster in the hand can be discarded */
s32 ConditionArchlordZerato(struct CardEffectArgs *args) {
    s32 i;

    if (!ConditionSendToGraveyard(args)) return 0;
    for (i = 0; i < Duelist[args->player].hand_count; i++) {
        u32 location = Duelist[args->player].hand[i];
        if ((u32)LOCATION_CARD(location).race <= TYPE_REPTILE && CardHasAttribute(location, ATTR_LIGHT))
            return 1;
    }
    return 0;
}
