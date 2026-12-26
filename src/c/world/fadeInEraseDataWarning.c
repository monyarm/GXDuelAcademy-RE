#include "global.h"
#include "structs/SaveData.h"

s32 FadeInEraseDataWarning(void) {
    return (u16)FadeIn(SAVE_ANIMATION_SPEED + 1);
}
