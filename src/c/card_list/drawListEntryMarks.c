#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/Duelist.h"
#include "game/duel.h"

s32 F_0805AC58(s32 a0, s32 location);
#define MAP ((u16 *)&CardListScreen + 0x400)
u16 TestCardFlag(u32 player, u32 slot, u32 flag);

/* puts the marks of a card of a list, two tiles wide and high, at a place of the map; how many there are */
u16 DrawListEntryMarks(u16 place, u16 location) {
    u16 count = 0;
    s32 i;

    if ((LOCATION_CARD(location).zone & 127) == ZONE_GRAVEYARD && !F_0805AC58(0, location)) {
        for (i = 0; i <= 1; i++) {
            CardListScreen.bg_maps[1][0][place + i] = (i + 0x2DE) | 0xE000;
            CardListScreen.bg_maps[1][0][place + 32 + i] = (i + 0x2E0) | 0xE000;
        }
        place += 2;
        count++;
    }
    if (TestCardFlag(LOCATION_PLAYER(location), LOCATION_SLOT(location), CARD_FLAG_UNK_4)) {
        for (i = 0; i <= 1; i++) {
            CardListScreen.bg_maps[1][0][place + i] = (i + 0x2E2) | 0xE000;
            CardListScreen.bg_maps[1][0][place + 32 + i] = (i + 0x2E4) | 0xE000;
        }
        count++;
    }
    return count;
}
