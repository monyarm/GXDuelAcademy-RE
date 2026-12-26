#include "global.h"
#include "structs/DuelSettings.h"
#include "structs/ObjAnime.h"
#include "structs/LinkState.h"
#include "game/duel_setup.h"

/* going first or second in a link duel, on the GBA that chooses */
void DrawLinkTurnOrderChoice(void) {
    s32 out = 0, answers_out = 0;
    u16 color = FIRST_COLOR;
    s32 other;

    if (LinkState.sio.multi.is_child) color = SECOND_COLOR;
    SLIDE_OUT_AFTER(3, out, answers_out)
    switch (DuelSettings.step) {
        case 0:
        case 1:
            other = color;
            break;
        default:
            other = !LinkState.sio.multi.is_child ? SECOND_COLOR : FIRST_COLOR;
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
