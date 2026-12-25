#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"

/* answers a Spell; two Spell Counters to remove */
s32 ConditionAntiSpell(struct CardEffectArgs *args, struct CardEffectArgs *target) {
    s32 i, counters;

    if (target == NULL) return 0;
    if (CARD_STATS_RACE(card_stats[LOCATION_CARD(target->location).card]) != TYPE_SPELL) return 0;
    counters = 0;
    for (i = 0; i < 10; i++) {
        u32 location = DUEL_FIELD->select.field[args->player][i];

        if (location == LOCATION_NONE || IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) continue;
        counters += LOCATION_U8_CARD(location).spell_counters;
        if (counters > 1) return 1;
    }
    return 0;
}
