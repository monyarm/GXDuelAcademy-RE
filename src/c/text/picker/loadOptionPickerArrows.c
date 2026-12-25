#include "global.h"
#include "structs/OptionPicker.h"
#include "game/gfx.h"
#include "game/bg.h"
#include "structs/SysState.h"

extern const void *const skip_arrows_tiles_ptr;
extern const void *const skip_arrows_palette_ptr;
void CopyData(void *dst, const void *src, u32 size);

void LoadOptionPickerArrows(void) {
    struct OptionPicker *picker = SysState.option_picker;

    if (picker == NULL) return;
    if (picker->flags & OPTION_PICKER_ON_BG) {
        u32 block = BG_TILE_BLOCK(picker->bg);
        u32 tile = picker->tile * 32 + (u32)&VRAM;

        CopyData((void *)(block + tile), skip_arrows_tiles_ptr, 128);
        CopyData(BG_PALETTE(picker->palette), skip_arrows_palette_ptr, 16);
    } else {
        LoadTiles2D(OBJ_TILE_ADDRESS(picker->tile), skip_arrows_tiles_ptr, 2, 2);
        CopyData(OBJ_PALETTE(picker->palette), skip_arrows_palette_ptr, 16);
    }
}
