#include "global.h"
#include "structs/TextState.h"
#include "game/duel_setup.h"
#include "game/text.h"

/* the question and its answers, which may be NULL, as OBJ tiles */
void LoadSetupTexts(const char *question, const char *left, const char *right) {
    s32 x;

    InitTextCanvas(32, 2);
    TextState.ascii = 0;
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    x = 120 - GetTextWidth(question) / 2;
    DrawText(x, 2, TEXT_OUTLINE | 1, question);
    DrawText(x, 2, 15, question);
    CopyTextToObj(OBJ_TILE_ADDRESS(QUESTION_TILE), 0);
    if (left != NULL) {
        InitTextCanvas(16, 2);
        x = 64 - GetTextWidth(left) / 2;
        DrawText(x, 2, TEXT_OUTLINE | 1, left);
        DrawText(x, 2, 15, left);
        CopyTextToObj(OBJ_TILE_ADDRESS(LEFT_ANSWER_TILE), 0);
    }
    if (right != NULL) {
        InitTextCanvas(16, 2);
        x = 64 - GetTextWidth(right) / 2;
        DrawText(x, 2, TEXT_OUTLINE | 1, right);
        DrawText(x, 2, 15, right);
        CopyTextToObj(OBJ_TILE_ADDRESS(RIGHT_ANSWER_TILE), 0);
    }
}
