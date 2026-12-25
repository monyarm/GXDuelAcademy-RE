#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"
#include "structs/SaveData.h"

u32 FadeIn(u32 speed);
void DrawCardListCursor(void);

s32 FadeInOpenedPack(void) {
    if (FadeIn(SAVE_ANIMATION_SPEED + 1)) {
        if (PackOpening.step == 4) {
            CardListScreen.mode = LIST_MODE_GROUPS;
            DrawCardListCursor();
            CardListScreen.rows_blended = 1;
            REG_DISPCNT |= DISPCNT_BG0;
        }
        return 1;
    }
    return 0;
}
