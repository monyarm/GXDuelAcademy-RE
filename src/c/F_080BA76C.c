#include "global.h"

void F_080BA76C(void) {
    s32 v0;
    s32 v1;
    AddOamEntry(2097160, 192, 21808);
    AddOamEntry(6291464, 129 << 7, 22032);
    AddOamEntry(6291496, 129 << 7, 22033);
    v0 = 72;
    v1 = 2;
    do {
        AddOamEntry(v0 | 128 << 14, 32960, 21809);
        AddOamEntry(v0 | 192 << 15, 129 << 7, 22033);
        v0 = v0 + 32;
        v1 = v1 - 1;
    } while (v1 >= 0);
    F_080E347C(v0 | 128 << 14, 192, 21808, 128 << 5);
    AddOamEntry(v0 | 192 << 15, 129 << 7, 22033);
    F_080E347C(v0 + 32 | 192 << 15, 129 << 7, 22032, 128 << 5);
    return;
}
