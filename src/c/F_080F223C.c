#include "global.h"

void F_080F223C(u8 *src, u8 *dst, s32 n) {
    s32 i = n - 1;

    if (n != 0) {
        do {
            *dst++ = *src++;
            i--;
        } while (i != -1);
    }
}
