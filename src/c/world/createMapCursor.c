#include "global.h"
#include "game/gfx.h"
#include "structs/IslandArea.h"
#include "structs/MapCursor.h"
#include "structs/MapScreen.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

extern const u8 *const island_map_cursor_tiles[];
extern const void *const island_map_cursor_palettes[];
void CopyData(void *dst, const void *src, u32 size);
void FindNextMapAreas(void);

/* the cursor on the area it was on last, else the one of the player's dorm, else the one in the middle of the open ones */
void CreateMapCursor(void) {
    s32 x = 0;
    s32 y = 0;
    s32 area = -1;
    s32 left, top;
    u32 i;

    LoadTiles2D((u8 *)&OBJ_VRAM + 0x6280, island_map_cursor_tiles[0], 2, 2);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x62C0, island_map_cursor_tiles[1], 2, 2);
    CopyData((u8 *)&OBJ_PLTT + 0x1C0, island_map_cursor_palettes[0], 32);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x6200, island_map_cursor_tiles[2], 1, 6);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x6220, island_map_cursor_tiles[3], 1, 6);
    CopyData((u8 *)&OBJ_PLTT + 0x1E0, island_map_cursor_palettes[2], 32);
    MapCursor.x = 0;
    MapCursor.y = 0;
    if (SysState.map_area == 0xFFFF) {
        switch (SaveData.player.dorm) {
            case DORM_SLIFER:
                if (MapScreen.pins[0] & 1) area = 0;
                break;
            case DORM_RA:
                if (MapScreen.pins[1] & 1) area = 1;
                break;
            case DORM_OBELISK:
                if (MapScreen.pins[2] & 1) area = 2;
                break;
        }
    } else if (MapScreen.pins[SysState.map_area] & 1) {
        area = SysState.map_area;
    }
    if (area != -1) {
        MapCursor.x = island_areas[area].pin_x << 4;
        MapCursor.y = island_areas[area].pin_y << 4;
        SysState.map_area = area;
    } else {
        s32 count = 0;
        u32 nearest;

        for (i = 0; i < 8; i++) {
            if (MapScreen.pins[i] & 1) {
                x += island_areas[i].pin_x;
                y += island_areas[i].pin_y;
                count++;
            }
        }
        if (count != 0) {
            x = Div(x, count);
            y = Div(y, count);
        } else {
            x = 256;
            y = 128;
        }
        nearest = 0x50000;
        for (i = 0; i < 8; i++) {
            if (MapScreen.pins[i] & 1) {
                s32 dx = island_areas[i].pin_x - x;
                s32 dy = island_areas[i].pin_y - y;
                u32 distance = dx * dx + dy * dy;

                if (distance < nearest) {
                    nearest = distance;
                    area = i;
                }
            }
        }
        if (area == -1) {
            MapCursor.x = 256 << 4;
            MapCursor.y = 128 << 4;
        } else {
            MapCursor.x = island_areas[area].pin_x << 4;
            MapCursor.y = island_areas[area].pin_y << 4;
            SysState.map_area = area;
        }
    }
    for (i = 0; i < 4; i++) MapCursor.next_areas[i] = -1;
    MapCursor.frames_left = 0;
    MapCursor.frames = 0;
    MapCursor.area = area;
    MapCursor.from_area = -1;
    MapCursor.to_area = -1;
    FindNextMapAreas();
    left = MapCursor.x - MapScreen.x;
    top = MapCursor.y - MapScreen.y;
    MapCursor.sprite = AllocateSprite(left >> 4, top >> 4, 0x314);
    SET_SPRITE_PRIORITY(MapCursor.sprite, 0);
    SET_SPRITE_ORDER(MapCursor.sprite, 1);
    HIDE_SPRITE(MapCursor.sprite);
    MapCursor.sprite->palette = 14;
    MapCursor.sprite->shape = SPRITE_SHAPE(16, 16);
    MapCursor.sprite->origin_x = 8;
    MapCursor.sprite->origin_y = 8;
    MapCursor.arrows[0] = AllocateSprite(0, 0, 0x311);
    MapCursor.arrows[1] = AllocateSprite(0, 0, 0x311);
    MapCursor.arrows[2] = AllocateSprite(0, 0, 0x310);
    MapCursor.arrows[3] = AllocateSprite(0, 0, 0x310);
    MapCursor.arrows[1]->flags |= SPRITE_FLIP_Y;
    MapCursor.arrows[3]->flags |= SPRITE_FLIP_X;
    for (i = 0; i < 4; i++) {
        SET_SPRITE_PRIORITY(MapCursor.arrows[i], 0);
        SET_SPRITE_ORDER(MapCursor.arrows[i], 2);
        HIDE_SPRITE(MapCursor.arrows[i]);
        MapCursor.arrows[i]->palette = 15;
        MapCursor.arrows[i]->shape = SPRITE_SHAPE(8, 8);
        MapCursor.arrows[i]->origin_x = 4;
        MapCursor.arrows[i]->origin_y = 4;
    }
    MapCursor.frame = 0;
    MapCursor.ways = 0;
    FindNextMapAreas();
}
