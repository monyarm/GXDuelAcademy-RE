#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/Duelist.h"

extern const u16 card_number_to_id[];
void QueueActionParams(enum Action action, u16 a, u16 b);
void DestroyCard(u32 player, u32 location, u16 by);

/* a Pitch-Black Power Stone without any is destroyed */
void RemoveSpellCounters(s32 location, s32 count) {
    s32 counters = LOCATION_CARD(location).spell_counters;

    if (counters == 0) return;
    if (counters > count) {
        counters -= count;
        QueueActionParams(ACTION_SET_SPELL_COUNTERS, location, counters);
    } else {
        QueueActionParam(ACTION_CLEAR_SPELL_COUNTERS, location);
        if (card_number_to_id[LOCATION_CARD(location).card] == CARD_PITCH_BLACK_POWER_STONE)
            DestroyCard(LOCATION_PLAYER(LOCATION_CARD(location).zone), location, location);
    }
}
