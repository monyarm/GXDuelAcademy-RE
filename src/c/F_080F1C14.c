#include "global.h"

typedef union {
    u32 w;
    struct {
        s32 lo : 30;
        u32 hi : 2;
    } b;
} U32_30;

typedef struct {
    u32 f00;
    u32 f04;
    u8 f08;
    u8 f09;
    u8 pad0A[2];
    U32_30 f0C;
    u8 pad10;
    u8 f11;
    u8 pad12[2];
} Unk54_t;

extern Unk54_t UnkRam_03001054[];

void F_080F1C14(s32 a0, s32 a1, s32 a2)
{
    Unk54_t *p;
    u32 mask;
    s32 v;

    if (a0 > 2) return;
    if (a1 > 0xB) return;
    p = &UnkRam_03001054[a0];
    if (p->f00 == 0 || a1 < 0) {
        p->f04 = 0;
        p->f0C.w = 0;
        return;
    }
    mask = 1 << ((0xB - a1) * 2);
    v = p->f0C.b.lo;
    v |= mask;
    if (a2 == 0) v &= ~mask;
    if (v != 0) v |= 0x40000000;
    p->f0C.w = v;
}
