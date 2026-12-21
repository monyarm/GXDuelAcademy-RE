#include "global.h"
#include "structs/ScreenWork.h"

extern u8 UnkRam_0202B530;
extern u8 UnkRam_0202B560;
struct SW
{
    u8 pad0[1];
    u8 f1;
    u8 pad1[2];
    s8 arr[8];
};
extern struct SW ScreenWork_ asm("ScreenWork");

s32 F_080A8574(u16 arg0) {
    u16 a0;
    s32 i;
    a0 = arg0;
    if ((u32)a0 > 7) {
        return 0;
    }
    i = 0;
    while (i < a0) {
        if (ScreenWork_.arr[i] < 0) {
            if (i == a0 - 1) {
                return 3;
            }
            i++;
        }
        i++;
    }
    if (ScreenWork_.arr[a0] < 0) {
        return 2;
    }
    return 1;
}
