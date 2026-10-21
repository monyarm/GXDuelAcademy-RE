#include "global.h"

u8 * F_080E1E08(u8 *a0, u8 *a1) {
    u8 *v0;
    u8 *v1;
    v0 = a1;
    v1 = a0;
    while (*v0 != 0) {
        *v1 = *v0;
        v0 = v0 + 1;
        v1 = v1 + 1;
    }
    *v1 = 0;
    return v1;
}
