#include "global.h"

void DrawTimedDuelTierMap(u16 *map, u16 tier);

void DrawTimedDuelTierMaps(void) {
    u8 *map = BG_MAP_CELL(1, 0, 4);
    s32 i;

    for (i = 0; i < 5; i++) {
        DrawTimedDuelTierMap((u16 *)map, i);
        map += 3 * 64;
    }
}
