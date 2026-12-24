#include "global.h"

s32 CountSjisCharacters(u8 *a0) {
    u8 *v0;
    s32 v1;
    v0 = a0;
    v1 = 0;
    while (*v0 != 0) {
        v0 = v0 + 2;
        v1 = v1 + 1;
    }
    return v1;
}
