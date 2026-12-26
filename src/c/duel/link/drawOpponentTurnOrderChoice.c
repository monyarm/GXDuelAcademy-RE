#include "global.h"
#include "structs/DuelSettings.h"
#include "structs/ObjAnime.h"
#include "structs/LinkState.h"
#include "game/duel_setup.h"

/* the same on the GBA that waits for the choice */
void DrawOpponentTurnOrderChoice(void) {
    s32 out = 0, answers_out = 0;
    u16 color = FIRST_COLOR;
    u16 other;

    if (LinkState.sio.multi.is_child) color = SECOND_COLOR;
    SLIDE_OUT_AFTER(3, out, answers_out)
    switch (DuelSettings.step) {
        case 0:
        case 1:
            other = 0;
            break;
        default:
            if (!LinkState.sio.multi.is_child) other = SECOND_COLOR;
            else other = FIRST_COLOR;
            break;
    }
    ObjAnimeSetPalette(SETUP_BOX, color);
    DrawQuestionTitleBar(out);
    {
        struct ObjAnime *box = SETUP_BOX;

        box->palette = DuelSettings.choice ? (DuelSettings.step > 1 ? color : other) : other;
    }
    DrawChoiceFromLeft(answers_out, 48, LEFT_ANSWER_TILE);
    {
        struct ObjAnime *box = SETUP_BOX;

        box->palette = DuelSettings.choice ? other : (DuelSettings.step > 1 ? color : other);
    }
    DrawChoiceFromRight(answers_out, 112, RIGHT_ANSWER_TILE);
}
