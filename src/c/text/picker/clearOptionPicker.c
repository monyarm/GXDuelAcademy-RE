#include "global.h"
#include "structs/OptionPicker.h"
#include "game/bg.h"
#include "structs/SysState.h"

void CallsFastClearMemory(void *dst, u32 size);

/* clears the text and the icon of the option picker */
void ClearOptionPicker(void) {
    struct OptionPicker *picker = SysState.option_picker;
    if (picker == NULL) return;
    if (picker->flags & OPTION_PICKER_ON_BG) {
        u32 i;
        u32 block = BG_MAP_BLOCK(picker->bg);
        u32 place = picker->screen_offset * 2 + (u32)&VRAM;
        u16 *map = (u16 *)(block + place);
        u16 blank = (picker->tile + picker->width * 2 + 9) | picker->palette << 12;

        for (i = 0; i < picker->width * 2 + 14; i++) *map++ = blank;
        {
            u32 tiles = BG_TILE_BLOCK(picker->bg);
            u32 first = (picker->tile + 4) * 32 + (u32)&VRAM;
            CallsFastClearMemory((void *)(tiles + first), picker->width * 64 + 160);
        }
        picker->drawn = 0;
    } else {
        u32 i, row;

        for (i = 0, row = 2; i < 2; i++) {
            CallsFastClearMemory((u8 *)&OBJ_VRAM + (picker->tile + row) * 32, picker->width * 32 + 64);
            row += 32;
        }
    }
}
