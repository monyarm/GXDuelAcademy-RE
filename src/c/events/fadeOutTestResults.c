#include "global.h"
#include "structs/SaveData.h"

s32 FadeOutTestResults(void) {
    return (u16)FadeOut(SAVE_ANIMATION_SPEED + 1);
}
