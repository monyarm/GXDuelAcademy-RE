#include "global.h"
#include "game/card.h"
#include "structs/RitualEntry.h"

extern const struct RitualEntry ritual_table[];

/* -1 without one; nothing calls this */
s32 FindRitualEntryOfSpell(u16 card) {
    s32 i;

    for (i = 0; ritual_table[i].ritual_spell; i++)
        if (ritual_table[i].ritual_spell == card_number_to_id[card]) return i;
    return -1;
}
