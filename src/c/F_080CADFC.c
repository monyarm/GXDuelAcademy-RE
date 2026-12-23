#include "global.h"
#include "structs/SaveData.h"

s32 F_080CADFC(void) {
    return (u16)FadeOut(SAVE_ANIMATION_SPEED + 1);
}
