#include "global.h"
#include "structs/SaveData.h"

s32 FadeOutDuelSetup(void) {
    DrawDuelSetup();
    return (u16)FadeOut(SAVE_ANIMATION_SPEED + 1);
}
