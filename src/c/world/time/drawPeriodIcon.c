#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/SaveData.h"

extern const struct
{
    u32 size;
    u8 tiles[4];
} *const clock_period_icons[];

/* 3x3 tiles */
void DrawPeriodIcon(void) {
    u16 *map = BG_MAP_CELL(28, 27, 0);
    u16 tile = 0x109;
    u32 row, col;

    LoadDataInWordChuncks(BG_TILE_ADDRESS(2, 0x109), clock_period_icons[SaveData.period]->tiles,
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
