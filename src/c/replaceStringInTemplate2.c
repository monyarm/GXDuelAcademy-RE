#include "global.h"

extern u16 D_080000AE;

u8 *F_080E1E20(u8 *a0, u8 *a1);
void F_080E1E44(u8 *a0, s32 a1);
s32 F_080F240C(s32 a0, s32 a1);
s32 F_080F24A4(s32 a0, s32 a1);

void StringConcatenateWithInt(u8 *dst, s32 value);

void ReplaceStringInTemplate2(u8 *dst, u8 *src, u8 *ins)
{
    while (*src != 0) {
        if (*src == '%' && src[1] == 's') {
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

void F_080E1FF0(u8 *dst, u8 *src, s32 value);

s32 F_080E22A0(u8 *a, u8 *b);
