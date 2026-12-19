#include "global.h"

void F_080BE848(void) {
    s32 v0;
    v0 = 0;
    do {
        AddOamEntry((v0 - (v0 / 2 << 1) << 6) + 8 | (v0 / 2 << 6) + 16 << 16, 192,
                    (u16)((v0 - (v0 / 2 << 1) << 3) + (v0 / 2 << 8) + 13328), v0 / 2 << 8);
        v0 = v0 + 1;
    } while (v0 <= 3);
}
