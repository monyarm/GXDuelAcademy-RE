#include "global.h"
#include "structs/TextState.h"
#include "game/card.h"
#include "structs/RitualEntry.h"

extern const struct RitualEntry ritual_table[];

/* -1 without one */
s32 FindRitualEntry(u16 card) {
    s32 i;

    for (i = 0; ritual_table[i].monster; i++)
        if (ritual_table[i].monster == card_number_to_id[card]) return i;
    return -1;
}
