#include "global.h"
#include "structs/DuelSettings.h"
#include "game/duel_setup.h"

/* the coin call of a link duel, on the GBA that calls */
void DrawLinkCoinCall(void) {
    s32 out = 0, answers_out = 0;
    s32 color = SECOND_COLOR;
    u16 chosen;

    SLIDE_OUT_AFTER(2, out, answers_out)
    switch (DuelSettings.step) {
        case 0:
        case 1:
            chosen = SECOND_COLOR;
            break;
        case 2:
            chosen = 0;
            if (!CHOSEN_BLINKS) chosen = SECOND_COLOR;
            break;
        default:
            chosen = DuelSettings.chooses_order ? SECOND_COLOR : 0;
            break;
    }
    ObjAnimeSetPalette(SETUP_BOX, color);
    DrawQuestionTitleBar(out);
    ObjAnimeSetPalette(SETUP_BOX, DuelSettings.choice ? 0 : chosen);
    DrawChoiceFromLeft(answers_out, 48, LEFT_ANSWER_TILE);
    ObjAnimeSetPalette(SETUP_BOX, DuelSettings.choice ? chosen : 0);
    DrawChoiceFromRight(answers_out, 112, RIGHT_ANSWER_TILE);
    if (DuelSettings.step <= 2) DRAW_ANSWER_CURSOR(CURSOR_AT_CHOICE);
}
