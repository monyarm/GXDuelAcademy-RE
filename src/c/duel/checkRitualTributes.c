#include "global.h"
#include "game/duel.h"
#include "game/ritual.h"
#include "structs/Duelist.h"

s32 FindRitualEntry(u16 card);
s32 GetMonsterLevelAt(s32 location);

/* only by the Levels; sorts the monsters by them, the highest first */
RitualCheck32 CheckRitualTributes(u8 location, u8 *monsters, s32 count, u16 check_excess) {
    s32 total = 0;
    s32 ritual = FindRitualEntry(LOCATION_CARD(location).card);
    u8 slot = LOCATION_SLOT(location);
    s32 last, sorted, i;

    if (IS_TOKEN_SLOT(slot) || ritual < 0) return RITUAL_NO_RITUAL_MONSTER;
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
        if (check_excess && total >= ritual_table[ritual].level && i < last) return RITUAL_TOO_MANY_TRIBUTES;
    }
    if (total > ritual_table[ritual].level) return RITUAL_LEVELS_TOO_HIGH;
    if (total < ritual_table[ritual].level) return RITUAL_LEVELS_TOO_LOW;
    return RITUAL_POSSIBLE;
}
