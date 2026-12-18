#include "global.h"
#include "structs/TextState.h"

typedef struct {
    u8 pad0[0x10];
    u8 flags;
    u8 pad11[3];
    u32 f14;
    u8 pad18[8];
    u16 f20;
    u16 f22;
    u16 f24;
    u16 f26;
    u16 f28;
    u16 f2a;
} TextState_t;

extern TextState_t TextState_ asm("TextState");

void F_080E1218(s32 a0, s32 a1, s32 a2)
{
    s32 n = (u16)a2;
    TextState_t *p = &TextState_;
    u16 zero = 0;
    s32 m;

    n &= 0xF;
    m = (n << 4) | n;
    m = m | (m << 8);
    p->f20 = m;
    p->f22 = a1;
    p->f14 = a0;
    p->f24 = zero;
    p->f26 = zero;
    p->f28 = zero;
    p->f2a = zero;
    p->flags |= 4;
}
