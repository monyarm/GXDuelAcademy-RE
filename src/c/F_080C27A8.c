#include "global.h"
#include "audio_ids.h"
#include "structs/SysState.h"

s32 F_080C27A8(void) {
    s32 v1;
    u16 *p0;
    p0 = (u16 *)&SysState;
    v1 = 164;
    if (BIT(p0[v1], 6) != 0) ScrollMailTextUp();
    if (BIT(p0[v1], 7) != 0) ScrollMailTextDown();
    if (FIELD(p0[v1], 0, 2) == 0) {
        DrawBioProgress(1, 1);
        DrawRecordRowPattern(6);
        UpdateLayers();
        v1 = 0;
    } else {
        PlaySfx(SOUND_CANCEL);
        v1 = 1;
    }
    return v1;
}
