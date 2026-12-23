#include "global.h"
#include "structs/SaveData.h"

extern u8 DuelEndScreen;

s32 F_0808BA24(void) {
    if ((1 & DuelEndScreen) != 0) PlayMusic(11);
    F_0808973C();
    return (u16)FadeIn(SAVE_ANIMATION_SPEED + 1);
}
