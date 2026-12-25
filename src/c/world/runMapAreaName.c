#include "global.h"
#include "game/gfx.h"
#include "game/text.h"
#include "structs/IslandArea.h"
#include "structs/MapAreaName.h"
#include "structs/MapCursor.h"
#include "structs/MapMenu.h"
#include "structs/MapScreen.h"
#include "structs/TextState.h"

extern const void *const island_map_panel_palettes[];
const char *LoadAreaName(u16 area);

#define CURSOR_IS_ON(area) \
    (island_areas[area].pin_x << 4 == MapCursor.x && island_areas[area].pin_y << 4 == MapCursor.y)

/* slides in the name of the area the cursor is on, and out again when it leaves */
void RunMapAreaName(void) {
    u32 area = MapAreaName.area;
    u32 i;

    switch (MapAreaName.step) {
        case 0:
            for (i = 0; i < 8; i++) {
                if (CURSOR_IS_ON(i) && MapScreen.pins[i] & 1) {
                    const u8 *src = island_map_panel_tiles[1];
                    u8 *dst = (u8 *)&OBJ_VRAM + 0x7A80;
                    u8 *tiles;
                    u32 j;

                    LoadTiles2D(dst, src, 4, 2);
                    src = dst;
                    dst = (u8 *)&OBJ_VRAM + 0x7800;
                    for (j = 0; j < 2; j++) {
                        CopyData(dst, src, 32);
                        CopyData(dst + 32, dst, 19 * 32);
                        src += 32 * 32;
                        dst += 32 * 32;
                    }
                    tiles = (u8 *)&OBJ_VRAM + 0x7800;
                    CopyData((u8 *)&OBJ_PLTT + 0x1A0, island_map_panel_palettes[0], 32);
                    InitTextCanvas(22, 2);
                    TextState.wrap = 0;
                    TextState.large = 1;
                    TextState.line_gap = 0;
                    SELECT_FONT_GLYPHS();
                    DrawText(9, 3, 0x102, LoadAreaName((island_areas + i)->entrance));
                    DrawText(8, 2, 0x101, LoadAreaName((island_areas + i)->entrance));
                    DrawTextOnObj(tiles, 0);
                    MapAreaName.area = i;
                    MapAreaName.step = 1;
                    MapAreaName.frames_left = 10;
                    break;
                }
            }
            for (i = 0; i < 6; i++) HIDE_SPRITE(MapAreaName.sprites[i]);
            break;
        case 1: {
            s32 x;

            MapAreaName.frames_left--;
            MapAreaName.frames_left = MapAreaName.frames_left < 0 ? 0 : MapAreaName.frames_left;
            x = -Div(MapAreaName.frames_left * 192, 10);
            for (i = 0; i < 6; i++) {
                MapAreaName.sprites[i]->x = x + i * 32;
                MapAreaName.sprites[i]->y = 0;
                SHOW_SPRITE(MapAreaName.sprites[i]);
            }
            if (MapAreaName.frames_left == 0) {
                MapAreaName.step = 2;
            } else if (!CURSOR_IS_ON(area)) {
                MapAreaName.frames_left = 10 - MapAreaName.frames_left;
                MapAreaName.step = 3;
            }
            break;
        }
        case 2:
            if (!CURSOR_IS_ON(area)) {
                MapAreaName.step = 3;
                MapAreaName.frames_left = 10;
            }
            break;
        case 3: {
            s32 x;

            MapAreaName.frames_left--;
            MapAreaName.frames_left = MapAreaName.frames_left < 0 ? 0 : MapAreaName.frames_left;
            x = -Div((10 - MapAreaName.frames_left) * 192, 10);
            for (i = 0; i < 6; i++) {
                MapAreaName.sprites[i]->x = x + i * 32;
                MapAreaName.sprites[i]->y = 0;
            }
            if (MapAreaName.frames_left == 0) {
                for (i = 0; i < 6; i++) HIDE_SPRITE(MapAreaName.sprites[i]);
                MapAreaName.area = 0xFFFF;
                MapAreaName.step = 0;
            }
            break;
        }
    }
}
