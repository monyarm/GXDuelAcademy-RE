#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"

s32 FindRitualEntry(u16 card);
s32 CountEmptyFieldSlots(u32 player);
u16 CheckRitualTributes(u32 location, u8 *list, s32 count, u16 check_excess);

/* what is missing for a Fusion Summon with the listed materials: 0 nothing, 4 a free zone, 5 the card has no
   materials */
s32 CheckFusionMaterials(u32 player, u8 location, u8 *list, s32 count, u16 check_excess, u16 is_contract) {
    s32 record = FindRitualEntry(LOCATION_CARD(location).card);

    if (IS_TOKEN_SLOT(LOCATION_SLOT(location)) || record < 0) return 5;
    if (CountEmptyFieldSlots(player) == 0) {
        s32 frees = 0;
        s32 i;

        for (i = 0; i < count && !frees; i++) {
            if (PLACE_ZONE(LOCATION_CARD(list[i]).zone) == ZONE_MONSTER) frees = 1;
        }
        if (!frees) return 4;
    }
    switch (CheckRitualTributes(location, list, count, check_excess)) {
        case 5:
            return 5;
        case 1:
            return 1;
        case 3:
            return 3;
        case 2:
            if (is_contract) return 2;
            break;
        case 0:
        case 4:
            break;
    }
    return 0;
}
