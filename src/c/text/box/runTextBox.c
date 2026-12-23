#include "global.h"
#include "game/textbox.h"
#include "structs/SysState.h"

u16 RunTextBox(u16 close) {
    struct TextBox *box = SysState.text_box;
    s32 y;
    if (box) {
        switch (box->step) {
            case TEXT_BOX_START:
                box->x = 120;
                box->y = 160 + box->height * 4;
                box->timer = 15;
                box->closing = 0;
                box->step++;
                break;
            case TEXT_BOX_SLIDE_IN:
                box->timer--;
                box->x = 120;
                box->y = Div((80 + box->height * 4) * box->timer, 15) + 80;
                if (box->timer == 0) box->step++;
                break;
            case TEXT_BOX_SHOWN:
                if (!(box->flags & TEXT_BOX_WAIT)) {
                    if ((SysState.keys_pressed & KEY_A) || (SysState.keys_held & KEY_R)) goto close;
                    break;
                }
                if (!box->closing) break;
            close:
                box->timer = 15;
                box->closing = 1;
                box->step++;
                break;
            case TEXT_BOX_SLIDE_OUT:
                box->timer--;
                box->x = 120;
                y = Div((80 + box->height * 4) * box->timer, 15);
                box->y = box->height * 4 - (u32)(y - 160);
                if (box->timer == 0) box->step++;
                break;
            case TEXT_BOX_DONE:
                return 1;
        }
        if (close == 1) box->closing = 1;
        if (box->flags & TEXT_BOX_ON_BG) {
            PlaceTextBoxOnBg(box->x, box->y);
        } else {
            DrawTextBoxSprites(box->x, box->y);
        }
        return 0;
    }
}
