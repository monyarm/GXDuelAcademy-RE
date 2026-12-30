#include "global.h"
#include "structs/ObjAnime.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"
#include "audio_ids.h"
#include "game/title_screen.h"

void FadeOutMusic(void);
void PlaySfx(enum Sound sound);

#define SET_MENU_ANIM_OF(entry, chosen, anim, other) \
    ObjAnimeSetAnim(&TITLE_SCREEN->objects[entry], (chosen) ? MENU_ANIM(anim) : MENU_ANIM(other), 1)
#define SWITCH_CHOICE()                                                                                    \
    {                                                                                                      \
        TITLE_SCREEN->choice = Mod(TITLE_SCREEN->choice + 1, 2);                                           \
        SET_MENU_ANIM_OF(0, TITLE_SCREEN->choice == TITLE_NEW_GAME, NEW_GAME_CHOSEN, NEW_GAME_NOT_CHOSEN); \
        SET_MENU_ANIM_OF(1, TITLE_SCREEN->choice != TITLE_NEW_GAME, CONTINUE_CHOSEN, CONTINUE_NOT_CHOSEN); \
        PlaySfx(SOUND_CURSOR);                                                                             \
    }

/* returns 1 once a choice is made, or to begin again after three days of the scenery */
s32 RunTitleMenu(void) {
    s32 done = 0;

    UpdateTitleScreen();
    if (TITLE_SCREEN->day_cycles > 2u) {
        FadeOutMusic();
        END_TITLE_STEP_WITH(TITLE_STEP_FADE_OUT);
        return 1;
    }
    if (TITLE_SCREEN->has_save == 1) {
        if (SysState.keys_pressed & KEY_SELECT) SWITCH_CHOICE()
        else if (SysState.keys_pressed & KEY_RIGHT && TITLE_SCREEN->choice == TITLE_NEW_GAME) SWITCH_CHOICE()
        else if (SysState.keys_pressed & KEY_LEFT && TITLE_SCREEN->choice != TITLE_NEW_GAME) SWITCH_CHOICE()
    }
    if (SysState.keys_pressed & (KEY_A | KEY_START)) {
        struct ObjAnime *object;

        TITLE_SCREEN->frames = 0;
        object = &TITLE_SCREEN->objects[TITLE_SCREEN->choice];
        object->speed = 4;
        done = 1;
        PlaySfx(SOUND_CONFIRM);
    }
    DrawTitleMenu();
    return done;
}
