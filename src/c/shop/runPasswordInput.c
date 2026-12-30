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
        case PASSWORD_ALL_DIGITS:
            if (SysState.keys_pressed & KEY_A) {
                PASSWORD_SCREEN->step = PASSWORD_CHECK;
                PASSWORD_SCREEN->frames = 0;
                PlaySfx(SOUND_CONFIRM);
                break;
            }
        case PASSWORD_ENTER:
            EnterPassword();
            break;
        case PASSWORD_CHECK:
            if (PASSWORD_SCREEN->frames++ > 128) {
                if (CheckPassword()) {
                    PlaySfx(SOUND_SUCCESS);
                    PASSWORD_SCREEN->step = PASSWORD_ACCEPTED;
                } else {
                    PlaySfx(SOUND_FAILURE);
                    PASSWORD_SCREEN->step = PASSWORD_REFUSED;
                }
                PASSWORD_SCREEN->frames = 0;
            }
            break;
        case PASSWORD_ACCEPTED:
            OfferPasswordCard();
            break;
        case PASSWORD_REFUSED:
            if (PASSWORD_SCREEN->frames > 128) {
                ShowPasswordMessage();
                PASSWORD_SCREEN->frames = 0;
            } else PASSWORD_SCREEN->frames++;
            break;
    }
    return 0;
}
