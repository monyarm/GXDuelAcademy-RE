#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1C8.h"

s32 Div(s32 a, s32 b);
void F_080BB8C0(u32 position, u32, u32);

/* opens a dialogue's text box, growing from the middle for 10 frames where its settings say so */
u16 OpenDialogueBox(void) {
    struct Unk1C8 *text = SysState.unk_1C8;

    if (text != NULL) {
        if (!text->unk_198_0) {
            text->unk_18 = text->unk_0 & 8 ? 10 : 1;
            text->unk_198_0 = 1;
        }
        text->unk_18--;
        {
            s32 limit = 0xFFFE;
            text->unk_18 = text->unk_18 > 0 && text->unk_18 > limit ? -1
                           : text->unk_18 < 0                       ? 0
                                                                    : text->unk_18;
        }
        switch (text->unk_0 & 6) {
            case 2:
                break;
            case 4: {
                u8 x = text->unk_10, y = text->unk_10 >> 8;
                u32 width = (u8)text->unk_12;
                u8 height = text->unk_12 >> 8;

                width -= Div(text->unk_18 * width, 10);
                x += ((u8)text->unk_12 - width) / 2;
                F_080BB8C0((x | y << 8) | ((u8)width | height << 8) << 16, 2, 1);
            }
        }
        if (text->unk_18 != 0) return 0;
    }
    return 1;
}
