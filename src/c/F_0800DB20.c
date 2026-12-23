#include "global.h"
#include "structs/SaveData.h"

s32 F_0800DB20(void) {
    F_0809B9AC();
    return (u16)FadeOut(SAVE_ANIMATION_SPEED + 1);
}
