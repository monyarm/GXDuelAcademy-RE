#include "global.h"
#include "structs/MapMenu.h"
#include "game/gfx.h"
#include "structs/IslandArea.h"
#include "structs/MapScreen.h"

s32 Mod(s32, s32);
extern const u8 *const island_map_marker_tiles[];

struct MapPin
{
    struct
    {
        s16 x;
        s16 y;
    } *sprite;
    u16 frame;
    u16 picture;
    u32 unk_8;
};
extern struct MapPin MapPins[8] asm("NextScreen");

/* moves the pins of the map's areas with it and turns them, a picture every 6 frames */
void F_080EC2D4(void) {
    struct MapPin *pin = MapPins;
    u32 i;

    for (i = 0; i < 8; pin++, i++) {
        s32 tile = Mod(i, 4) * 2 + Div(i, 4) * 64;
        pin->sprite->x = table_17D7A7C[i].pin_x - MapScreen.unk_0_4;
        pin->sprite->y = table_17D7A7C[i].pin_y - MapScreen.unk_4_4;
        pin->frame++;
        while (pin->frame >= 36) pin->frame -= 36;
        if (Div(pin->frame, 6) != pin->picture) {
            pin->picture = Div(pin->frame, 6);
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x3300 + tile * 32, island_map_marker_tiles[0] + pin->picture * 128,
                        2, 2);
        }
    }
}
