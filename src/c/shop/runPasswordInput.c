#include "global.h"
#include "audio_ids.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

void ShowPasswordMessage(void);
void EnterPassword(void);
u16 CheckPassword(void);
void OfferPasswordCard(void);
void PlaySfx(enum Sound);

s32 RunPasswordInput(void) {
    switch (PASSWORD_SCREEN->step) {
        case 1:
            if (SysState.keys_pressed & KEY_A) {
                PASSWORD_SCREEN->step = 2;
                PASSWORD_SCREEN->frames = 0;
                PlaySfx(SOUND_CONFIRM);
                break;
            }
        case 0:
            EnterPassword();
            break;
        case 2:
            if (PASSWORD_SCREEN->frames++ > 128) {
                if (CheckPassword()) {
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
            OfferPasswordCard();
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
