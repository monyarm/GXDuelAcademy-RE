#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"

/* a block of data after its size in bytes */
struct SizedData
{
    u32 size;
    u8 data[4];
};
/* by room, then by period of the day */
extern const struct SizedData *const *const location_bg_tiles_table[];
extern const struct SizedData *const *const location_bg_map_table[];
extern const u8 *const *const location_bg_palette_table[];
extern struct
{
    u32 unk_0;
    u16 room;
    u16 period;
} UnkRam_03002EB8;
void CallsFastClearMemory(void *dst, u32 size);
void CopyData(void *dst, const void *src, u32 size);

/* loads the background of a room */
void F_0809C854(u32 room, u32 period) {
    const struct SizedData *const *tiles = location_bg_tiles_table[room];
    const struct SizedData *const *maps = location_bg_map_table[room];
    const u8 *const *palettes = location_bg_palette_table[room];

    CallsFastClearMemory(&VRAM, 32);
    LoadDataInWordChuncks((u8 *)&VRAM + 0x20, tiles[period]->data, tiles[period]->size);
    LoadDataInWordChuncks((u8 *)&VRAM + 0xF800, maps[period]->data, maps[period]->size);
    CopyData(&PLTT, palettes[period], 256);
    UnkRam_03002EB8.room = room;
    UnkRam_03002EB8.period = period;
}
