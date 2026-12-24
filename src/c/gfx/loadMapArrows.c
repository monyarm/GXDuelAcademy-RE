#include "global.h"
#include "structs/MapMenu.h"
#include "game/gfx.h"
#include "structs/Sprite.h"

extern struct
{
    struct Sprite *sprites[4];
    u16 unk_10;
} UnkRam_03002F70;
extern const void *const island_map_arrow_tiles[];
extern const void *const island_map_arrow_palettes[];
void CopyData(void *dst, const void *src, u32 size);

/* the four sprites of the cursor */
void LoadMapArrows(void) {
    u32 i;

    LoadTiles2D((u8 *)&OBJ_VRAM + 0x7280, island_map_arrow_tiles[0], 4, 2);
    CopyData((u8 *)&OBJ_PLTT + 0x1E0, island_map_arrow_palettes[0], 32);
    UnkRam_03002F70.sprites[0] = AllocateSprite(0, 0, 0x394);
    UnkRam_03002F70.sprites[1] = AllocateSprite(0, 0, 0x394);
    UnkRam_03002F70.sprites[2] = AllocateSprite(0, 0, 0x396);
    UnkRam_03002F70.sprites[3] = AllocateSprite(0, 0, 0x396);
    UnkRam_03002F70.sprites[1]->flags |= SPRITE_FLIP_Y;
    UnkRam_03002F70.sprites[3]->flags |= SPRITE_FLIP_X;
    for (i = 0; i < 4; i++) {
        SET_SPRITE_PRIORITY(UnkRam_03002F70.sprites[i], 0);
        SET_SPRITE_ORDER(UnkRam_03002F70.sprites[i], 2);
        HIDE_SPRITE(UnkRam_03002F70.sprites[i]);
        UnkRam_03002F70.sprites[i]->shape = SPRITE_SHAPE(16, 16);
        UnkRam_03002F70.sprites[i]->palette = 15;
        UnkRam_03002F70.sprites[i]->origin_x = 8;
        UnkRam_03002F70.sprites[i]->origin_y = 8;
    }
    UnkRam_03002F70.unk_10 = 0;
}
