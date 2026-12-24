#include "global.h"
#include "structs/SaveData.h"
#include "structs/StudentRankingScreen.h"

void DrawRankingSprites(void);
s32 FadeIn(s32 speed);

/* the ranking's step 1; returns 1 when the screen is shown */
s32 FadeInStudentRanking(void) {
    DrawRankingSprites();
    if (FadeIn(SAVE_ANIMATION_SPEED + 1) != 0) {
        StudentRankingScreen.substep++;
        return 1;
    }
    return 0;
}
