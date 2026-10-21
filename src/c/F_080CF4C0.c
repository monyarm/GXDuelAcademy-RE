#include "global.h"

u16 * F_080CF4C0(u16 *a0) {
    u16 *v0;
    u32 v1;
    v0 = a0;
    v1 = 0;
    do {
        *v0 = 4095;
        v0 = v0 + 1;
        v1 = v1 + 1;
    } while (v1 <= 15);
    return v0;
}
