#include "global.h"

typedef struct
{
    u32 f00;
    u32 f04;
    u8 f08;
    u8 f09;
    u8 f0A;
    u8 f0B;
    u32 f0C;
    u8 f10;
    u8 f11;
    u8 pad12[2];
} Unk54_t;

extern Unk54_t UnkRam_03001054[];

void F_080F223C(u8 *src, u8 *dst, s32 n) {
    s32 i = n - 1;

    if (n != 0) {
        do {
            *dst++ = *src++;
            i--;
        } while (i != -1);
    }
}
