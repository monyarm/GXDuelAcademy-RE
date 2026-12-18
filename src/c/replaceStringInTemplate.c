#include "global.h"

s32 F_080F240C(s32 a0, s32 a1);
void F_080E1E20(u8 *a0, u8 *a1);

s32 F_080E22EC(s32 a0);

void F_080E2304(s32 a0);

void ReplaceStringInTemplate(u8 *dst, u8 *src, u8 *ins)
{
    while (*src != 0) {
        if (*src == 0x40 && src[2] == 0x25 && src[3] == 0x73) {
            *dst = 0;
            src += 6;
            F_080E1E20(dst, ins);
            F_080E1E20(dst, src);
            return;
        }
        if (*src == 0x25 && src[1] == 0x73) {
            *dst = 0;
            src += 2;
            F_080E1E20(dst, ins);
            F_080E1E20(dst, src);
            return;
        }
        *dst = *src;
        src++;
        dst++;
    }
}
