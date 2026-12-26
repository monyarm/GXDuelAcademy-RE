#include "global.h"
#include "audio_ids.h"
#include "structs/SysState.h"

void DrawPdaDuelRecord(void);

s32 RunPdaDuelRecord(void) {
    DrawPdaDuelRecord();
    if (SysState.keys_pressed & (KEY_A | KEY_B)) {
        PlaySfx(SOUND_CANCEL);
        return 1;
    }
    return 0;
}
