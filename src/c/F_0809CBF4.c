#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/SaveData.h"

struct SizedTiles
{
    u32 size;
    u8 tiles[4];
};
extern const struct SizedTiles *const clock_day_icons[7];

/* shows the day of the week next to the clock */
void F_0809CBF4(void) {
    u16 *map = (u16 *)((u8 *)&VRAM + 0xE000);
    u16 tile = 0x100;
    u8 *vram = (u8 *)&VRAM + 0xA000;
    u32 row, col;
    const struct SizedTiles *icon = clock_day_icons[SaveData.week_day % 7];

    LoadDataInWordChuncks(vram, icon->tiles, icon->size);
    for (row = 0; row < 3; row++) {
        for (col = 0; col < 3; col++) {
            *map++ = tile | 0xD000;
            tile++;
        }
        map += 32 - 3;
    }
}
