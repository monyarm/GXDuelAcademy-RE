#include "global.h"
#include "structs/SaveData.h"
#include "structs/CardListScreen.h"

s32 FadeIn(s32 speed);
void F_080C195C(void);

s32 FadeInDuelCardList(void) {
    if (FadeIn(SAVE_ANIMATION_SPEED + 1)) {
        F_080C195C();
        CardListScreen.rows_blended = 1;
        return 1;
    }
    return 0;
}
