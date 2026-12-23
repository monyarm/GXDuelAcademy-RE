#include "global.h"
#include "structs/OptionPicker.h"
#include "game/gfx.h"
#include "game/bg.h"
#include "structs/SysState.h"

extern const void *const skip_arrows_tiles_ptr;
extern const void *const skip_arrows_palette_ptr;
void CopyData(void *dst, const void *src, u32 size);

/* loads the arrows of the option picker */
void LoadOptionPickerArrows(void) {
    struct OptionPicker *picker = SysState.option_picker;

    if (picker == NULL) return;
    if (picker->flags & OPTION_PICKER_ON_BG) {
        u32 block = BG_TILE_BLOCK(picker->bg);
        u32 tile = picker->tile * 32 + (u32)&VRAM;

        CopyData((void *)(block + tile), skip_arrows_tiles_ptr, 128);
        CopyData((u8 *)&PLTT + picker->palette * 32, skip_arrows_palette_ptr, 16);
    } else {
        LoadTiles2D((u8 *)&OBJ_VRAM + picker->tile * 32, skip_arrows_tiles_ptr, 2, 2);
        CopyData((u8 *)&OBJ_PLTT + picker->palette * 32, skip_arrows_palette_ptr, 16);
    }
}
