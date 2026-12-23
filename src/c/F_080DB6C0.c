#include "global.h"
#include "audio_ids.h"

extern u32 UnkRam_02019E60;

s32 F_080DB6C0(void) {
    s32 v0;
    s32 v1;
    u8 *p0;
    p0 = (u8 *)&UnkRam_02019E60;
    v0 = p0[3];
    switch (v0) {
        case 0:
            ObjAnimeUpdate((u32)&UnkRam_02019E60 + 88);
            if (p0[100] > 63) {
                REG_BLDCNT = 255;
                REG_BLDY = v0;
                p0[3] = p0[3] + 1;
                PlaySfx(SOUND_WINGED_KURIBOH);
            }
            return 0;
        case 1:
            ObjAnimeUpdate((u32)&UnkRam_02019E60 + 88);
            v1 = p0[4];
            p0[4] = v1 + 1;
            F_080DB4B0((u32)(v1 + 1 << 24) >> 25);
            if (p0[4] > 47) REG_BLDY = p0[4] - 48;
            if (p0[4] > 63) p0[3] = p0[3] + 1;
            return 0;
        default:
            return 1;
    }
}
