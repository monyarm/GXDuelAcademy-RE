#include "global.h"
#include "game/duel.h"
#include "game/ritual.h"
#include "structs/Duelist.h"

s32 FindRitualEntry(u16 card);
s32 CountEmptyFieldSlots(u32 player);
RitualCheck16 CheckRitualTributes(u32 location, u8 *list, s32 count, u16 check_excess);

/* the card at `location` with the listed Tributes */
RitualCheck32 CheckRitualSummon(u32 player, u8 location, u8 *list, s32 count, u16 check_excess,
                                u16 must_be_exact) {
    s32 record = FindRitualEntry(LOCATION_CARD(location).card);

    if (IS_TOKEN_SLOT(LOCATION_SLOT(location)) || record < 0) return RITUAL_NO_RITUAL_MONSTER;
    if (CountEmptyFieldSlots(player) == 0) {
        s32 frees = 0;
        s32 i;

        for (i = 0; i < count && !frees; i++) {
            if (PLACE_ZONE(LOCATION_CARD(list[i]).zone) == ZONE_MONSTER) frees = 1;
        }
        if (!frees) return RITUAL_NO_FREE_ZONE;
    }
    switch (CheckRitualTributes(location, list, count, check_excess)) {
        case RITUAL_NO_RITUAL_MONSTER:
            return RITUAL_NO_RITUAL_MONSTER;
        case RITUAL_LEVELS_TOO_LOW:
            return RITUAL_LEVELS_TOO_LOW;
        case RITUAL_TOO_MANY_TRIBUTES:
            return RITUAL_TOO_MANY_TRIBUTES;
        case RITUAL_LEVELS_TOO_HIGH:
            if (must_be_exact) return RITUAL_LEVELS_TOO_HIGH;
            break;
        case RITUAL_POSSIBLE:
        case RITUAL_NO_FREE_ZONE:
            break;
    }
    return RITUAL_POSSIBLE;
}
