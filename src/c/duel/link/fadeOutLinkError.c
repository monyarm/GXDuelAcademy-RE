#include "global.h"
#include "structs/SaveData.h"

s32 FadeOutLinkError(void) {
    return (u16)FadeOut(SAVE_ANIMATION_SPEED + 1);
}
