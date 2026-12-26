#include "global.h"
#include "structs/SysState.h"

void PlaceTextBoxOnBg(s32 x, s32 y) {
    struct TextBox *box = SysState.text_box;
    if (box) {
        (&REG_BG0HOFS)[box->bg * 2] = box->width * 4 - (x + (s8)HIGH_BYTE(box->offset));
        (&REG_BG0VOFS)[box->bg * 2] = box->height * 4 - (y + (s8)box->offset);
        (&REG_BG0CNT)[box->bg] = (&REG_BG0CNT)[box->bg] & 0xFFFC;
        (&REG_BG0CNT)[box->bg] = (&REG_BG0CNT)[box->bg] | box->priority;
        REG_DISPCNT |= MASK_BIT(box->bg + 8);
    }
}
