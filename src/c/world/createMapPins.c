#include "global.h"
#include "game/gfx.h"
#include "structs/IslandArea.h"
#include "structs/MapScreen.h"

s32 Mod(s32, s32);
extern const u8 *const island_map_marker_tiles[];
extern const void *const island_map_marker_palettes[];

/* the pins of the areas; only those one can enter are shown */
void CreateMapPins(void) {
    struct MapPin *pin = MapPins;
    u32 i;

    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x180, island_map_marker_palettes[0], 32);
    for (i = 0; i < 8; pin++, i++) {
        s32 tile = Mod(i, 4) * 2 + Div(i, 4) * 64;

        pin->unk_8_0 = 1;
        pin->frame = 0;
        pin->picture = 0;
        tile += 408;
        LoadTiles2D((u8 *)&OBJ_VRAM + tile * 32, island_map_marker_tiles[0], 2, 2);
        pin->sprite = AllocateSprite(island_areas[i].pin_x - (MapScreen.x >> 4),
                                     island_areas[i].pin_y - (MapScreen.y >> 4), tile);
        SET_SPRITE_PRIORITY(pin->sprite, 0);
        SET_SPRITE_ORDER(pin->sprite, 3);
        pin->sprite->shape = SPRITE_SHAPE(16, 16);
        if (MapScreen.pins[i] & 1) SHOW_SPRITE(pin->sprite);
        else HIDE_SPRITE(pin->sprite);
        pin->sprite->origin_x = 8;
        pin->sprite->origin_y = 8;
        pin->sprite->palette = 12;
    }
}
