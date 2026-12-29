#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionAbsorb(struct CardEffectArgs *args) {
    s32 found = 0;
    s32 i;
    for (i = 0; i < LOCATION_CARD(args->location).linked_by_count; i++) {
        s32 kind;
        u8 location;
        if (found) return 0;
        kind = LINK_KIND(LOCATION_CARD(args->location).linked_by[i]);
        location = LOCATION_CARD(args->location).linked_by[i];
        if (kind == CARD_LINK_ABSORBED && LOCATION_SLOT(LOCATION_CARD(location).zone) == ZONE_SPELL_TRAP)
            found = 1;
    }
    if (found) return 0;
    if (FindEmptySpellTrapZone(args->player) == -1) return 0;
    return (u16)TestCardFlag(LOCATION_PLAYER(args->location), LOCATION_SLOT(args->location),
                             CARD_FLAG_ONCE_PER_TURN_EFFECT);
}
