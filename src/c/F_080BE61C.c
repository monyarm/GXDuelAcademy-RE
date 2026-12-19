#include "global.h"

void F_080BE61C(u32 a0, u32 a1) {
    AddOamEntry(a0 * 13 + 17 | a1 * 20 - a1 + 48 << 16, 0, 42628);
}
