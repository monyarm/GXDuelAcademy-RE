#include "global.h"
#include "structs/DuelSettings.h"
#include "structs/LinkState.h"
#include "game/duel_setup.h"

/* a single duel or a match; slides out with the time limits, the next question */
void DrawDuelTypeChoice(void) {
    s32 out = 0, answers_out = 0;
    u8 is_child = LinkState.sio.control & SIOCNT_MULTI_SLAVE;
    s32 color = !is_child ? FIRST_COLOR : SECOND_COLOR;
    u16 chosen;

    SLIDE_OUT_AFTER(1, out, answers_out)
    switch (DuelSettings.step) {
        case 0:
            chosen = 0;
            if (!is_child) chosen = FIRST_COLOR;
            break;
        case 1:
            chosen = 0;
            if (!CHOSEN_BLINKS) chosen = FIRST_COLOR;
            break;
        case 2:
            chosen = FIRST_COLOR;
            break;
        default:
            chosen = 0;
            break;
    }
    ObjAnimeSetPalette(SETUP_BOX, color);
    DrawQuestionTitleBar(out);
    if (DuelSettings.step <= 2) {
        ObjAnimeSetPalette(SETUP_BOX, DuelSettings.choice ? 0 : chosen);
        DrawChoiceFromLeft(answers_out, 48, LEFT_ANSWER_TILE);
        ObjAnimeSetPalette(SETUP_BOX, DuelSettings.choice ? chosen : 0);
        DrawChoiceFromRight(answers_out, 112, RIGHT_ANSWER_TILE);
    } else {
        ObjAnimeSetPalette(SETUP_BOX, DuelSettings.time_limit == 0 ? chosen : 0);
        DrawChoiceFromLeft(answers_out, 48, LEFT_ANSWER_TILE);
        ObjAnimeSetPalette(SETUP_BOX, DuelSettings.time_limit == 1 ? chosen : 0);
        DrawChoiceFromRight(answers_out, 80, RIGHT_ANSWER_TILE);
        ObjAnimeSetPalette(SETUP_BOX, DuelSettings.time_limit == 2 ? chosen : 0);
        DrawChoiceFromLeft(answers_out, 112, THIRD_ANSWER_TILE);
    }
    if (DuelSettings.step == 0 && !LinkState.sio.multi.is_child) DRAW_ANSWER_CURSOR(CURSOR_AT_CHOICE);
}
