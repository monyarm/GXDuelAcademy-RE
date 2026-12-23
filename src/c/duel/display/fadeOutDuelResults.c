#include "global.h"
#include "structs/SaveData.h"

void DrawDuelResultsArrows(void);
void BgResetOffsets(void);

/* fades the results of a duel out; 1 when they are gone */
s32 FadeOutDuelResults(void) {
    s32 gone;

    DrawDuelResultsArrows();
    if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 0) {
        gone = 0;
    } else {
        BgResetOffsets();
        REG_DISPCNT = 0;
        gone = 1;
    }
    return gone;
}
