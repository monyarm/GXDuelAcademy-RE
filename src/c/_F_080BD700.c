#include "global.h"

s32 IsCardDrawn(u16 a0, u16 *a1, u16 a2) {
    s32 i;
    for (i = 0; i < a2; i++) {
        if (a1[i] == a0) return 1;
    }
    return 0;
}
