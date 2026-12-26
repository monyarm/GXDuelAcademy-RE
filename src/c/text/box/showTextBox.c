#include "global.h"
#include "game/textbox.h"
#include "structs/SysState.h"

void ShowTextBox(u32 size, u32 style, const void *text) {
    struct TextBox *box = SysState.text_box;
    if (box) {
        box->width = size;
        box->max_width = size;
        box->height = HIGH_HALF(size);
        box->max_height = HIGH_HALF(size);
        if (box->flags & TEXT_BOX_ON_BG) {
            if (style != box->style) {
                LoadTextBoxPalette((u16 *)BG_PALETTE(box->palette), style);
                box->style = style;
            }
            LoadTextBoxBgFrame(size);
            DrawTextBoxText(text);
        } else {
            if (style != box->style) {
                LoadTextBoxPalette((u16 *)OBJ_PALETTE(box->palette), style);
                box->style = style;
            }
            LoadTextBoxSpriteFrame(size);
            DrawTextBoxText(text);
        }
        RunTextBox(0);
    }
}
