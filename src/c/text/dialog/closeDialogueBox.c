#include "global.h"
#include "structs/SysState.h"
#include "structs/Dialogue.h"

s32 Div(s32 a, s32 b);

/* shrinking to the middle for 10 frames where its settings say so */
u16 CloseDialogueBox(void) {
    struct Dialogue *text = SysState.dialogue;

    if (text != NULL) {
        if (!text->step_started) {
            text->countdown = text->flags & DIALOGUE_SLOW ? 10 : 1;
            text->step_started = 1;
        }
        text->countdown--;
        {
            s32 limit = 0xFFFE;
            text->countdown = text->countdown > 0 && text->countdown > limit ? -1
                              : text->countdown < 0                          ? 0
                                                                             : text->countdown;
        }
        switch (text->flags & DIALOGUE_WINDOW) {
            case WINDOW_FLAG(DIALOGUE_WINDOW_AT_ONCE):
                break;
            case WINDOW_FLAG(DIALOGUE_WINDOW_GROWS): {
                u32 x = LOW_BYTE(text->position), y = HIGH_BYTE(text->position);
                u32 full = LOW_BYTE(text->size), height = HIGH_BYTE(text->size);
                u32 width = Div(text->countdown * full, 10);
                u32 left = x + (full - width) / 2;
                u32 right = left + width;

                if (width < LOW_BYTE(text->size)) {
                    DrawDialogueBoxRect(DIALOGUE_RECT(x, y, (u8)(left - x), height), DIALOGUE_BOX_CLEAR, 0);
                    DrawDialogueBoxRect(DIALOGUE_RECT((u8)right, y, (u8)(x + full - right), height),
                                        DIALOGUE_BOX_CLEAR, 0);
                }
                if (width != 0)
                    DrawDialogueBoxRect(DIALOGUE_RECT((u8)left, y, (u8)width, height), DIALOGUE_BOX_FRAME, 0);
            }
        }
        if (text->countdown != 0) return 0;
    }
    return 1;
}
