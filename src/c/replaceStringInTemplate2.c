#include "global.h"

extern u16 D_080000AE;

u8 *StrCat(u8 *a0, u8 *a1);

void ReplaceStringInTemplate2(u8 *dst, u8 *src, u8 *ins) {
    while (*src != 0) {
        if (*src == '%' && src[1] == 's') {
            *dst = 0;
            src += 2;
            StrCat(dst, ins);
            StrCat(dst, src);
            return;
        }
        *dst = *src;
        src++;
        dst++;
    }
}
