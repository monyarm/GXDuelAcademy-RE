// flags: -O1
#include "global.h"

void FillPdaCalendarMaps(void) {
    s32 i;
    s32 j;
    s16 *p;
    s16 v;
    p = (s16 *)&VRAM[0x1800];
    v = 0;
    for (i = 0x13; i >= 0; i--) {
        j = 0xE;
        do {
            *p = v;
            p++;
            j--;
        } while (j >= 0);
        p += 0x11;
    }
    p = (s16 *)&VRAM[0x181E];
    i = 0;
    v = 2;
outer2:
    i = i + 1;
    j = 0xE;
inner2:
    *p = v;
    p++;
    j--;
    if (j >= 0) {
        goto inner2;
    }
    p += 0x11;
    if (i <= 0x13) {
        goto outer2;
    }
}
