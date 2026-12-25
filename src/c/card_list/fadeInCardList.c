#include "global.h"
#include "structs/SaveData.h"
#include "structs/CardListScreen.h"

s32 FadeIn(s32 speed);
void DrawCardListSprites(void);
void DrawCardListCursor(void);

s32 FadeInCardList(void) {
    DrawCardListSprites();
    if (FadeIn(SAVE_ANIMATION_SPEED + 1) != 0) {
        DrawCardListCursor();
        CardListScreen.rows_blended = 1;
        REG_DISPCNT |= DISPCNT_BG0;
        return 1;
    }
    return 0;
}
