#include "global.h"
#include "structs/TextState.h"

extern u8 UnkRam_0203B0C0[];
extern u16 IslandMapCells[];
extern const u8 *const *const island_map_columns[];
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
void CopyData(void *dst, const void *src, u32 size);

/* draws a column of the island map: its tiles and `count` cells */
void F_080EBFF8(s32 map, u32 column, u32 tile, u32 width, u32 count) {
    u8 *tiles = UnkRam_0203B0C0;
    u16 *cell = IslandMapCells + column;
    u8 *vram_tiles = (u8 *)&VRAM + tile * 32;
    u16 *vram_cell = (u16 *)((u8 *)&VRAM + 0xF800) + tile;
    const u8 *data = island_map_columns[map][column];
    u32 i;

    LoadDataInWordChuncks(tiles, data + 4, *(u32 *)data);
    for (i = 0; i < count; i++) {
        CopyData(vram_tiles, tiles, 32);
        tiles += 32;
        vram_tiles += 0x400;
        *vram_cell = (*cell & 0xF000) | tile;
        cell += width;
        vram_cell += 32;
        tile += 32;
    }
}
