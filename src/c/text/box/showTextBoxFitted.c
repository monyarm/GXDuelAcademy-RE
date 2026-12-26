#include "global.h"
#include "game/textbox.h"
#include "structs/SysState.h"

void ShowTextBoxFitted(u32 max_size, u32 style, const void *text) {
    struct TextBox *box = SysState.text_box;
    if (box) {
        u32 size;
        box->max_width = max_size;
        box->max_height = HIGH_HALF(max_size);
        size = MeasureTextBox(text, box->max_width, box->max_height);
        max_size = size;
        box->width = size;
        box->height = HIGH_HALF(size);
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
            LoadTextBoxSpriteFrame(max_size);
            DrawTextBoxText(text);
        }
        RunTextBox(0);
    }
}
