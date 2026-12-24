#include "global.h"
#include "structs/SysState.h"
#include "structs/Dialogue.h"

s32 Div(s32 a, s32 b);
void F_080BB8C0(u32 position, u32, u32);

/* opens a dialogue's text box, growing from the middle for 10 frames where its settings say so */
u16 OpenDialogueBox(void) {
    struct Dialogue *text = SysState.dialogue;

    if (text != NULL) {
        if (!text->unk_198_0) {
            text->countdown = text->unk_0 & 8 ? 10 : 1;
            text->unk_198_0 = 1;
        }
        text->countdown--;
        {
            s32 limit = 0xFFFE;
            text->countdown = text->countdown > 0 && text->countdown > limit ? -1
                              : text->countdown < 0                          ? 0
                                                                             : text->countdown;
        }
        switch (text->unk_0 & 6) {
            case 2:
                break;
            case 4: {
                u8 x = text->position, y = text->position >> 8;
                u32 width = (u8)text->size;
                u8 height = text->size >> 8;

                width -= Div(text->countdown * width, 10);
                x += ((u8)text->size - width) / 2;
                F_080BB8C0((x | y << 8) | ((u8)width | height << 8) << 16, 2, 1);
            }
        }
        if (text->countdown != 0) return 0;
    }
    return 1;
}
