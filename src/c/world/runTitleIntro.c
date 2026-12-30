#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"
#include "audio_ids.h"
#include "game/title_screen.h"

void PlayMusic(enum Music song);
void SetScreenWhite(void);
u16 ShowTitleMenuOverWhite(void);

#define GO_ON_AFTER(frames)                       \
    if (TITLE_SCREEN->intro_frame++ > (frames)) { \
        TITLE_SCREEN->intro_frame = 0;            \
        TITLE_SCREEN->intro_part++;               \
    }

/* the pictures before the title screen's menu; B skips to the menu. Returns 1 when that is shown */
s32 RunTitleIntro(void) {
    if (!TITLE_SCREEN->menu_shown && SysState.keys_pressed & KEY_B) TITLE_SCREEN->menu_over_white = 1;
    UpdateTitleScreen();
    if (TITLE_SCREEN->menu_over_white) return ShowTitleMenuOverWhite();
    if (!TITLE_SCREEN->menu_shown) {
        switch (TITLE_SCREEN->intro_part) {
            case INTRO_RISE:
                GO_ON_AFTER(192)
                return 0;
            case INTRO_TO_WHITE:
                if (FadeOutToWhite(2)) {
                    SetScreenWhite();
                    REG_BG2VOFS = 30;
                    REG_DISPCNT |= DISPCNT_BG1 | DISPCNT_BG2;
                    TITLE_SCREEN->intro_part++;
                }
                return 0;
            case INTRO_FROM_WHITE:
                if (FadeInFromWhite(1)) GO_ON_AFTER(32)
                return 0;
            case INTRO_SCROLL:
                if (TITLE_SCREEN->intro_frame++ > 128) {
                    REG_BG3VOFS = 352;
                    TITLE_SCREEN->intro_frame = 0;
                    TITLE_SCREEN->intro_part++;
                }
                return 0;
            case INTRO_REST:
            case INTRO_FALL:
            case INTRO_LOAD_MENU:
                GO_ON_AFTER(32)
                return 0;
            default:
                REG_DISPCNT |= DISPCNT_BG0;
                TITLE_SCREEN->menu_shown = 1;
                SHOW_FIRST_CHOICE();
                TITLE_SCREEN->intro_frame = 0;
                PlayMusic(MUSIC_TITLE);
        }
    }
    return 1;
}
