#include "global.h"
#include "audio_ids.h"
#include "structs/SysState.h"

s32 ReadNewMail(void) {
    if (SysState.keys_pressed & KEY_UP) ScrollMailTextUp();
    if (SysState.keys_pressed & KEY_DOWN) ScrollMailTextDown();
    if (SysState.keys_pressed & (KEY_A | KEY_B)) {
        PlaySfx(SOUND_CANCEL);
        return 1;
    }
    DrawBioProgress(1, 1);
    DrawRecordRowPattern(6);
    UpdateLayers();
    return 0;
}
