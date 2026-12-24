#include "global.h"
#include "game/gfx.h"
#include "game/text.h"
#include "structs/IslandArea.h"
#include "structs/MapMenu.h"
#include "structs/TextState.h"

const char *LoadPlaceName(u32 room);

/* draws an entry of the map's menu with the name of a place of an area */
void LoadMapMenuEntry(u32 index, u32 area, u32 choice) {
    struct MapMenuEntry *entry = MapMenu;
    const u16 *menu = table_17D7A7C[area].menu;
    u32 i;
    u8 *dst, *src;
    u32 height;

    if (index > MAP_MENU_LAST) index = MAP_MENU_LAST;
    entry += index;
    {
        u32 last = table_17D7A7C[area].menu_count - 1;

        if (last > choice) last = choice;
        menu += last;
    }
    dst = (u8 *)&OBJ_VRAM + 0x4000 + index * 0x800;
    height = 16;
    src = (u8 *)&OBJ_VRAM + 0x4180 + index * 0x800;
    entry->height = height;
    LoadTiles2D(src, island_map_panel_tiles[0], 4, 2);
    for (i = 0; i < 2; i++) {
        u32 row = 32 * 32, tiles = 11;

        CopyData(dst, src, 32);
        CopyData(dst + 32, dst, tiles * 32);
        src += row;
        dst += row;
    }
    InitTextCanvas(14, 2);
    TextState.wrap = 0;
    TextState.large = 1;
    TextState.line_gap = 0;
    SELECT_FONT_GLYPHS();
    DrawText(4, 2, 0x101, LoadPlaceName(*menu));
    DrawTextOnObj((u8 *)&OBJ_VRAM + 0x4000 + index * 0x800, 0);
    for (i = 0; i < 4; i++) {
        entry->sprites[i]->tile = table_17D7178[6];
        entry->sprites[i]->unk_14 &= 31;
    }
}
