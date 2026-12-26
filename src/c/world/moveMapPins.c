#include "global.h"
#include "game/gfx.h"
#include "structs/IslandArea.h"
#include "structs/MapScreen.h"

s32 Mod(s32, s32);
extern const u8 *const island_map_marker_tiles[];

/* moves the pins of the map's areas with it and turns them, a picture every 6 frames */
void MoveMapPins(void) {
    struct MapPin *pin = MapPins;
    u32 i;

    for (i = 0; i < 8; pin++, i++) {
        s32 tile = Mod(i, 4) * 2 + Div(i, 4) * 64;
        pin->sprite->x = island_areas[i].pin_x - WHOLE_PIXELS(MapScreen.x);
        pin->sprite->y = island_areas[i].pin_y - WHOLE_PIXELS(MapScreen.y);
        pin->frame++;
        while (pin->frame >= 36) pin->frame -= 36;
        if (Div(pin->frame, 6) != pin->picture) {
            pin->picture = Div(pin->frame, 6);
            LoadTiles2D(OBJ_TILE_ADDRESS(0x198 + tile), island_map_marker_tiles[0] + pin->picture * 128, 2,
                        2);
        }
    }
}
