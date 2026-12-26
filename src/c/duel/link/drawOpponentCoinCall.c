#include "global.h"
#include "structs/DuelSettings.h"
#include "game/duel_setup.h"

/* the coin call of a link duel, on the GBA that waits for the other's */
void DrawOpponentCoinCall(void) {
    s32 out = 0, answers_out = 0;
    u16 color = FIRST_COLOR;
    u16 chosen;

    SLIDE_OUT_AFTER(1, out, answers_out)
    switch (DuelSettings.step) {
        case 0:
            chosen = 0;
            break;
        case 1:
            chosen = 0;
            if (!CHOSEN_BLINKS) chosen = SECOND_COLOR;
            break;
        case 5:
            chosen = DuelSettings.chooses_order ? 0 : FIRST_COLOR;
            break;
        default:
            chosen = SECOND_COLOR;
            break;
    }
    ObjAnimeSetPalette(SETUP_BOX, color);
    DrawQuestionTitleBar(out);
    ObjAnimeSetPalette(SETUP_BOX, DuelSettings.choice ? 0 : chosen);
    DrawChoiceFromLeft(answers_out, 48, LEFT_ANSWER_TILE);
    ObjAnimeSetPalette(SETUP_BOX, DuelSettings.choice ? chosen : 0);
    DrawChoiceFromRight(answers_out, 112, RIGHT_ANSWER_TILE);
}
