#include "global.h"
#include "audio_ids.h"
#include "structs/SysState.h"

s32 F_080C27A8(void) {
    s32 v1;
    u16 *p0;
    p0 = (u16 *)&SysState;
    v1 = 164;
    if (BIT(p0[v1], 6) != 0) F_080C21A4();
    if (BIT(p0[v1], 7) != 0) F_080C21EC();
    if (FIELD(p0[v1], 0, 2) == 0) {
        DrawBioProgress(1, 1);
        F_080C20DC(6);
        UpdateLayers();
        v1 = 0;
    } else {
        PlaySfx(SOUND_CANCEL);
        v1 = 1;
    }
    return v1;
}
