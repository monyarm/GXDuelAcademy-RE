#include "global.h"
#include "structs/DuelSettings.h"
#include "structs/ObjAnime.h"
#include "structs/DuelState.h"
#include "game/duel_setup.h"

/* going first or second, chosen by the player or the opponent */
void DrawTurnOrderChoice(void) {
    s32 out = 0, answers_out = 0;
    u16 color = 0;
    s32 other = 0;

    SLIDE_OUT_AFTER(3, out, answers_out)
    switch (DuelState.setup_prompt) {
        case SETUP_TURN_ORDER:
            color = FIRST_COLOR;
            other = SECOND_COLOR;
            break;
        case SETUP_OPPONENT_TURN_ORDER:
            color = SECOND_COLOR;
            other = FIRST_COLOR;
            break;
    }
    ObjAnimeSetPalette(SETUP_BOX, color);
    DrawQuestionTitleBar(out);
    {
        struct ObjAnime *box = SETUP_BOX;

        box->palette = DuelSettings.choice ? (DuelSettings.step > 1 ? other : 0) : color;
    }
    DrawChoiceFromLeft(answers_out, 48, LEFT_ANSWER_TILE);
    {
        struct ObjAnime *box = SETUP_BOX;

        box->palette = DuelSettings.choice ? color : (DuelSettings.step > 1 ? other : 0);
    }
    DrawChoiceFromRight(answers_out, 112, RIGHT_ANSWER_TILE);
    if (DuelSettings.step <= 3) DRAW_ANSWER_CURSOR(CURSOR_AT_CHOICE);
}
