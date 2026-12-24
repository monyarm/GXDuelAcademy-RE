#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/RitualEntry.h"

extern const struct RitualEntry ritual_table[];
s32 FindRitualEntry(u16 card);
s32 GetMonsterLevelAt(s32 location);

/* checks the monsters chosen as Tributes for a Ritual Monster, which it sorts by Level, the highest first:
   0 their Levels are exactly the monster's, 1 less, 2 more, 3 enough without the last of them, 5 no Ritual Monster */
s32 CheckRitualTributes(u8 location, u8 *monsters, s32 count, u16 check_excess) {
    s32 total = 0;
    s32 ritual = FindRitualEntry(LOCATION_CARD(location).card);
    u8 slot = LOCATION_SLOT(location);
    s32 last, sorted, i;

    if (IS_TOKEN_SLOT(slot) || ritual < 0) return 5;
    last = count - 1;
    do {
        sorted = 1;
        for (i = 0; i < last && sorted; i++) {
            if (GetMonsterLevelAt(monsters[i]) < GetMonsterLevelAt(monsters[i + 1])) {
                u8 monster = monsters[i];

                monsters[i] = monsters[i + 1];
                monsters[i + 1] = monster;
                sorted = 0;
            }
        }
    } while (!sorted);
    for (i = 0; i < count; i++) {
        u32 monster = *monsters++;

        GetMonsterLevelAt(monster);
        total += GetMonsterLevelAt(monster);
        if (check_excess && total >= ritual_table[ritual].level && i < last) return 3;
    }
    if (total > ritual_table[ritual].level) return 2;
    if (total < ritual_table[ritual].level) return 1;
    return 0;
}
