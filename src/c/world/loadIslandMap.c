#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/MapScreen.h"

struct SizedTiles
{
    u32 size;
    u8 tiles[4];
};
extern const struct SizedTiles *const island_map_banks[];
extern const void *const island_map_palettes[];
extern u8 IslandMapCells[];

void CopyData(void *, const void *, u32);
void DrawMapColumn(u32 map, u32 row, u32 screen_row, u32 width, u32 height);

/* loads an island map: the rows in view and its palettes */
void LoadIslandMap(u32 map) {
    s32 top;
    u32 i;

    LoadDataInWordChuncks(IslandMapCells, island_map_banks[map]->tiles, island_map_banks[map]->size);
    top = MapScreen.drawn_x >> 3;
    for (i = 0; i < 32; i++) DrawMapColumn(map, (i + top) & 63, (i + top) & 31, 64, 32);
    CopyData((void *)&PLTT, island_map_palettes[map], 480);
}
