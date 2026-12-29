#include "global.h"
#include "audio_ids.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

void PlaySfx(enum Sound);

s32 ChooseEraseData(void) {
    s32 chosen = 0;

    if (SysState.keys_pressed & KEY_B) {
        TITLE_SCREEN->choice = 0;
        chosen = 1;
        PlaySfx(SOUND_CANCEL);
    } else if (SysState.keys_pressed & KEY_START) {
        TITLE_SCREEN->choice = 1;
        chosen = 1;
        PlaySfx(SOUND_CONFIRM);
    }
    return chosen;
}
