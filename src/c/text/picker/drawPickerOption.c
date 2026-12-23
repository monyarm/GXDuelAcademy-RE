#include "global.h"
#include "structs/OptionPicker.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "game/bg.h"
#include "structs/SysState.h"

void CopyData(void *dst, const void *src, u32 size);

/* called as if its color were 32 bits wide */
#define MEASURE_TEXT ((u32 (*)(s32, s32, u32, const void *))MeasureText)

/* draws an option of the option picker: its text, centred if there are no icons, and its icon */
void DrawPickerOption(u32 option) {
    struct OptionPicker *picker = SysState.option_picker;
    const char *text;
    u32 width, x, y;

    if (picker == NULL) return;
    text = picker->texts[option];
    if (picker->icons != NULL) {
        InitTextCanvas(picker->width - 3, 2);
        width = picker->width * 8 - 24;
    } else {
        InitTextCanvas(picker->width, 2);
        width = picker->width * 8;
    }
    TextState.large = 1;
    if (GetTextWidth(text) < width - 1) {
        x = 1; /* large */
        y = 2;
    } else {
        x = 0;
        y = 3;
    }
    SET_TEXT_FONT(1, x, 0);
    width = x << 24;
    x = (u16)MEASURE_TEXT(0, 0, x << 8 | TEXT_BLUE, text);
    if (picker->icons != NULL) x = 0;
    else x = picker->width * 4 - (x >> 1);
    DrawText(x + 1, y + 1, (width >> 24) << 8 | TEXT_RED, text);
    DrawText(x, y, (width >> 24) << 8 | TEXT_BLUE, text);
    if (picker->flags & OPTION_PICKER_ON_BG) {
        u32 block = BG_TILE_BLOCK(picker->bg);
        u32 tile = (picker->tile + 8) * 32 + (u32)&VRAM;

        DrawTextOnBg((void *)(block + tile), 0);
    } else {
        DrawTextOnObj((u8 *)&OBJ_VRAM + 0x80 + picker->tile * 32, 0);
    }
    if (picker->icons != NULL) {
        const void *icon = picker->icons[option];

        if (picker->flags & OPTION_PICKER_ON_BG) {
            u32 block = BG_TILE_BLOCK(picker->bg);
            u32 tile = (picker->tile + 4) * 32 + (u32)&VRAM;

            CopyData((void *)(block + tile), icon, 128);
        } else {
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x40 + picker->tile * 32, icon, 2, 2);
        }
    }
}
