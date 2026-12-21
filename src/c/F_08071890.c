#include "global.h"
#include "structs/DuelState.h"

struct DST
{
    u8 pad[0x1C];
    u32 f1C;
};
extern struct DST DuelState_ asm("DuelState");

struct B2
{
    u8 a;
    u8 b;
    u8 f0:1;
    u8 f1:7;
};

void F_08071778(void);

void F_08071890(struct B2 *arg0, u8 arg1, u8 arg2, u16 arg3) {
    arg0->a = arg1;
    arg0->b = arg2;
    arg0->f0 = arg3 & 1;
    F_08071778();
}
