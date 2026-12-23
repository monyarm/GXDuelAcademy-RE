#include "global.h"
#include "game/text.h"
#include "structs/SysState.h"

void InitTextBox(struct TextBox *box, void *canvas, u32 tile, u32 palette, u32 flags) {
    SysState.text_box = box;
    CallsFastClearMemory(box, sizeof(*box));
    box->bg = 0;
    box->tile = tile & 0x3FFF;
    box->palette = palette;
    box->style = 0;
    if (flags & TEXT_BOX_ON_BG) {
        LoadTextBoxPalette((u16 *)&PLTT + palette * 16, 0);
    } else {
        LoadTextBoxPalette((u16 *)&OBJ_PLTT + palette * 16, 0);
    }
    box->canvas = canvas;
    if (canvas) SetTextCanvas(canvas);
    box->flags = flags;
}
