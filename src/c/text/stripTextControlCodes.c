#include "global.h"

void StripTextControlCodes(u8 *dst, u8 *src) {
    while (*src != 0) {
        if (*src == 64) src += 2;
        *dst++ = *src++;
    }
    *dst = 0;
}
