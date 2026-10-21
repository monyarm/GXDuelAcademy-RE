#include "global.h"

u8 * F_080E1E20(u8 *a0, u8 *a1) {
    u8 *v0;
    u8 *v1;
    u8 *v2;
    for (v0 = a0; *v0 != 0; v0 = v0 + 1) {
    }
    v1 = a1;
    v2 = v0;
    while (*v1 != 0) {
        *v2 = *v1;
        v1 = v1 + 1;
        v2 = v2 + 1;
    }
    *v2 = 0;
    return v2;
}
