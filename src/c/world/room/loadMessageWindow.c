#include "global.h"
#include "game/room.h"
#include "structs/TextState.h"
#include "game/gfx.h"

void CopyData(void *dst, const void *src, u32 size);

struct SizedTiles
{
    u32 size;
    u8 tiles[4];
};
extern const struct SizedTiles *const message_window_tiles[];
extern const u16 *const message_window_palette[];
extern const struct SizedTiles *const message_window_map[];

void LoadMessageWindow(s32 set) {
    LoadDataInWordChuncks(BG_TILE_ADDRESS(3, 1), message_window_tiles[set]->tiles,
                          message_window_tiles[set]->size);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(3, 0x1AE), message_window_map[set]->tiles,
                          message_window_map[set]->size);
    CopyData(BG_PALETTE(14), message_window_palette[set], 32);
}
