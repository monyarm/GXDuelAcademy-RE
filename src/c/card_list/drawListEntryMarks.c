#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/Duelist.h"
#include "game/duel.h"

s32 CanSpecialSummonFromGraveyard(s32 player, s32 location);
#define MAP ((u16 *)CardListScreen.bg_maps[1])
u16 TestCardFlag(u32 player, u32 slot, enum CardFlag flag);

/* puts the marks of a card of a list, two tiles wide and high, at a place of the map; how many there are */
u16 DrawListEntryMarks(u16 place, u16 location) {
    u16 count = 0;
    s32 i;

    if (PLACE_ZONE(LOCATION_CARD(location).zone) == ZONE_GRAVEYARD &&
        !CanSpecialSummonFromGraveyard(0, location)) {
        for (i = 0; i <= 1; i++) {
            CardListScreen.bg_maps[1][0][place + i] = MAP_TILE(i + 0x2DE, 14);
            CardListScreen.bg_maps[1][0][place + 32 + i] = MAP_TILE(i + 0x2E0, 14);
        }
        place += 2;
        count++;
    }
    if (TestCardFlag(LOCATION_PLAYER(location), LOCATION_SLOT(location), CARD_FLAG_UNK_4)) {
        for (i = 0; i <= 1; i++) {
            CardListScreen.bg_maps[1][0][place + i] = MAP_TILE(i + 0x2E2, 14);
            CardListScreen.bg_maps[1][0][place + 32 + i] = MAP_TILE(i + 0x2E4, 14);
        }
        count++;
    }
    return count;
}
