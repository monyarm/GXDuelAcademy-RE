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
extern const struct SizedTiles *const message_window_set[];
extern const struct SizedTiles *const message_window_set_palette[] asm("message_window_set+4");
extern const struct SizedTiles *const message_window_set_frame[] asm("message_window_set+8");

void LoadMessageWindow(s32 set) {
    LoadDataInWordChuncks(BG_TILE_ADDRESS(3, 1), message_window_set[set]->tiles,
                          message_window_set[set]->size);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(3, 0x1AE), message_window_set_frame[set]->tiles,
                          message_window_set_frame[set]->size);
    CopyData(BG_PALETTE(14), message_window_set_palette[set], 32);
}
