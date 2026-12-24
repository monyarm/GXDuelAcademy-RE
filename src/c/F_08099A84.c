#include "global.h"

void F_08099A84(void) {
    s32 v0;
    s32 v1;
    v0 = 0;
    do {
        v1 = 0;
        do {
            DrawZoneContents(v0, v1);
            v1 = v1 + 1;
        } while (v1 <= 14);
        v0 = v0 + 1;
    } while (v0 <= 1);
    REG_DISPCNT = 40959 & REG_DISPCNT;
    return;
}
