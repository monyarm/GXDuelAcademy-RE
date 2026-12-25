#include "global.h"
#include "audio_ids.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

void ShowPasswordMessage(void);
void F_080D5940(void);
u16 F_080D5B88(void);
void F_080D5C3C(void);
void PlaySfx(u32);

s32 F_080D5DF8(void) {
    switch (PASSWORD_SCREEN->step) {
        case 1:
            if (SysState.keys_pressed & KEY_A) {
                PASSWORD_SCREEN->step = 2;
                PASSWORD_SCREEN->frames = 0;
                PlaySfx(SOUND_CONFIRM);
                break;
            }
        case 0:
            F_080D5940();
            break;
        case 2:
            if (PASSWORD_SCREEN->frames++ > 128) {
                if (F_080D5B88()) {
                    PlaySfx(SOUND_SUCCESS);
                    PASSWORD_SCREEN->step = 3;
                } else {
                    PlaySfx(SOUND_FAILURE);
                    PASSWORD_SCREEN->step = 5;
                }
                PASSWORD_SCREEN->frames = 0;
            }
            break;
        case 3:
            F_080D5C3C();
            break;
        case 5:
            if (PASSWORD_SCREEN->frames > 128) {
                ShowPasswordMessage();
                PASSWORD_SCREEN->frames = 0;
            } else PASSWORD_SCREEN->frames++;
            break;
    }
    return 0;
}
