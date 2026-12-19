#include "global.h"
#include "structs/PdaScreen.h"

/* identical to F_080C5478 (matched), with its names changed by decompdecomp */
struct PdaScreen_
{
    union
    {
        u32 word0;
        struct
        {
            u8 b0;
            u8 b1;
            u8 b2;
            u8 b3;
        } bytes;
        struct
        {
            u8 b0;
            u8 f_lo:5;
            u8 f6:2;
            u8 f_hi:1;
        } bits;
    } u;
    u16 h4;
    u8 pad6[0xA];
    union
    {
        u8 all;
        struct
        {
            u8 lo4:4;
            u8 hi4:4;
        } bits;
    } state;
    u32 w14;
};

extern struct PdaScreen_ PdaScreen_ asm("PdaScreen");

s32 F_080C4E78(void);
s32 F_080BF110(void);
s32 F_080BF3F8(void);
s32 F_080BF830(void);

void F_080C564C(void) {
    struct PdaScreen_ *p = &PdaScreen_;
    s32 s = p->state.bits.lo4;

    switch (s) {
        case 0:
            if (F_080C4E78() != 0) p->state.bits.lo4 = 1;
            break;
        case 1:
            if (F_080BF110() != 0) p->state.bits.lo4 = 3;
            break;
        case 3:
            if (F_080BF3F8() != 0) p->state.bits.lo4 = 5;
            break;
        case 5:
            if (F_080BF830() != 0) {
                p->state.bits.lo4 = 0;
                p->w14 = 0;
                p->u.bits.f6 = 0;
                p->u.word0 = (p->u.word0 & 0xFFE07FFF) | 0x78000;
                p->h4 = 0;
            }
            break;
    }
}
