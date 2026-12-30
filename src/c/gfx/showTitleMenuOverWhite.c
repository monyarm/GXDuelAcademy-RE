#include "global.h"
#include "audio_ids.h"
#include "game/title_screen.h"
#include "structs/SaveData.h"

void FadeOutMusic(void);
void PlayMusic(enum Music song);

/* goes from the title's pictures to its menu through white; returns 1 once it is shown */
s32 ShowTitleMenuOverWhite(void) {
    s32 i;

    switch (TITLE_SCREEN->step) {
        case 0:
            if (FadeOutToWhite(SAVE_ANIMATION_SPEED + 1)) {
                FadeOutMusic();
                TITLE_SCREEN->step++;
            }
            return 0;
        case 1:
            REG_DISPCNT |= DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2;
            REG_BG2VOFS = 256;
            REG_BG3VOFS = 352;
            LOAD_MENU_SPRITES()
            SHOW_FIRST_CHOICE();
            TITLE_SCREEN->intro_part = INTRO_OVER;
            TITLE_SCREEN->step++;
            TITLE_SCREEN->menu_shown = 1;
            return 0;
        case 2:
            if (FadeInFromWhite(SAVE_ANIMATION_SPEED + 1)) {
                PlayMusic(MUSIC_TITLE);
                TITLE_SCREEN->step++;
            }
            return 0;
        default:
            return 1;
    }
    return 0;
}
