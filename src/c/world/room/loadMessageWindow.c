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
    LoadDataInWordChuncks((u8 *)&VRAM + 0xC020, message_window_set[set]->tiles,
                          message_window_set[set]->size);
    LoadDataInWordChuncks((u8 *)&VRAM + 0xF5C0, message_window_set_frame[set]->tiles,
                          message_window_set_frame[set]->size);
    CopyData((u8 *)&PLTT + 0x1C0, message_window_set_palette[set], 32);
}
