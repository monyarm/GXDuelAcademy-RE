#include "global.h"
#include "card_ids.h"
#include "card_types.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/duel.h"

s32 GetFieldSpell(void);
s32 ConditionSendToGraveyard(struct CardEffectArgs *args, u32 target);
u16 CardHasAttribute(u32 location, enum Attribute attribute);

/* The Sanctuary in the Sky is on the field and the hand has a LIGHT monster to discard */
s32 ConditionLightOfJudgment(struct CardEffectArgs *args, u32 target) {
    s32 i;

    if (GetFieldSpell() != CARD_THE_SANCTUARY_IN_THE_SKY) return 0;
    if (!ConditionSendToGraveyard(args, target)) return 0;
    for (i = 0; i < Duelist[args->player].hand_count; i++) {
        u8 location = Duelist[args->player].hand[i];

        if ((u32)LOCATION_U8_CARD(location).race <= TYPE_REPTILE && CardHasAttribute(location, ATTR_LIGHT))
            return 1;
    }
    return 0;
}
