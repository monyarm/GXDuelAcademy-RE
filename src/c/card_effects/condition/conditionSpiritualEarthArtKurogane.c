#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionCanActivate(struct CardEffectArgs *args);
u16 CardHasAttribute(u32 location, enum Attribute attribute);
u16 CanTributeCard(u32 location, enum TributeFor tribute_for, u32 source);
s32 CountEffectCandidates(u32 player, enum CardId card, u32 location);

/* Spiritual Earth Art - Kurogane: an EARTH monster to Tribute, and one in the Graveyard for it */
s32 ConditionSpiritualEarthArtKurogane(struct CardEffectArgs *args) {
    s32 i;

    if (!ConditionCanActivate(args)) return 0;
    for (i = 0; i < 5; i++) {
        u32 location = DUEL_FIELD->select.field[args->player][i];
        if (location != LOCATION_NONE && CardHasAttribute(location, ATTR_EARTH) &&
            CanTributeCard(location, TRIBUTE_FOR_EFFECT, args->location) &&
            CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                  location) > 0)
            return 1;
    }
    return 0;
}
