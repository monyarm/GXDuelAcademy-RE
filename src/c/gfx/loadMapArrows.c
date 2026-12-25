#include "global.h"
#include "structs/MapMenu.h"
#include "game/gfx.h"
#include "structs/MapArrows.h"

extern const void *const island_map_arrow_tiles[];
extern const void *const island_map_arrow_palettes[];
void CopyData(void *dst, const void *src, u32 size);

void LoadMapArrows(void) {
    u32 i;

    LoadTiles2D((u8 *)&OBJ_VRAM + 0x7280, island_map_arrow_tiles[0], 4, 2);
    CopyData((u8 *)&OBJ_PLTT + 0x1E0, island_map_arrow_palettes[0], 32);
    MapArrows.sprites[0] = AllocateSprite(0, 0, 0x394);
    MapArrows.sprites[1] = AllocateSprite(0, 0, 0x394);
    MapArrows.sprites[2] = AllocateSprite(0, 0, 0x396);
    MapArrows.sprites[3] = AllocateSprite(0, 0, 0x396);
    MapArrows.sprites[1]->flags |= SPRITE_FLIP_Y;
    MapArrows.sprites[3]->flags |= SPRITE_FLIP_X;
    for (i = 0; i < 4; i++) {
        SET_SPRITE_PRIORITY(MapArrows.sprites[i], 0);
        SET_SPRITE_ORDER(MapArrows.sprites[i], 2);
        HIDE_SPRITE(MapArrows.sprites[i]);
        MapArrows.sprites[i]->shape = SPRITE_SHAPE(16, 16);
        MapArrows.sprites[i]->palette = 15;
        MapArrows.sprites[i]->origin_x = 8;
        MapArrows.sprites[i]->origin_y = 8;
    }
    MapArrows.frame = 0;
}
