#include "global.h"

void DrawTimedDuelTierMap(u16 *map, u16 tier);

/* the titles of the five tiers */
void DrawTimedDuelTierMaps(void) {
    u8 *map = (u8 *)&VRAM + 0x900;
    s32 i;

    for (i = 0; i < 5; i++) {
        DrawTimedDuelTierMap((u16 *)map, i);
        map += 3 * 64;
    }
}
