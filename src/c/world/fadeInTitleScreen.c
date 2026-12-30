#include "global.h"
#include "game/title_screen.h"
#include "audio_ids.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"

s32 FadeIn(u32 speed);
void PlayMusic(enum Music);

/* then starts its music */
s32 FadeInTitleScreen(void) {
    UpdateTitleScreen();
    if (FadeIn(SAVE_ANIMATION_SPEED + 1)) {
        if (TITLE_SCREEN->menu_shown) PlayMusic(MUSIC_TITLE);
        else PlayMusic(MUSIC_TITLE_INTRO);
        return 1;
    }
    return 0;
}
