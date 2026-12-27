#include "global.h"

s32 CompareEncodedText(s8 *a0, u8 *a1) {
    u16 v0;
    u16 v1;
    u8 *v2;
    s8 *v3;
    s32 v4;
    v3 = a0;
    v2 = a1;
    while (1) {
        if (*v2 == 0) break;
        v0 = ReadTextChar(v3);
        v1 = ReadTextChar(v2);
        if (v0 != v1) {
            v4 = v0 - v1;
            return v4;
        }
        if (*(v3) >= 0) {
            v3 = v3 + 1;
            v2 = v2 + 1;
        } else {
            v3 = v3 + 2;
            v2 = v2 + 2;
        }
    }
    v4 = 0;
    return v4;
}
