#include "global.h"
#include "structs/OptionPicker.h"
#include "game/bg.h"
#include "structs/SysState.h"

void CallsFastClearMemory(void *dst, u32 size);
void LoadOptionPickerArrows(void);
void SetTextCanvas(void *canvas);

/* sets up an option picker; width: of the text and the icon in tiles, 1 to 26 */
void InitOptionPicker(struct OptionPicker *picker, void *canvas, u32 tile, u32 palette, u32 width,
                      enum OptionPickerFlag flags) {
    SysState.option_picker = picker;
    CallsFastClearMemory(picker, sizeof(*picker));
    picker->bg = 0;
    picker->tile = tile;
    picker->palette = palette;
    picker->priority = 0;
    picker->width = width;
    picker->width =
        (picker->width > 1u ? picker->width : 1) <= 25 ? (picker->width > 1u ? picker->width : 1) : 26;
    picker->x = 120;
    picker->y = 80;
    picker->flags = flags;
    picker->texts = NULL;
    picker->icons = NULL;
    LoadOptionPickerArrows();
    picker->canvas = canvas;
    if (canvas != NULL) SetTextCanvas(canvas);
}

/* unused: puts the option picker on a BG, at an entry of its screen map */
void SetOptionPickerBg(u16 bg, u16 screen_offset) {
    struct OptionPicker *picker = SysState.option_picker;

    if (picker != NULL) {
        picker->bg = bg;
        picker->screen_offset = screen_offset;
    }
}
