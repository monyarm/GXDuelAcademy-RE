#include "global.h"
#include "structs/ObjAnime.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelSettings.h"
#include "structs/SaveData.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "game/save.h"

void DrawQuestionTitleBar(s32 x);
void DrawChoiceFromLeft(s32 x, s32 y, u32 tile);
void DrawChoiceFromRight(s32 x, s32 y, u32 tile);

/* DuelSettings.chooses_order in the sign bit, as this function tests it */
#define CHOOSES_ORDER ((s32)(*(u32 *)&DuelSettings << 13))

/* draws the choice between going first and second */
void DrawTurnOrderChoice(void) {
    s32 out = 0, choices_out = 0;
    s32 color = 4;
    s32 chosen;

    if (DuelSettings.step > 1) {
        out = DuelSettings.timer * (SAVE_ANIMATION_SPEED + 1);
        choices_out = DuelSettings.timer * (SAVE_ANIMATION_SPEED + 1) * 4;
    }
    if (DuelSettings.step == 4) {
        if (CHOOSES_ORDER >= 0) color = 6;
    }
    if (DuelSettings.step == 1) chosen = HAS_BIT(DuelSettings.timer, 2) ? 4 : 0;
    else chosen = color;
    ObjAnimeSetPalette(&DuelFieldState.objects[0], color);
    DrawQuestionTitleBar(out);
    ObjAnimeSetPalette(&DuelFieldState.objects[0], DuelSettings.choice ? 0 : chosen);
    DrawChoiceFromLeft(choices_out, 48, 0x290);
    ObjAnimeSetPalette(&DuelFieldState.objects[0], DuelSettings.choice ? chosen : 0);
    DrawChoiceFromRight(choices_out, 112, 0x2D0);
    if (DuelSettings.step == 0) {
        struct ObjAnime *cursor = &DuelFieldState.objects[1];

        ObjAnimeSetPalette(cursor, 0);
        ObjAnimeDraw(cursor, !DuelSettings.choice ? SCREEN_POSITION(48, 48) : SCREEN_POSITION(48, 112), 0, 1);
    }
}
