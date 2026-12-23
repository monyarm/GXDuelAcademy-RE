#include "global.h"
#include "structs/SysState.h"

void SetTextBoxBg(u16 bg, u16 screen_offset) {
    struct TextBox *box = SysState.text_box;

    if (box) {
        box->bg = bg & 3;
        box->screen_offset = screen_offset;
    }
}
