#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/SaveData.h"

extern const struct
{
    u32 size;
    u8 tiles[4];
} *const clock_period_icons[];

/* shows the icon of the time of day (3x3 tiles) */
void DrawPeriodIcon(void) {
    u16 *map = (u16 *)((u8 *)&VRAM + 0xE036);
    u16 tile = 0x109;
    u32 row, col;

    LoadDataInWordChuncks((u8 *)&VRAM + 0xA120, clock_period_icons[SaveData.period]->tiles,
                          clock_period_icons[SaveData.period]->size);
    for (row = 0; row <= 2; row++) {
        for (col = 0; col <= 2; col++) {
            *map = tile | 0xD000;
            map++;
            tile = tile + 1;
        }
        map += 32 - 3;
    }
}
