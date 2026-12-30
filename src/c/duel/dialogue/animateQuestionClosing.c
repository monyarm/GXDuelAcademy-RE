#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/PromptState.h"
#include "structs/SaveData.h"
#include "game/question_box.h"

/* an answered question stays for 24 frames; 1 when the box is gone */
s32 AnimateQuestionClosing(void) {
    s32 speed = 16;

    switch (DuelFieldState.show_step) {
        case 0:
            DrawQuestionSprites();
            if (PromptState.kind != PROMPT_MESSAGE) {
                if (++DuelFieldState.frames > 23) {
                    if (SAVE_ANIMATION_SPEED == 3) DuelFieldState.step = 7;
                    DuelFieldState.show_step++;
                    DuelFieldState.frames = 0;
                }
            } else {
                DuelFieldState.show_step++;
            }
            break;
        case 1:
            switch (DuelFieldState.step) {
                case 7:
                    DuelFieldState.flags &= ~FIELD_MARKS_HIDDEN;
                    FORGET_SPEAKER_PORTRAIT();
                    DuelFieldState.step = 0;
                    DuelFieldState.show_step = 0;
                    DuelFieldState.frames = 0;
                    return 1;
                case 6:
                    COLUMNS_CLOSING(104, 1, BOX_LEFT, BOX_RIGHT_1)
                    BOX_COLUMN(112, 2, BOX_MIDDLE)
                    if (DuelFieldState.frames > 7) {
                        DuelFieldState.frames = 0;
                        DuelFieldState.step++;
                    } else {
                        DuelFieldState.frames += speed;
                    }
                    break;
                case 5:
                    COLUMNS_CLOSING(88, 2, BOX_LEFT, BOX_RIGHT_2)
                    BOX_CENTER()
                    break;
                case 4:
                    COLUMNS_CLOSING(72, 4, BOX_LEFT, BOX_RIGHT)
                    BOX_CENTER()
                    break;
                case 3:
                    COLUMNS_CLOSING(56, 4, BOX_LEFT, BOX_RIGHT)
                    COLUMNS_CLOSING(88, 2, BOX_MIDDLE, BOX_MIDDLE)
                    BOX_CENTER()
                    break;
                case 2:
                    COLUMNS_CLOSING(40, 4, BOX_LEFT, BOX_RIGHT)
                    COLUMNS_CLOSING(72, 4, BOX_MIDDLE, BOX_MIDDLE)
                    BOX_CENTER()
                    break;
                case 1:
                    COLUMNS_CLOSING(24, 4, BOX_LEFT, BOX_RIGHT)
                    COLUMNS_CLOSING(56, 4, BOX_MIDDLE, BOX_MIDDLE)
                    COLUMNS_CLOSING(88, 2, BOX_MIDDLE, BOX_MIDDLE)
                    BOX_CENTER()
                    break;
                case 0:
                    COLUMNS_CLOSING(8, 4, BOX_LEFT, BOX_RIGHT)
                    COLUMNS_CLOSING(40, 4, BOX_MIDDLE, BOX_MIDDLE)
                    COLUMNS_CLOSING(72, 4, BOX_MIDDLE, BOX_MIDDLE)
                    BOX_CENTER()
                    break;
            }
            if (DuelFieldState.step <= 5) {
                if (DuelFieldState.frames > 15) {
                    DuelFieldState.frames = speed;
                    DuelFieldState.step++;
                } else {
                    DuelFieldState.frames += speed;
                }
            }
            break;
    }
    return 0;
}
