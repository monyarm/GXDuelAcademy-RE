#include "global.h"
#include "structs/SaveData.h"
#include "structs/CardListScreen.h"

s32 FadeIn(s32 speed);
void DrawTrunkCursor(void);

s32 FadeInDuelCardList(void) {
    if (FadeIn(SAVE_ANIMATION_SPEED + 1)) {
        DrawTrunkCursor();
        CardListScreen.rows_blended = 1;
        return 1;
    }
    return 0;
}
