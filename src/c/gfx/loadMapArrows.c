#include "global.h"
#include "structs/MapMenu.h"
#include "game/gfx.h"
#include "structs/Unk1DC.h"

extern struct
{
    struct ObjWindowPiece *sprites[4];
    u16 unk_10;
} UnkRam_03002F70;
extern const void *const island_map_arrow_tiles[];
extern const void *const island_map_arrow_palettes[];
extern const u16 table_17D7178[];
void CopyData(void *dst, const void *src, u32 size);

/* makes the four sprites of the map's cursor */
void LoadMapArrows(void) {
    u32 i;

    LoadTiles2D((u8 *)&OBJ_VRAM + 0x7280, island_map_arrow_tiles[0], 4, 2);
    CopyData((u8 *)&OBJ_PLTT + 0x1E0, island_map_arrow_palettes[0], 32);
    UnkRam_03002F70.sprites[0] = AllocateSprite(0, 0, 0x394);
    UnkRam_03002F70.sprites[1] = AllocateSprite(0, 0, 0x394);
    UnkRam_03002F70.sprites[2] = AllocateSprite(0, 0, 0x396);
    UnkRam_03002F70.sprites[3] = AllocateSprite(0, 0, 0x396);
    UnkRam_03002F70.sprites[1]->flags |= 32;
    UnkRam_03002F70.sprites[3]->flags |= 16;
    for (i = 0; i < 4; i++) {
        UnkRam_03002F70.sprites[i]->unk_14 &= 31;
        UnkRam_03002F70.sprites[i]->unk_14 = (UnkRam_03002F70.sprites[i]->unk_14 & 96) | 2;
        UnkRam_03002F70.sprites[i]->flags |= 0x200;
        UnkRam_03002F70.sprites[i]->tile = table_17D7178[5];
        UnkRam_03002F70.sprites[i]->unk_8_12 = 15;
        UnkRam_03002F70.sprites[i]->unk_4 = 8;
        UnkRam_03002F70.sprites[i]->unk_6 = 8;
    }
    UnkRam_03002F70.unk_10 = 0;
}
