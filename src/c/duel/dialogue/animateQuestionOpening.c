#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/PromptState.h"
#include "structs/SaveData.h"
#include "game/question_box.h"

void LoadLifePointsFrame(u8 width, u8 height, u16 tile);

/* 1 when the box is open */
s32 AnimateQuestionOpening(void) {
    s32 speed = 16;

    switch (DuelFieldState.step) {
        case 0:
            DuelFieldState.flags |= FIELD_MARKS_HIDDEN;
            DuelFieldState.frames = 0;
            if (SAVE_ANIMATION_SPEED == 3) { /* without the animation */
                DuelFieldState.step = 9;
                DuelFieldState.frames = 16;
            }
            DuelFieldState.step++;
            break;
        case 1:
            if (PromptState.box_height / 8 - 2 > 3) DuelFieldState.box_rows = 4;
            else DuelFieldState.box_rows = PromptState.box_height / 8 - 2;
            LoadLifePointsFrame(6, DuelFieldState.box_rows + 2, 6);
            DuelFieldState.step++;
            break;
        case 2:
            COLUMNS_OPENING(112, 1, BOX_LEFT, BOX_RIGHT_1)
            BOX_COLUMN(112, 2, BOX_MIDDLE)
            if (DuelFieldState.frames > 7) DuelFieldState.step++;
            else DuelFieldState.frames += speed;
            break;
        case 3:
            COLUMNS_OPENING(104, 2, BOX_LEFT, BOX_RIGHT_2)
            BOX_CENTER()
            break;
        case 4:
            COLUMNS_OPENING(88, 4, BOX_LEFT, BOX_RIGHT)
            BOX_CENTER()
            break;
        case 5:
            COLUMNS_OPENING(72, 4, BOX_LEFT, BOX_RIGHT)
            COLUMNS_OPENING(104, 2, BOX_MIDDLE, BOX_MIDDLE)
            BOX_CENTER()
            break;
        case 6:
            COLUMNS_OPENING(56, 4, BOX_LEFT, BOX_RIGHT)
            COLUMNS_OPENING(88, 4, BOX_MIDDLE, BOX_MIDDLE)
            BOX_CENTER()
            break;
        case 7:
            COLUMNS_OPENING(40, 4, BOX_LEFT, BOX_RIGHT)
            COLUMNS_OPENING(72, 4, BOX_MIDDLE, BOX_MIDDLE)
            COLUMNS_OPENING(104, 2, BOX_MIDDLE, BOX_MIDDLE)
            BOX_CENTER()
            break;
        case 8:
            COLUMNS_OPENING(24, 4, BOX_LEFT, BOX_RIGHT)
            COLUMNS_OPENING(56, 4, BOX_MIDDLE, BOX_MIDDLE)
            COLUMNS_OPENING(88, 4, BOX_MIDDLE, BOX_MIDDLE)
            BOX_CENTER()
            break;
    }
    if (DuelFieldState.step > 1) {
        if (DuelFieldState.frames > 15) {
            DuelFieldState.frames = speed;
            if (++DuelFieldState.step > 8) {
                DuelFieldState.frames = 0;
                DuelFieldState.step = 0;
                DuelFieldState.show_step = 0;
                return 1;
            }
        } else {
            DuelFieldState.frames += speed;
        }
    }
    return 0;
}
