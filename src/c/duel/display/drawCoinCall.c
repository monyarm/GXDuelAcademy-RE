#include "global.h"
#include "game/duel_setup.h"

/* heads or tails, called by the player */
void DrawCoinCall(void) {
    s32 out = 0, answers_out = 0;
    u16 color = FIRST_COLOR;
    u16 chosen;

    SLIDE_OUT_AFTER(1, out, answers_out)
    if (DuelSettings.step == 4) {
        u32 won = DuelSettings.chooses_order;

        if (!won) color = SECOND_COLOR;
    }

    switch (DuelSettings.step) {
        case 1:
            chosen = CHOSEN_BLINKS ? FIRST_COLOR : 0;
            break;
        default:
            chosen = color;
            break;
    }
    ObjAnimeSetPalette(SETUP_BOX, color);
    DrawQuestionTitleBar(out);
    ObjAnimeSetPalette(SETUP_BOX, DuelSettings.choice ? 0 : chosen);
    DrawChoiceFromLeft(answers_out, 48, LEFT_ANSWER_TILE);
    ObjAnimeSetPalette(SETUP_BOX, DuelSettings.choice ? chosen : 0);
    DrawChoiceFromRight(answers_out, 112, RIGHT_ANSWER_TILE);
    if (DuelSettings.step == 0) DRAW_ANSWER_CURSOR(CURSOR_AT_CHOICE);
}
