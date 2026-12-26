#include "global.h"
#include "game/duel_setup.h"
#include "game/text.h"

/* LoadSetupTexts with a third answer */
void LoadThreeAnswerTexts(const char *question, const char *left, const char *right, const char *third) {
    LoadSetupTexts(question, left, right);
    if (third != NULL) {
        s32 width;

        InitTextCanvas(16, 2);
        width = GetTextWidth(third);
        DrawText(64 - width / 2, 2, TEXT_OUTLINE | 1, third);
        DrawText(64 - width / 2, 2, 15, third);
        CopyTextToObj(OBJ_TILE_ADDRESS(THIRD_ANSWER_TILE), 0);
    }
}
