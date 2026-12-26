#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/RoomBackdrop.h"

/* by room, then by period of the day */
extern const struct SizedData *const *const location_bg_tiles_table[];
extern const struct SizedData *const *const location_bg_map_table[];
extern const u8 *const *const location_bg_palette_table[];
void CallsFastClearMemory(void *dst, u32 size);
void CopyData(void *dst, const void *src, u32 size);

void LoadRoomBackground(u32 room, u32 period) {
    const struct SizedData *const *tiles = location_bg_tiles_table[room];
    const struct SizedData *const *maps = location_bg_map_table[room];
    const u8 *const *palettes = location_bg_palette_table[room];

    CallsFastClearMemory(&VRAM, 32);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(0, 1), tiles[period]->data, tiles[period]->size);
    LoadDataInWordChuncks(BG_MAP(31), maps[period]->data, maps[period]->size);
    CopyData(BG_PALETTE(0), palettes[period], 256);
    RoomBackdrop.room = room;
    RoomBackdrop.period = period;
}
