#include "global.h"
#include "structs/SysState.h"
#include "structs/Dialogue.h"

s32 Div(s32 a, s32 b);
void DrawDialogueBoxRect(u32 position, u32, u32);

/* growing from the middle for 10 frames where its settings say so */
u16 OpenDialogueBox(void) {
    struct Dialogue *text = SysState.dialogue;

    if (text != NULL) {
        if (!text->step_started) {
            text->countdown = text->flags & 8 ? 10 : 1;
            text->step_started = 1;
        }
        text->countdown--;
        {
            s32 limit = 0xFFFE;
            text->countdown = text->countdown > 0 && text->countdown > limit ? -1
                              : text->countdown < 0                          ? 0
                                                                             : text->countdown;
        }
        switch (text->flags & 6) {
            case 2:
                break;
            case 4: {
                u8 x = text->position, y = HIGH_BYTE(text->position);
                u32 width = LOW_BYTE(text->size);
                u8 height = HIGH_BYTE(text->size);

                width -= Div(text->countdown * width, 10);
                x += (LOW_BYTE(text->size) - width) / 2;
                DrawDialogueBoxRect((x | y << 8) | ((u8)width | height << 8) << 16, 2, 1);
            }
        }
        if (text->countdown != 0) return 0;
    }
    return 1;
}
