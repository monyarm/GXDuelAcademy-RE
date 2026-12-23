#include "global.h"
#include "structs/TimedDuelScreen.h"

void DrawPuzzleLevelMap(u8 *map, u16 level);

/* the numbers of the five levels shown */
void DrawPuzzleLevelMaps(void) {
    u8 *map = (u8 *)&VRAM + 0x900;
    s32 i;

    for (i = 0; i < 5; i++) {
        DrawPuzzleLevelMap(map, (TimedDuelScreen.first_entry + i) % TimedDuelScreen.entry_count);
        map += 0xC0;
    }
}
