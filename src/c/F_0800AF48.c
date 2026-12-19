#include "global.h"
#include "structs/DuelState.h"

typedef struct
{
    u8 b0:4;
    u8 flag:1;
    u8 b1:3;
} DuelFlags;

extern u8 DuelState_[] asm("DuelState");
s32 F_08098A48(void);
s32 F_08098FA4(u32 val, u16 a, u16 b);

void F_0800AF48(void) {
    u8 a;
    u16 m;
    u8 b;
    u32 val;
    u8 *p;
    a = DuelState_[4];
    m = *(u16 *)(DuelState_ + 4);
    b = m >> 8;
    val = *(u32 *)(DuelState_ + 8);
    p = DuelState_;
    if (a == 0) goto clear;
    switch (p[0xE]) {
        case 0:
            F_08098A48();
            p[0xE]++;
            break;
        case 1:
            if (F_08098FA4(val, a, b) != 0) {
                p[0xE]++;
            }
            break;
        default:
            goto clear;
    }
    return;
clear:
    ((DuelFlags *)(p + 1))->flag = 0;
}
