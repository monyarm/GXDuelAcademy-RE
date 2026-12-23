#include "global.h"
#include "audio_ids.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"

s32 FadeIn(u32 speed);
void F_080E84C0(void);
void PlayMusic(u32);

/* fades the title screen in, then starts its music */
s32 F_080E8DEC(void) {
    F_080E84C0();
    if (FadeIn(SAVE_ANIMATION_SPEED + 1)) {
        if (TITLE_SCREEN->menu_shown) PlayMusic(18);
        else PlayMusic(45);
        return 1;
    }
    return 0;
}
